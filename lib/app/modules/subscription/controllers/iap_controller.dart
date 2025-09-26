import 'dart:async';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:platform20/app/core/widgets/custom_flashbar.dart';
import 'package:platform20/app/data/common_models/message_response_model.dart';
import 'package:platform20/app/modules/subscription/controllers/subscription_controller.dart';
import 'package:platform20/app/routes/app_routes.dart';
import '../../../../main.dart';
import '../../../core/utils/helper_widget.dart';
import '../../../data/local_service/preference/preference_manager.dart';
import '../../../data/remote_service/network/dio_client.dart';
import 'package:dio/dio.dart' as dio;
import '../../../data/remote_service/network/network_exceptions.dart';
import '../../../service_provider_app/Home/controllers/home_controller_provider.dart';
import '../../authentication/model/response_model/signup_reponse_model.dart';
import '../model/user_check_response_model.dart';



class InAppPurchaseController extends GetxController {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  final Dio _dio = Dio();

  // Reactive variables
  RxList<ProductDetails> products = <ProductDetails>[].obs;
  RxBool isLoading = false.obs;
  RxBool isActive = false.obs;
 StreamSubscription<List<PurchaseDetails>>? _subscription;
  final Set<String> _pendingProducts = {};
  Rx<SignupResponseModel> signUpResModel = SignupResponseModel().obs;
  RxBool isUserCheckLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    hitUserCheck();
    _initializeStore();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  // Check if user has an active subscription
  hitUserCheck() async {
    isUserCheckLoading.value = true;
    try {
      final response = DioClient().get("/api/user/check", skipAuth: false);
      signUpResModel.value = SignupResponseModel.fromJson(await response);
      print("signUpResModel.value activePlan : ${signUpResModel.value.detail?.activePlan}");
      isActive.value = signUpResModel.value.detail?.activePlan ?? false;
      signUpResModel.refresh();
      update();
      isUserCheckLoading.value = false;
    } catch (e, str) {
      isUserCheckLoading.value = false;
      // Future.error(NetworkExceptions.getDioException(e, str, "/api/user/check"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  // Initialize In-App Purchase
  Future<void> _initializeStore() async {
    final bool available = await _inAppPurchase.isAvailable();
    if (!available) {
      print("❌ Store is not available");
      return;
    }
    await loadProducts();

  }

  // Load available products for purchase
  loadProducts() async {
    const Set<String> productIds = {'com.monthly'};  // Add more if needed
    final response = await _inAppPurchase.queryProductDetails(productIds);

    if (response.notFoundIDs.isNotEmpty) {
      print("❌ Products not found: ${response.notFoundIDs}");
    }

    products.value = response.productDetails;
  }

  // Start purchase flow
  Future<void> buyProduct(ProductDetails product) async {
    isLoading.value = true;

    if (_pendingProducts.contains(product.id)) {
      print("⚠️ Cannot buy. Pending transaction for ${product.id}");
      isLoading.value = false;
      Get.snackbar("Purchase Pending", "You have a pending purchase. Please wait.");
      return;
    }

    final purchaseParam = PurchaseParam(productDetails: product, applicationUserName: signUpResModel.value.detail?.id.toString() ?? '');

    try {
      await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
      print("🛒 Initiated purchase for ${product.id}");
      listenToPurchaseStream(isRestore: false);
    } catch (e,str) {
      Get.back();
      showInSnackBar(message: str.toString() );
      print("❌ Purchase exception: $e");
      isLoading.value = false;
    }
  }

  // // Listen to purchase updates
  //  listenToPurchaseUpdates() {
  //   _subscription = _inAppPurchase.purchaseStream.listen(
  //         (purchases) => _handlePurchaseUpdates(purchases),
  //     onDone: () => _subscription?.cancel(),
  //     onError: (error) => print("❌ Purchase stream error: $error"),
  //   );
  // }

  void listenToPurchaseStream({required bool isRestore}) {
    print("listenToPurchaseStream called");

    _subscription = _inAppPurchase.purchaseStream.listen(
          (purchases) async{
        if (isRestore) {
          print('purchase.status == PurchaseStatus.restored ==');
          // Restore flow
          for (var purchase in purchases) {
            print('purchase.status == PurchaseStatus.restored == ${purchase.status == PurchaseStatus.restored}');
            if (purchase.status == PurchaseStatus.restored) {
              if (!_processedPurchaseIds.contains(purchase.productID)) {
                print('Restoring purchase for ${purchase.productID}');
                _processedPurchaseIds.add(purchase.productID);
                restorePurchasesManually(purchase);
              }
            }else{
              toast("Please Buy subscription first ..");
            }
          }
        } else {
          print("skksdjf");
          _handlePurchaseUpdates(purchases);
        }
      },
      onDone: () => _subscription?.cancel(),
      onError: (error) => print("❌ Purchase stream error: $error"),
    );
  }

  // Set<String> _processedPurchaseIds = {};
  // Handle purchase updates: completed, restored, canceled, etc.
  Future<void> _handlePurchaseUpdates(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {

      if (!_processedPurchaseIds.contains(purchase.productID)) {
        print('Restoring purchase for ${purchase.productID}');
        _processedPurchaseIds.add(purchase.productID);
        // Check if purchase status is either purchased or restored
        if (purchase.status == PurchaseStatus.purchased || purchase.status == PurchaseStatus.restored) {
          print("✅ Purchase (or restore) successful: ${purchase.productID}");
          await _handleSuccessfulPurchase(purchase);
        } else if (purchase.status == PurchaseStatus.error) {
          print("❌ Purchase error: ${purchase.error}");
          isLoading.value = false;
        } else if (purchase.status == PurchaseStatus.canceled) {
          print("🚫 Purchase canceled: ${purchase.productID}");
          isLoading.value = false;
          Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin': false});
        } else {
          print("⚠️ Unhandled purchase status: ${purchase.status}");
        }
      }
      print("🔄 Handling purchase: ${purchase.productID}, Status: ${purchase.status}");


    }
  }

  // Handle successful purchase
  Future<void> _handleSuccessfulPurchase(PurchaseDetails purchase) async {
    isLoading.value = false;
    try {
      final payload = {'plan_id': 1};  // Dynamically determine the plan if needed

      final requestModal = {
        'Purchased[transaction_id]': purchase.purchaseID ?? '',
        'Purchased[token]': purchase.verificationData.serverVerificationData,
        'Purchased[request_data]': purchase.verificationData.localVerificationData
      };

      final response = await DioClient().post(
        "/api/plan/buy",
        queryParameters: payload,
        data: dio.FormData.fromMap(requestModal),
        skipAuth: false,
      );

      final result = MessageResponseModel.fromJson(await response);
      hitUserCheck();
      Get.back();
      toast(result.message);
    } catch (e,str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/plan/buy"));
      Get.back();
      showInSnackBar(message: NetworkExceptions.messageData);
      print("❌ Error sending purchase to server: $e");
    }
  }


  Set<String> _processedPurchaseIds = {};

  //
  //   void listenToRecoverUpdates() {
  //     _subscription = _inAppPurchase.purchaseStream.listen(
  //         (purchases) {
  //       // Call the restore method when the purchase stream is updated
  //       for (var purchase in purchases) {
  //         print('purchase.status == PurchaseStatus.restored==${purchase.status == PurchaseStatus.restored}');
  //         // Check if the purchase status is restored
  //         if (purchase.status == PurchaseStatus.restored) {
  //           // Check if this purchase has already been processed
  //           if (!_processedPurchaseIds.contains(purchase.productID)) {
  //             print('Restoring purchase for ${purchase.productID}');
  //             _processedPurchaseIds.add(purchase.productID);
  //             restorePurchasesManually(purchase);
  //           }
  //         }
  //       }
  //     },
  //     onDone: () => _subscription?.cancel(),
  //     onError: (error) => print("❌ Purchase stream error: $error"),
  //   );
  // }

  void dispose() {
    _subscription?.cancel();
  }


  // Restore purchase manually
  Future<void> restorePurchasesManually(PurchaseDetails purchase) async {
    print("🔁 Restoring purchases...");
    await _inAppPurchase.restorePurchases();
    await _recoverPurchase(purchase);
  }



  // Recover purchase after restoration
  Future<void> _recoverPurchase(PurchaseDetails purchase) async {
    try {
      final requestModal = {
        'request_data': purchase.verificationData.localVerificationData
      };
      final response = await DioClient().post(
        "/api/plan/recover",
        data: dio.FormData.fromMap(requestModal),
        skipAuth: false,
      );
      final result = MessageResponseModel.fromJson(await response);
      print("📦 Server response: ${result.message}");
      toast(result.message);
      hitUserCheck();
    } catch (e) {
      print("❌ Error sending purchase to server: $e");
    }
  }

  // Manual renewal: user clicks on the renew button to trigger purchase
  Future<void> renewSubscription() async {
    if (!isActive.value) {
      // Trigger purchase flow if the user’s subscription is inactive
      ProductDetails product = products.first; // Get the correct product from the list
      await buyProduct(product);
    } else {
      Get.snackbar("Active Plan", "You already have an active subscription.");
    }
  }
}


// class InAppPurchaseController extends GetxController {
//   final InAppPurchase _inAppPurchase = InAppPurchase.instance;
//   final Dio _dio = Dio();
//
//   RxList<ProductDetails> products = <ProductDetails>[].obs;
//   RxBool isLoading = false.obs;
//   RxBool isActive = false.obs;
//
//   late final StreamSubscription<List<PurchaseDetails>> _subscription;
//
//   final Set<String> _pendingProducts = {};
//
//
//   @override
//   void onInit() {
//     super.onInit();
//      // hitUserCheck();
//     _initializeStore();
//   }
//
//   @override
//   void onClose() {
//     _subscription.cancel();
//     super.onClose();
//   }
//
//   Rx<SignupResponseModel> signUpResModel = SignupResponseModel().obs;
//   RxBool isUserCheckLoading = true.obs;
//
//   hitUserCheck() async {
//     isUserCheckLoading.value = true;
//     try {
//       final response = DioClient().get("/api/user/check", skipAuth: false);
//       signUpResModel.value = SignupResponseModel.fromJson(await response);
//       isActive.value = signUpResModel.value.detail?.activePlan ? true : false ;
//       signUpData=signUpResModel.value;
//       update();
//       signUpResModel.refresh();
//       isUserCheckLoading.value = false;
//     } catch (e, str) {
//       isUserCheckLoading.value = false;
//       Future.error(
//           NetworkExceptions.getDioException(e, str, "/api/user/check"));
//       showInSnackBar(message: NetworkExceptions.messageData);
//     }
//   }
//
//   // ========== IAP Initialization ==========
//
//   Future<void> _initializeStore() async {
//     final bool available = await _inAppPurchase.isAvailable();
//
//     if (!available) {
//       print("❌ Store is not available");
//       return;
//     }
//
//     // await _inAppPurchase.restorePurchases();
//     await loadProducts();
//   }
//
//    loadProducts() async {
//     const Set<String> productIds = {'com.monthly'}; // Add more if needed
//     final response = await _inAppPurchase.queryProductDetails(productIds);
//
//     if (response.notFoundIDs.isNotEmpty) {
//       print("❌ Products not found: ${response.notFoundIDs}");
//     }
//
//     products.value = response.productDetails;
//   }
//
//   // ========== Purchase Handling ==========
//
//   Future<void> buyProduct(ProductDetails product) async {
//     isLoading.value = true;
//
//     if (_pendingProducts.contains(product.id)) {
//       print("⚠️ Cannot buy. Pending transaction for ${product.id}");
//       isLoading.value = false;
//       Get.snackbar("Purchase Pending", "You have a pending purchase. Please wait.");
//       return;
//     }
//
//     final purchaseParam = PurchaseParam(productDetails: product, applicationUserName: signUpData?.detail?.id.toString() ?? '');
//
//     try {
//       await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
//       print("🛒 Initiated purchase for ${product.id}");
//       listenToPurchaseUpdates();
//     } catch (e) {
//       print("❌ Purchase exception: $e");
//       isLoading.value = false;
//     }
//   }
//
//   void listenToPurchaseUpdates() {
//     _subscription = _inAppPurchase.purchaseStream.listen(
//           (purchases) => _handlePurchaseUpdates(purchases),
//       onDone: () => _subscription.cancel(),
//       onError: (error) => print("❌ Purchase stream error: $error"),
//     );
//   }
//
//   Set<String> _processedPurchaseIds = {};
//
//   void listenToRecoverUpdates() {
//     _subscription = _inAppPurchase.purchaseStream.listen(
//           (purchases) {
//         // Call the restore method when the purchase stream is updated
//         for (var purchase in purchases) {
//           print('purchase.status == PurchaseStatus.restored==${purchase.status == PurchaseStatus.restored}');
//           // Check if the purchase status is restored
//           if (purchase.status == PurchaseStatus.restored) {
//             // Check if this purchase has already been processed
//             if (!_processedPurchaseIds.contains(purchase.productID)) {
//               print('Restoring purchase for ${purchase.productID}');
//               _processedPurchaseIds.add(purchase.productID);
//               restorePurchasesManually(purchase);
//             }
//           }
//         }
//       },
//       onDone: () => _subscription.cancel(),
//       onError: (error) => print("❌ Purchase stream error: $error"),
//     );
//   }
//
//   // void listenToRecoverUpdates() {
//   //   _subscription = _inAppPurchase.purchaseStream.listen(
//   //         (purchases) {
//   //       // Call the restore method when the purchase stream is updated
//   //       for (var purchase in purchases) {
//   //         print('purchase.status == PurchaseStatus.restored==${purchase.status == PurchaseStatus.restored}');
//   //         // Check if the purchase status is restored
//   //         if (purchase.status == PurchaseStatus.restored) {
//   //           print('hfhggfhg');
//   //           restorePurchasesManually(purchase);
//   //         }
//   //       }
//   //     },
//   //     onDone: () => _subscription.cancel(),
//   //     onError: (error) => print("❌ Purchase stream error: $error"),
//   //   );
//   // }
//
//   Future<void> _handlePurchaseUpdates(List<PurchaseDetails> purchases) async {
//     for (final purchase in purchases) {
//       print("🔄 Handling purchase: ${purchase.productID}, Status: ${purchase.status}");
//       purchase.status != PurchaseStatus.purchased;
//
//       switch (purchase.status) {
//         case PurchaseStatus.purchased:
//           print("✅ Purchase successful: ${purchase.productID}");
//           await _handleSuccessfulPurchase(purchase);
//           break;
//
//         case PurchaseStatus.restored:
//           print("♻️ Purchase restored: ${purchase.productID}");
//           await _handleSuccessfulPurchase(purchase);
//           break;
//
//         case PurchaseStatus.error:
//           print("❌ Purchase error: ${purchase.error}");
//           isLoading.value = false;
//           break;
//
//         case PurchaseStatus.canceled:
//           print("🚫 Purchase canceled: ${purchase.productID}");
//           isLoading.value = false;
//           Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin': false});
//           break;
//
//         default:
//           break;
//       }
//     }
//   }
//
//   Future<void> _completePurchase(PurchaseDetails purchase) async {
//     try {
//       await _inAppPurchase.completePurchase(purchase);
//       print("🧾 Completed purchase: ${purchase.productID}");
//     } catch (e) {
//       print("❌ Error completing purchase: $e");
//     }
//   }
//
//   // ========== Restore Flow ==========
//
//   Future<void> restorePurchasesManually(PurchaseDetails purchase) async {
//     print("🔁 Restoring purchases...");
//       await _inAppPurchase.restorePurchases();
//       await _recoverPurchase(purchase);
//   }
//
//
//   // ========== Server Communication ==========
//
//   Future<void> _handleSuccessfulPurchase(PurchaseDetails purchase) async {
//     isLoading.value = false;
//
//     try {
//       final payload = {
//         'plan_id': 1, // You should dynamically determine this
//       };
//
//       final requestModal = {
//         'Purchased[transaction_id]': purchase.purchaseID ?? '',
//         'Purchased[token]': purchase.verificationData.serverVerificationData,
//         'Purchased[request_data]': purchase.verificationData.localVerificationData
//       };
//
//       final response = await DioClient().post(
//         "/api/plan/buy",
//         queryParameters: payload,
//         data: dio.FormData.fromMap(requestModal),
//         skipAuth: false,
//       );
//
//       final result = MessageResponseModel.fromJson(await response);
//       hitUserCheck();
//       Get.back();
//       toast(result.message);
//         // Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin': false});
//     } catch (e) {
//       print("❌ Error sending purchase to server: $e");
//     }
//   }
//
//
//   Future<void> _recoverPurchase(PurchaseDetails purchase) async {
//
//     try {
//       final requestModal = {
//         'request_data': purchase.verificationData.localVerificationData
//       };
//       final response = await DioClient().post(
//         "/api/plan/recover",
//         data: dio.FormData.fromMap(requestModal),
//         skipAuth: false,
//       );
//       final result = MessageResponseModel.fromJson(await response);
//       print("📦 Server response: ${result.message}");
//       toast(result.message);
//
//       hitUserCheck();
//
//     } catch (e) {
//       print("❌ Error sending purchase to server: $e");
//     }
//   }
// }
