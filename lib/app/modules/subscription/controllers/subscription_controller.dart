/*
 * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

// import 'package:flutter_inapp_purchase/flutter_inapp_purchase.dart';

import '../../../../../export.dart';
import '../model/plan_model.dart';
import '../model/subscription_response_model.dart';
import '../model/subscription_success_response_model.dart';

class SubscriptionController extends GetxController {
  bool plansLoader = false;


  List<SubscriptionData>? subscriptionList = [];
  SubscriptionData? selectedPlan;
  Rx<MessageResponseModel> messageResponseModel = MessageResponseModel().obs;
  RxList<PlanModel> planList = <PlanModel>[].obs;

  @override
  void onReady() {
    // hitUserCheck();
    hitSubscriptionPlanIndexApi();
    // _getSavedLoginData();
    super.onReady();
  }


  Rx<SignupResponseModel> signUpResModel = SignupResponseModel().obs;
  RxBool isUserCheckLoading = true.obs;

  hitUserCheck() async {
    isUserCheckLoading.value = true;
    try {
      final response = DioClient().get("/api/user/check", skipAuth: false);
      signUpResModel.value = SignupResponseModel.fromJson(await response);
      update();
      signUpResModel.refresh();
      isUserCheckLoading.value = false;
    } catch (e, str) {
      isUserCheckLoading.value = false;

      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/user/check"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitSubscriptionPlanIndexApi({imageID, index}) async {
    try {
      final response =
          await DioClient().get("/api/plan/index", skipAuth: false);
      final List<dynamic> listData = response['list'] ?? [];
      planList.value = listData.map((e) => PlanModel.fromJson(e)).toList();
      update();
    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/plan/index"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  // Rx<UserDetailDataModel> userDetailDataModel = UserDetailDataModel().obs;
  // Rx<SignupResponseModel> signupResponseModel = SignupResponseModel().obs;
  //
  // _getSavedLoginData() async {
  //   await PreferenceManger().getSavedLoginData().then((value) {
  //     try {
  //       signupResponseModel.value = value;
  //       userDetailDataModel.value = signupResponseModel.value.detail!;
  //     } catch (e) {
  //       print('catch $e');
  //       signupResponseModel.value = SignupResponseModel.fromJson(value);
  //       userDetailDataModel.value = signupResponseModel.value.detail!;
  //     }
  //     signupResponseModel.refresh();
  //     update();
  //   });
  // }
  //

}
