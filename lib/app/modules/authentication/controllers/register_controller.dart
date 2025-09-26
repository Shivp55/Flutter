/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:intl_phone_field/countries.dart';

import '../../../../../export.dart';

class RegisterController extends GetxController {
  @override
  void onInit() {
    _getRole();
    super.onInit();
  }

  Rx<ChooseRoleModel> userRole = ChooseRoleModel().obs;

  _getRole() async {
    userRole.value = await getUserRole();
  }

  TextEditingController firstController = TextEditingController();
  TextEditingController lastController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController mobileNumberTextController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  final formGlobalKey = GlobalKey<FormState>();
  FocusNode passwordFocusNode = FocusNode();
  FocusNode confirmPasswordFocusNode = FocusNode();
  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode loginFocusNode = FocusNode();
  RxBool viewPassword = true.obs;
  RxBool tCCheck = false.obs;
  RxBool isAgreed = false.obs;
  RxBool viewConfirmPassword = true.obs;
  final PreferenceManger preferenceManger = Get.find<PreferenceManger>();

  Rx<Country> selectedCountry = const Country(
    name: "United States",
    flag: "🇺🇸",
    code: "US",
    dialCode: "1",
    minLength: 10,
    maxLength: 10,
    nameTranslations: {},
  ).obs;

  hitSignUpApi() async {
    if(tCCheck.value==false){
      showInSnackBar(message: "Please accept Terms & Conditions");
      return;
    }
    customLoader.show(Get.overlayContext);
    var requestModal = {
      "User[first_name]": firstController.text.toString().trim().capitalized(),
      "User[last_name]": lastController.text.toString().trim().capitalized(),
      "User[email]": emailController.text.toString().trim(),
      "User[contact_no]": mobileNumberTextController.text.trim(),
      "User[country_code]":
          "+" + selectedCountry.value.dialCode.toString().replaceAll("+", ""),
      "User[password]": passwordController.text.toString().trim(),
      "User[confirm_password]":
          confirmPasswordController.text.toString().trim(),
      "User[role_id]": userRole.value.roleType,
    };
    print('requestModal $requestModal ');
    try {
      final response = DioClient()
          .post("/api/user/signup", data: FormData.fromMap(requestModal));
      SignupResponseModel signUpResModel =
          SignupResponseModel.fromJson(await response);
      saveDataToLocalStorage(signUpResModel);
      customLoader.hide();
      if (signUpResModel.detail?.roleId == ROLE_CUSTOMER) {
        if (signUpResModel.detail?.otpVerified == 0) {
          showInSnackBar(message: "${signUpResModel.message}", time: 3000);
          clearFields();
          Get.toNamed(AppRoutes.otpScreen, arguments: {
            "argContactNumber": signUpResModel.detail?.contactNo,
            "countryCode": "+" "${selectedCountry.value.dialCode}",
          });
        } else {
          showInSnackBar(message: signUpResModel.message.toString());
          clearFields();
          Get.toNamed(AppRoutes.profile, arguments: {
            "loginDataModel": signUpResModel,
            "argFromProfileSetup": true,
            "code": "+" "${selectedCountry.value.dialCode}",
          });
        }
      } else {
        if (signUpResModel.detail?.otpVerified == 0) {
          // showInSnackBar(message: "OTP is ${signUpResModel.detail?.otp}", time: 3000);
          showInSnackBar(message: "${signUpResModel.message}", time: 3000);
          clearFields();
          Get.toNamed(AppRoutes.otpScreen, arguments: {
            "argContactNumber": signUpResModel.detail?.contactNo,
            "countryCode": "+" "${selectedCountry.value.dialCode}",
          });
        } else {
          showInSnackBar(message: signUpResModel.message.toString());
          clearFields();
          Get.toNamed(AppRoutes.profileSetupProvider, arguments: {
            "loginDataModel": signUpResModel,
            "argFromProfileSetup": true,
            "code": "+" "${selectedCountry.value.dialCode}",
          });
        }
      }
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/user/signup"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  clearFields() {
    firstController.clear();
    lastController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    mobileNumberTextController.clear();
    mobileNumberTextController.clear();
    formGlobalKey.currentState?.reset();
    passwordFocusNode.unfocus();
    confirmPasswordFocusNode.unfocus();
    emailFocusNode.unfocus();
    loginFocusNode.unfocus();
    isAgreed.value = false;
    tCCheck.value=false;
  }

  showOrHidePasswordVisibility() {
    viewPassword.value = !viewPassword.value;
    update();
  }

  saveDataToLocalStorage(SignupResponseModel value) {
    PreferenceManger().saveRegisterData(value);
    signUpData = value;
    PreferenceManger().saveAuthToken(value.accessToken);
  }

  showOrHideConfirmPasswordVisibility() {
    viewConfirmPassword.value = !viewConfirmPassword.value;
    update();
  }

  void validateSignUpData() {
    if (formGlobalKey.currentState!.validate()) {
      if (isAgreed.value) {
        hitSignUpApi();
      } else {
        toast("Please accept Terms & Conditions");
      }
    }
  }

  @override
  void dispose() {
    customLoader.hide();
    super.dispose();
  }
}
