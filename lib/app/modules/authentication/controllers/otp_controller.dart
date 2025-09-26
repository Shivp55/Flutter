import 'package:intl_phone_field/countries.dart';
import 'package:platform20/export.dart';

class OtpController extends GetxController {
  TextEditingController pinController = TextEditingController();
  FocusNode focusNode = FocusNode();
  RxInt start = 45.obs;
  static Timer? timer;
  var countryCode;
  var contactNumber;
  final PreferenceManger preferenceManger = Get.find<PreferenceManger>();
  ChooseRoleModel? chooseRoleModel;

  @override
  void onReady() {
    startTimer();
    getArguments();
    super.onReady();
  }

  getArguments() {print('gettttttt ${Get.arguments}');
    if (Get.arguments != null) {
      contactNumber = Get.arguments["argContactNumber"];
      countryCode = Get.arguments["countryCode"];

    }
  }

  void startTimer() {
    start.value = 30;
    const oneSec = const Duration(seconds: 1);
    timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (start.value == 0) {
          timer.cancel();
        } else {
          start.value--;
        }
        update();
      },
    );
    update();
  }

  validateOtp() {
    if (pinController.text.toString() == '') {
      showInSnackBar(message: "Please enter the OTP");
    } else {
      hitVerifyOtpApi();
    }
  }

  Rx<Country> selectedCountry = const Country(
    name: "United States",
    flag: "🇺🇸",
    code: "US",
    dialCode: "1",
    minLength: 10,
    maxLength: 10,
    nameTranslations: {},
  ).obs;

  hitVerifyOtpApi() async {
    customLoader.show(Get.overlayContext!);
    var requestModal = {
      "User[country_code]": countryCode,
      "User[contact_no]": contactNumber,
      "User[otp]": pinController.text.trim(),
      "LoginForm[device_type]": deviceType, //1 for Android and 2 for IOS
      "LoginForm[device_name]": deviceName,
      "LoginForm[device_token]": deviceType,
    };
    try {
      final response = DioClient().post(
        "/api/user/verify-otp",
        data: FormData.fromMap(requestModal),
      );
      OtpResponseModel otpResponseModel = OtpResponseModel.fromJson(await response);

      showInSnackBar(message: otpResponseModel.message ?? '');
      if (Get.previousRoute == AppRoutes.logIn || Get.previousRoute == AppRoutes.signUp) {
        if (otpResponseModel.detail?.roleId == ROLE_CUSTOMER) {
          Get.offNamed(AppRoutes.profile, arguments: {'argFromProfileSetup': false});
        } else {
          Get.offNamed(AppRoutes.profileSetupProvider, arguments: {'argFromProfileSetup': true});
        }
      } else {
        Get.offNamed(AppRoutes.changePassword, arguments: {"id": otpResponseModel.accessToken});
      }

      customLoader.hide();
    } catch (e, str) {
      pinController.text = '';
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/user/verify-otp"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitResendOtpApi({bool resendOtp = false}) async {
    pinController.text = '';
    customLoader.show(Get.overlayContext!);
    var requestModal = {
      "User[country_code]": countryCode,
      "User[contact_no]": contactNumber.toString(),
    };
    try {
      final response = DioClient().post(
        "/api/user/resend-otp",
        data: FormData.fromMap(requestModal),
      );
      MessageResponseModel messageResponseModel = MessageResponseModel.fromJson(await response);
      startTimer();

      // showInSnackBar(message: "${keyYourOtpIs.tr}${messageResponseModel.detail.toString()}");
      showInSnackBar(message: "${messageResponseModel.message}");
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "api/user/resend-otp"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
