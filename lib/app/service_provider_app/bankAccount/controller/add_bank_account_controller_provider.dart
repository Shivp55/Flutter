
import 'dart:core';

import '../../../../export.dart';
import '../model/add_bank_account_listing_model.dart';

class AddBankAccountControllerProvider extends GetxController {
  RxList<dynamic> bankServiceList = <dynamic>[].obs;
  RxList<bool> selectedBankAccount = <bool>[].obs;

  @override
  void onInit() {
    super.onInit();
    //hitTransactionAccountListApi();
  }


  hitTransactionAccountListApi({bool isFromDrawer = false}) async {
    customLoader.show(Get.context);
    try {
      final response = await DioClient().get(
        "/api/transaction/account-list",
        skipAuth: false,
        queryParameters: {"page": '0'},
      );
      BankAccountListingModel bankAccountListingModel =
      BankAccountListingModel.fromJson(await response);

      bankServiceList.clear();
      bankServiceList.addAll(bankAccountListingModel.list ?? []);


      if (isFromDrawer == true) {
        Get.back();
        Get.toNamed(AppRoutes.addBankAccountScreenProvider);
      }
      selectedBankAccount.value =
          List.generate(bankServiceList.length, (index) => false);
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/transaction/account-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    } finally {
     customLoader.hide();
    }
  }

  hitAccountDeleteApi(String accountID)async{
    print("AAA");
    customLoader.show(Get.context);
    var request = {'account_id': accountID};
    try {
      final response = DioClient().get(
        "/api/transaction/delete-account",
        queryParameters: request,
        skipAuth: false,
      );
      print("response account delete $response");
      BankAccountListingModel bankAccountListingModel = BankAccountListingModel.fromJson(await response);
      customLoader.hide();
      await hitTransactionAccountListApi(isFromDrawer: false);
    } catch (e, str) {
     customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/transaction/delete-account",));
      showInSnackBar(message: NetworkExceptions.messageData);
    }finally{
     customLoader.hide();
    }
  }

  hitSetAccount(String accountID)async{
    customLoader.show(Get.context);
    var request = {'account_id': accountID};
    try {
      final response = DioClient().get(
        "api/transaction/set-default-account",
        queryParameters: request,
        skipAuth: false,
      );
      print("response account delete $response");
      BankAccountListingModel bankAccountListingModel = BankAccountListingModel.fromJson(await response);
       customLoader.hide();
      await hitTransactionAccountListApi(isFromDrawer: false);

    } catch (e, str) {
      //customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
        e, str, "api/transaction/set-default-account",));
      showInSnackBar(message: NetworkExceptions.messageData);
    }finally{
     // customLoader.hide();
    }
  }

}