import '../../../../export.dart';

class ChangePasswordController extends GetxController {
  @override
  void onInit() {
    getArgs();
    super.onInit();
  }

  final PreferenceManger _preferenceManger = Get.put(PreferenceManger());
  PreferenceManger preferenceManger = PreferenceManger();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController currentPasswordController = TextEditingController();

  SignupResponseModel signUpResponseModel = SignupResponseModel();
  FocusNode passwordFocusNode = FocusNode();
  FocusNode confirmPasswordFocusNode = FocusNode();
  FocusNode currentPasswordFocusNode = FocusNode();

  RxBool viewPassword = true.obs;
  RxBool currentPassword = true.obs;
  RxBool confirmViewPassword = true.obs;
  RxBool fromForgot = false.obs;
  var id;

  getArgs() {
    if (Get.arguments != null) {
      id = Get.arguments["id"];
    }
  }

  /*===================================================================== Password Visibility  ==========================================================*/
  showOrHidePasswordVisibility() {
    viewPassword.value = !viewPassword.value;
    viewPassword.refresh();
  }

  showOrHideConfirmPasswordVisibility() {
    confirmViewPassword.value = !confirmViewPassword.value;
  }

  showOrHideCurrentPasswordVisibility() {
    currentPassword.value = !currentPassword.value;
  }

  MessageResponseModel messageResponseModel = MessageResponseModel();
  changePass() async {
    customLoader.show(Get.context);
    var requestModal = {
      "User[old_password]":  Get.previousRoute == AppRoutes.settingScreen? currentPasswordController.text:'',
      "User[password]": passwordController.text,
      "User[confirm_password]": confirmPasswordController.text,
    };
    await DioClient().post('/api/user/change-password',
        data: FormData.fromMap(requestModal), skipAuth: false, queryParameters: {"access-token": id}).then((value) async {
      if (value != null) {
        customLoader.hide();
        MessageResponseModel _loginResponseModel = MessageResponseModel.fromJson(value);
        _preferenceManger.clearLoginData();
        Get.offAllNamed(AppRoutes.logIn);
        showInSnackBar(message: _loginResponseModel.message ?? "");
      }
    }).onError((error, stackTrace) {
      customLoader.hide();
      showInSnackBar(message: NetworkExceptions.messageData);
      Future.error(NetworkExceptions.getDioException(error, stackTrace, "/api/user/change-password"));
    });
  }
}
