import 'package:intl_phone_field/countries.dart';
import 'package:platform20/export.dart';

import '../model/response_model/forgot_response_model.dart';

class ForgetPasswordController extends GetxController {
  final formGlobalKey = GlobalKey<FormState>();
  RxInt selectLoginType = 1.obs;
  Rx<Country> selectedCountry = const Country(
    name: "United States",
    flag: "🇺🇸",
    code: "US",
    dialCode: "1",
    minLength: 10,
    maxLength: 10,
    nameTranslations: {},
  ).obs;
  TextEditingController mobileNumberTextController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();

  hitForgetApi() async {
    Get.focusScope?.unfocus();
    // customLoader.show(Get.overlayContext!);
    var requestModal = {
      "User[email]": selectLoginType.value == 1 ? emailController.text.trim() : "",
      "User[contact_no]": selectLoginType.value != 2 ? "" : mobileNumberTextController.text.trim(),
      "User[country_code]": selectLoginType.value == 2 ? "+" + selectedCountry.value.dialCode.toString().replaceAll("+", "") : "",
    };
    try {
      final response = DioClient().post(
        "/api//user/forgot-password",
        data: FormData.fromMap(requestModal),
      );
      ForgotResponseModel messageResponseModel = ForgotResponseModel.fromJson(await response);

      showInSnackBar(message: messageResponseModel.detail.otp.toString());
      if (selectLoginType.value != 1) {
        Get.toNamed(
          AppRoutes.otpScreen,
          arguments: {
            "argContactNumber": messageResponseModel.detail.contactNo,
            "countryCode": messageResponseModel.detail.countryCode,
          },
        );
      }

      if (messageResponseModel.detail.otp.toString() != "") {
        // showInSnackBar(message: messageResponseModel.detail.otp.toString(), time: 3000);
        showInSnackBar(message: messageResponseModel.message.toString(), time: 3000);
        mobileNumberTextController.clear();
      } else {
        showInSnackBar(message: messageResponseModel.message);
        emailController.clear();
        Get.offAllNamed(AppRoutes.logIn);
      }
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/user/forgot-password"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
