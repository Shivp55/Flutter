import 'package:flutter/foundation.dart';
import 'package:platform20/export.dart';

import '../model/notification_model.dart';

class SettingScreenController extends GetxController {
  final PreferenceManger _preferenceManger = Get.put(PreferenceManger());
  NotificationModel notificationModel = NotificationModel();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  void onClick(bool value) {
    value = !value;
  }

  // RxBool notificationState = false.obs;

  hitNotificationOnOff() async {
    await DioClient()
        .get('/api/user/notification', skipAuth: false)
        .then((value) {
      if (value != null) {
        try {
          SignupResponseModel signupResponseModel =
              SignupResponseModel.fromJson(value);
          print('signupResponseModel ${signupResponseModel.detail?.isNotify}');
          isNotify.value = signupResponseModel.detail?.isNotify ?? 0;
          isNotify.refresh();

          _preferenceManger.saveRegisterData(signupResponseModel);

          showInSnackBar(message: signupResponseModel.message.toString());
        } catch (e) {
          print('error $e');
        }
      }
    }).onError((error, stackTrace) {
      Future.error(NetworkExceptions.getDioException(
          error, stackTrace, "/api/user/notification"));
    });
  }

  hitDeleteAccountApiCall({password}) async {
    customLoader.show(Get.overlayContext);
    var reqBody = {
      "User[password]": password,
    };
    await DioClient()
        .post('/api/user/delete-account', skipAuth: false,data :FormData.fromMap(reqBody))
        .then((value) async {
      if (value != null) {
        customLoader.hide();
        ResponseModel _loginResponseModel = ResponseModel.fromJson(value);
        await GoogleSignIn().signOut();
        _preferenceManger.clearLoginData();
        await GoogleSignIn().signOut();
        Get.offAllNamed(AppRoutes.chooseRole);
        showInSnackBar(message: _loginResponseModel.message ?? "");
      }
    }).onError((error, stackTrace) {
      customLoader.hide();
      showInSnackBar(message: error.toString());
      Future.error(NetworkExceptions.getDioException(
          error, stackTrace, "/api/user/delete-account"));
    });
  }

  changePass() async {
    var requestModal = {
      "User[password]": passwordController.text,
      "User[confirm_password]": confirmPasswordController.text,
    };
    await DioClient()
        .post('/api/user/change-password', data: FormData.fromMap(requestModal))
        .then((value) async {
      if (value != null) {
        customLoader.hide();
        ResponseModel _loginResponseModel = ResponseModel.fromJson(value);
        _preferenceManger.clearLoginData();
        Get.offAllNamed(AppRoutes.logIn);
        showInSnackBar(message: _loginResponseModel.message ?? "");
      }
    }).onError((error, stackTrace) {
      customLoader.hide();
      showInSnackBar(message: error.toString());
      Future.error(NetworkExceptions.getDioException(
          error, stackTrace, "/api/user/change-password"));
    });
  }

  @override
  void onInit() {
    getData();
    super.onInit();
    updateFaceEnableIdStatus();
  }

  RxInt isNotify = 0.obs;
  RxBool isFaceEnable = false.obs;

  getData() async {
    SignupResponseModel signupResponseModel =
        await _preferenceManger.getSavedLoginData();
    isNotify.value = signupResponseModel.detail?.isNotify ?? 0;
    print(signupResponseModel.detail?.isNotify);
  }
  updateFaceEnableIdStatus() async{
    isFaceEnable.value =  await PreferenceManger().getFaceEnable() ?? false;
    print("isFaceEnable ${isFaceEnable.value}");
  }
}
