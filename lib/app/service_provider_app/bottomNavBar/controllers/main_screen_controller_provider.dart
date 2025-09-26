/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:platform20/app/modules/chat/controller/chat_controller.dart';
import 'package:platform20/app/modules/wallet/controller/wallet_controller.dart';
import 'package:platform20/app/modules/wallet/view/wallet_screen.dart';
import 'package:platform20/app/service_provider_app/Home/views/home_screen_provider.dart';

import '../../../../export.dart';
import '../../../../main.dart';
import '../../../core/utils/helper_widget.dart';
import '../../../data/common_models/message_response_model.dart';
import '../../../data/local_service/preference/preference_manager.dart';
import '../../../data/remote_service/network/dio_client.dart';
import '../../../data/remote_service/network/network_exceptions.dart';
import '../../../modules/authentication/model/data_model/user_details_data_model.dart';
import '../../../modules/authentication/model/response_model/signup_reponse_model.dart';
import '../../../modules/chat/view/chat_screen.dart';
import '../../Home/models/booking_provider_res_model.dart';

import '../../../modules/authentication/controllers/provider_profile_view_controller.dart';
import '../../../modules/authentication/views/provider_profile_screen.dart';
import '../../Home/controllers/home_controller_provider.dart';
import '../../bookings/controllers/booking_screen_controller_provider.dart';
import '../../bookings/views/bookings_screen_provider.dart';

class MainScreenControllerProvider extends GetxController {
  RxInt bottomNavIndex = 0.obs;
  Rx<UserDetailDataModel> userDetailDataModel = UserDetailDataModel().obs;
  final preferenceManager = Get.find<PreferenceManger>();

  var fromLogin = false;

  @override
  void onInit() {
    if (Get.arguments != null) {
      fromLogin = Get.arguments['fromLogin'];
    }
    super.onInit();
  }

  @override
  void onReady() {
    hitUserCheck();
    paginateItemsList();
    hitPatientRequestApi();
    hitBookingListApi();
    _getSavedLoginData();

    super.onReady();
  }

  Rx<SignupResponseModel> signupResponseModel = SignupResponseModel().obs;

  List screens = [
    HomeScreenProvider(),
    BookingsScreenProvider(),
    WalletScreen(),
    ChatScreen(),
    ProviderProfileViewScreen(),
  ];

  updateBottomNavIndex(int index) {
    if (index == 0) {
      bottomNavIndex.value = 0;
      Get.find<HomeControllerProvider>().onReady();
    } else if (index == 1) {
      bottomNavIndex.value = 1;
      Get.find<BookingsScreenControllerProvider>().onReady();
      Get.put(BookingsScreenControllerProvider);
    } else if (index == 2) {
      bottomNavIndex.value = 2;
      Get.find<WalletController>().onReady();
      Get.put(WalletController());
    } else if (index == 3) {
      bottomNavIndex.value = 3;
      Get.find<ChatController>().onReady();
      Get.put(ChatController);
    } else if (index == 4) {
      bottomNavIndex.value = 4;
      Get.find<ProviderProfileViewController>().onReady();
      Get.put(ProviderProfileViewController);
    }
    bottomNavIndex.value = index;
    bottomNavIndex.refresh();
  }

  _getSavedLoginData() async {
    await preferenceManager.getSavedLoginData().then((value) {
      try {
        signupResponseModel.value = value;
        userDetailDataModel.value = signupResponseModel.value.detail!;
      } catch (e) {
        print('catch $e');
        signupResponseModel.value = SignupResponseModel.fromJson(value);
        userDetailDataModel.value = signupResponseModel.value.detail!;
      }
      signupResponseModel.refresh();
      update();
    });
  }

  int page = 0;
  BookingProviderResModel bookingProviderResModel = BookingProviderResModel();
  RxList<BookingListProvider> pendingList = <BookingListProvider>[].obs;

  hitPatientRequestApi() async {
    try {
      final response = DioClient().get(
        "/api/booking/pending-list",
        skipAuth: false,
        queryParameters: {"page": page, "state_id": '3'},
      );
      bookingProviderResModel =
          BookingProviderResModel.fromJson(await response);
      if (page == 0) {
        pendingList.clear();
      }
      pendingList.addAll(bookingProviderResModel.list ?? []);
      pendingList.refresh();
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/booking/pending-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  RxList<BookingListProvider> bookingList = <BookingListProvider>[].obs;

  ScrollController scrollController = ScrollController();

  paginateItemsList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (page < bookingProviderResModel.meta!.pageCount!) {
          page++;
          hitPatientRequestApi();
        }
      }
    });
  }

  Rx<SignupResponseModel> signUpResModel = SignupResponseModel().obs;

  hitUserCheck() async {
    try {
      final response = DioClient().get("/api/user/check", skipAuth: false);
      signUpData = SignupResponseModel.fromJson(await response);
      signUpResModel.value = SignupResponseModel.fromJson(await response);
      PreferenceManger().saveRegisterData(signUpResModel.value);
      if (isSHowDialog == true && fromLogin == true && signUpResModel.value.detail?.activePlan == false) {
        showSubscriptionDialog();
      }
    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/user/check"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitBookingListApi() async {
    try {
      final response = DioClient().get(
        "/api/booking/list",
        skipAuth: false,
        queryParameters: {"page": page, "type": '2'},
      );
      bookingProviderResModel =
          BookingProviderResModel.fromJson(await response);

      bookingList.value = bookingProviderResModel.list ?? [];
      bookingList.refresh();
    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/booking/list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitAcceptRejectApi(
      {required bookingId, required stateId, autoReject = false}) async {
    if (!autoReject) {
      customLoader.show(Get.overlayContext!);
    }
    try {
      final response = DioClient().post(
        "/api/booking/change-state",
        queryParameters: {"id": bookingId, "state_id": stateId},
        skipAuth: false,
      );
      MessageResponseModel messageResponseModel =
          MessageResponseModel.fromJson(await response);
      if (autoReject) {
        showInSnackBar(message: "This order has been auto rejected!");
      } else {
        showInSnackBar(message: messageResponseModel.message ?? "");
      }
      hitPatientRequestApi();
      hitBookingListApi();
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/booking/change-state"));
      // showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  void showSubscriptionDialog() {
    Get.dialog(
      newDialog(),
      barrierDismissible: false,
    );
  }

  newDialog() {
    return AlertDialog(
      backgroundColor: colorGreyInside,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: Get.width,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white54,
              borderRadius: BorderRadius.circular(radius_10),
            ),
            child: const Column(
              children: [
                Text(
                  '60 Days Free Trial',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Starting Today',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
      content: Container(
        decoration: BoxDecoration(
          color: Colors.white54,
          borderRadius: BorderRadius.circular(radius_10),
        ),
        padding: EdgeInsets.all(margin_10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '£10 per month',
              style: TextStyle(
                fontSize: font_20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Starting On ${DateFormat('dd MMM yyyy').format(DateTime.now().add(Duration(days: 60)))}',
              style: TextStyle(
                fontSize: font_14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            Divider(color: Colors.grey),
            _FeatureItem(
                "Global Access – Search for freelancers locally or in different countries."),
            _FeatureItem(
                "Browse & Search – Explore a wide range of professionals, from hairdressers to handymen."),
            _FeatureItem(
                "Direct Booking – Schedule appointments instantly with no hidden fees."),
            _FeatureItem(
                "Ratings & Reviews – See real feedback from other clients to make informed choices."),
            _FeatureItem(
                "No commission - You only have to pay the monthly subscription fee to the platform."),
            Divider(color: Colors.grey),
            Text(
              'Account :  ${signupResponseModel.value.detail?.email}',
              style: TextStyle(
                fontSize: font_12,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.start,
            ),
            MaterialButtonWidget(
              onPressed: () {
                Get.back();
                Get.toNamed(AppRoutes.subscription);
              },
              buttonRadius: radius_10,
              buttonColor: colorGreen,
              buttonText: "Subscribe",
              textColor: Colors.white,
              padding: height_12,
            ).paddingOnly(top: margin_15),
            MaterialButtonWidget(
              onPressed: () {
                Get.back();
              },
              buttonRadius: radius_10,
              buttonColor: colorGreen,
              buttonText: "Remind me later",
              textColor: Colors.white,
              padding: height_12,
            ).paddingOnly(top: margin_10),
          ],
        ),
      ),
    );
  }

  Widget _FeatureItem(String featureText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("✅ "),
        Flexible(
            child: Text(
          featureText,
          maxLines: 3,
          style: TextStyle(fontSize: 10),
        )),
      ],
    );
  }
}
