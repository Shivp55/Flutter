/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:flutter/foundation.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:jwt_decode_full/jwt_decode_full.dart';
import 'package:local_auth/local_auth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../../export.dart';
import '../model/remember_me.dart';

class LoginController extends GetxController {
  UserCredential? userCredential;
  TextEditingController mobileNumberTextController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController mobileEditTextController = TextEditingController();
  TextEditingController dialCodeTextController = TextEditingController();

  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  FocusNode phoneFocusNode = FocusNode();

  Rx<ChooseRoleModel> userRole = ChooseRoleModel().obs;
  RxInt userIndexRole = 0.obs;

  RxBool viewPassword = true.obs;
  RxBool isRememberMe = false.obs;
  RxBool isRememberAppleData = true.obs;
  CustomLoader customLoader = CustomLoader();
  RxInt selectLoginType = 1.obs;
  final PreferenceManger _preferenceManger = Get.put(PreferenceManger());
  RememberMeModel? _rememberMeModel;
  Rx<Country> selectedCountry = const Country(
    name: "United States",
    flag: "🇺🇸",
    code: "US",
    dialCode: "1",
    minLength: 10,
    maxLength: 10,
    nameTranslations: {},
  ).obs;

  onReady() {
    // if (kDebugMode) {
    //   emailController.text = 'lucky@toxsl.in';
    //   passwordController.text = 'Admin@123';
    // }
    super.onReady();
  }

  @override
  void onInit() {
    _getUserRole();
    _getUserIndexRole();
    getRememberMeData();
    updateFirstTimeLaunchStatus();
    super.onInit();
  }

  _getUserRole() async {
    userRole.value = await getUserRole();
  }

  _getUserIndexRole() {
    userIndexRole.value = _preferenceManger.getRolee();
  }

  @override
  void onClose() {
    super.onClose();
  }

  @override
  void dispose() {
    customLoader.hide();
    super.dispose();
  }

  hitLoginApi() async {
    customLoader.show(Get.overlayContext!);
    var requestModal = {
      "LoginForm[username]": selectLoginType.value == 1 ? emailController.text.trim() : mobileEditTextController.text.trim(),
      "LoginForm[password]": passwordController.text.trim(),
      "LoginForm[role_id]": userRole.value.roleType,
      "LoginForm[device_type]": deviceType,
      "LoginForm[device_name]": deviceName,
      "LoginForm[device_token]": "$deviceToken",

    };
    try {
      final response = DioClient().post(
        "/api/user/login",
        data: FormData.fromMap(requestModal),
      );
      SignupResponseModel signUpResModel = SignupResponseModel.fromJson(await response);
      saveDataToLocalStorage(signUpResModel);

      if (signUpResModel.detail?.isProfileSetup == 0) {
        if (signUpResModel.detail?.roleId == ROLE_CUSTOMER) {
          if (signUpResModel.detail?.otpVerified == 1) {
            showInSnackBar(message: signUpResModel.message.toString());
            Get.toNamed(AppRoutes.profile, arguments: {
              "loginDataModel": signUpResModel,
              "argFromProfileSetup": true,
              "social": false,
              "code": "+" "${selectedCountry.value.dialCode}",
            });
          } else {
            // showInSnackBar(message: "OTP is ${signUpResModel.detail?.otp} ", time: 3000);
            showInSnackBar(message: "OTP is ${signUpResModel.message}", time: 3000);
            Get.toNamed(AppRoutes.otpScreen, arguments: {
              "argContactNumber": signUpResModel.detail?.contactNo,
              "countryCode": "${signUpResModel.detail?.countryCode}",
            });
          }
        } else {
          showInSnackBar(message: signUpResModel.message.toString());
          if (signUpResModel.detail?.otpVerified == 1) {
            Get.toNamed(AppRoutes.profileSetupProvider, arguments: {
              "loginDataModel": signUpResModel,
              "argFromProfileSetup": true,
              "social": false,
              "code": "+" "${selectedCountry.value.dialCode}",
            });
          } else {
            // showInSnackBar(message: "OTP is ${signUpResModel.detail?.otp} ", time: 3000);
            showInSnackBar(message: "OTP is ${signUpResModel.message}", time: 3000);
            Get.toNamed(AppRoutes.otpScreen, arguments: {
              "argContactNumber": signUpResModel.detail?.contactNo,
              "countryCode": "${signUpResModel.detail?.countryCode}",
            });
          }
        }
      } else {
        if (signUpResModel.detail?.roleId == ROLE_CUSTOMER) {
          Get.offAllNamed(AppRoutes.mainScreen);
          preferenceManger.setFaceIDCallFirstTime(false);
        } else {
          if (signUpResModel.detail?.isApproved == 1) {
            preferenceManger.setFaceIDCallFirstTime(false);
            Get.offAllNamed(AppRoutes.homeScreenProvider);
            Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':true});
            preferenceManger.setFaceIDCallFirstTime(false);
          } else if (signUpResModel.detail?.isApproved == 3) {
            Get.toNamed(AppRoutes.profileSetupProvider, arguments: {
              "loginDataModel": signUpResModel,
              "argFromProfileSetup": false,
              "code": "+" "${selectedCountry.value.dialCode}",
            });
          } else {
            underReviewDialog();
          }
        }
      }
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/user/login"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  showOrHidePasswordVisibility() {
    viewPassword.value = !viewPassword.value;
    update();
  }

  saveDataToLocalStorage(SignupResponseModel? signUpResponseModel) async {
    _preferenceManger.clearRemeberMeData();
    await _preferenceManger.saveAuthToken(signUpResponseModel?.accessToken ?? "");
    await _preferenceManger.setLoginData(signUpResponseModel);
    if (selectLoginType.value == 1) {
      _rememberMeModel = RememberMeModel(
        email: signUpResponseModel?.detail?.email,
        password: passwordController.text.trim(),
        countryIsoCode: '',
        countryCode: '',
        mobile: "",
      );
    } else {
      _rememberMeModel = RememberMeModel(
        countryIsoCode: selectedCountry.value.code ?? '',
        countryCode: signUpResponseModel!.detail?.contactNo != null && signUpResponseModel.detail!.contactNo!.contains('+')
            ? signUpResponseModel.detail?.countryCode
            : "+${signUpResponseModel.detail?.countryCode}",
        mobile: signUpResponseModel.detail?.contactNo ?? "",
        email: '',
        password: passwordController.text.trim(),
      );
    }
    update();
    if (isRememberMe.value == true) {
      _preferenceManger.saveRememberMeData(_rememberMeModel);
      _preferenceManger.savePassword(_rememberMeModel?.password);
    } else {
      _preferenceManger.clearRememberMeData();
    }
  }

  getRememberMeData() async {


      var email=_rememberMeModel?.email.toString();
      if(email!.contains('appleid')){
        return;
      }
      else {
        _rememberMeModel = await PreferenceManger().getsaveRemeberData();
        emailController.text = _rememberMeModel?.email.toString() ?? "";
        passwordController.text = _rememberMeModel?.password.toString() ?? "";
        mobileEditTextController.text =
            _rememberMeModel?.mobile.toString() ?? "";
        getCountry(
            countryCode: _rememberMeModel?.countryCode?.replaceAll('+', ''));

        if (emailController.text.isNotEmpty ||
            mobileEditTextController.text.isNotEmpty) {
          isRememberMe.value = true;
        }
      }

    // selectedCountry.value = _rememberMeModel?.countryCode.toString() ?? "";

  }

  getCountry({countryCode}) {
    countries.forEach(
      (element) {
        if (element.dialCode.toString() == countryCode.toString().replaceAll("+", "")) {
          selectedCountry.value = element;

          selectedCountry.refresh();
        }
      },
    );
  }

  Future logInGoogle() async {
    try {
      userCredential = await signInWithGoogle();

      debugPrint("hjkfshfsjkfhdk======>${userCredential?.user}");
      customLoader.show(Get.overlayContext);
      socailLoginApiCall(type: "google");
    } catch (e) {
      customLoader.hide();
    }
  }

  RxBool isFirstTimeLaunch = false.obs;

  Future signInWithGoogle() async {
    try{
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      // Obtain the auth details from the request
      final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken ?? "",
        idToken: googleAuth?.idToken ?? "",
      );

      debugPrint("signInWithGoogle=====>${credential}====>${googleUser}");
      return await FirebaseAuth.instance.signInWithCredential(credential);
    }catch(e,st){
      print('Google sign-in error: $e ===>$st');
    }

  }

  updateFirstTimeLaunchStatus() async{
    isFirstTimeLaunch.value =  await PreferenceManger().getStatusFirstLaunch() ?? false;
    print("isFirstTimeLaunch ${isFirstTimeLaunch.value}");
  }

/*

  Future signInWithApple({List<Scope> scopes = const []}) async {
    //  perform the sign-in request
    final result = await TheAppleSignIn.performRequests(
        [AppleIdRequest(requestedScopes: scopes)]);
    //  check the result
    switch (result.status) {
      case AuthorizationStatus.AuthorizationStatus.authorized:
        final appleIdCredential = result.credential!;
        final oAuthProvider = OAuthProvider('apple.com');
        final credential = oAuthProvider.credential(
          idToken: String.fromCharCodes(appleIdCredential.identityToken!),
          accessToken:
              String.fromCharCodes(appleIdCredential.authorizationCode!),
        );
        return await FirebaseAuth.instance.signInWithCredential(credential);
      case AuthorizationStatus.AuthorizationStatus.error:
        throw PlatformException(
          code: 'ERROR_AUTHORIZATION_DENIED',
          message: result.error.toString(),
        );

      case AuthorizationStatus.AuthorizationStatus.cancelled:
        throw PlatformException(
          code: 'ERROR_ABORTED_BY_USER',
          message: 'Sign in aborted by user',
        );
      default:
        throw UnimplementedError();
    }
  }
*/

  appleLogin() async {
    return await SignInWithApple.getAppleIDCredential(scopes: [
      AppleIDAuthorizationScopes.email,
      AppleIDAuthorizationScopes.fullName,
    ]);
  }

  var firstNameIos;
  var lastNameIos;

  Future loginWithApple() async {
    try {

      AuthorizationCredentialAppleID userCredential = await appleLogin();
      print("userCredential $userCredential");
      print("userCredential ${userCredential.givenName}");
      print("userCredential ${userCredential.familyName}");

      firstNameIos = userCredential.givenName ?? '';

      lastNameIos = userCredential.familyName ?? '';

      final jwtData = jwtDecode(userCredential.identityToken ?? '');
      var email = jwtData.payload['email'];
      print(email);
      print('jwtData');
      print(jwtData.payload);

      isRememberAppleData.value = false;

      socailLoginApiCall(type: "apple", email: email, userId: userCredential.userIdentifier);
    } catch (e, str) {
      debugPrint("apple SignIn Exception ${e.toString()}");
      debugPrint("apple SignIn Exception $str");
    }
  }

  socailLoginApiCall({type, email, userId}) async {
    final nameParts = userCredential?.user?.displayName?.split(' ');
    final firstName = nameParts?[0];
    final lastName = (nameParts?.length ?? 0) > 1 ? nameParts?.sublist(1).join(' ') : '';

    var requestModal = {
      "User[role_id]": userRole.value.roleType,
      "LoginForm[device_type]": deviceType,
      "LoginForm[device_name]": deviceName,
      "LoginForm[device_token]": "$deviceToken",
      "User[provider]": type,
      "User[userId]": userId ?? userCredential?.user?.uid ?? '',
      "User[email]": email ?? userCredential?.user?.email ?? "",
      "User[first_name]": firstNameIos ?? firstName ?? "",
      "User[last_name]": lastNameIos ?? lastName ?? '',
      "User[profile_file]": userCredential?.user?.photoURL ?? "",
    };

    try {
      customLoader.hide();
      final response = DioClient().post(
        "/api/user/social-login",
        data: FormData.fromMap(requestModal),
      );

      SignupResponseModel signUpResModel = SignupResponseModel.fromJson(await response);
      saveDataToLocalStorage(signUpResModel);

      if (signUpResModel.detail?.isProfileSetup == 0) {
        if (signUpResModel.detail?.roleId == ROLE_CUSTOMER) {
          if (signUpResModel.detail?.otpVerified == 1) {
            Get.toNamed(AppRoutes.profile, arguments: {
              "loginDataModel": signUpResModel,
              "argFromProfileSetup": false,
              "social": true,
              "code": "+" "${selectedCountry.value.dialCode}",
            });
          } else {
            // showInSnackBar(message: "OTP is ${signUpResModel.detail?.otp} ", time: 3000);
            showInSnackBar(message: "OTP is ${signUpResModel.message}", time: 3000);
            Get.toNamed(AppRoutes.otpScreen, arguments: {
              "argContactNumber": signUpResModel.detail?.contactNo,
              "countryCode": "${signUpResModel.detail?.countryCode}",
            });
          }
        } else {
          showInSnackBar(message: signUpResModel.message.toString());
          if (signUpResModel.detail?.otpVerified == 1) {
            Get.toNamed(AppRoutes.profileSetupProvider, arguments: {
              "loginDataModel": signUpResModel,
              "argFromProfileSetup": false,
              "social": true,
              "code": "+" "${selectedCountry.value.dialCode}",
            });
          } else {
            // showInSnackBar(message: "OTP is ${signUpResModel.detail?.otp} ", time: 3000);
            showInSnackBar(message: "OTP is ${signUpResModel.message}", time: 3000);
            Get.toNamed(AppRoutes.otpScreen, arguments: {
              "argContactNumber": signUpResModel.detail?.contactNo,
              "countryCode": "${signUpResModel.detail?.countryCode}",
            });
          }
        }
      } else {
        if (signUpResModel.detail?.roleId == ROLE_CUSTOMER) {
          Get.offAllNamed(AppRoutes.mainScreen);
        } else {
          if (signUpResModel.detail?.isApproved == 1) {
            Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':true});
          } else if (signUpResModel.detail?.isApproved == 3) {
            Get.toNamed(AppRoutes.profileSetupProvider, arguments: {
              "loginDataModel": signUpResModel,
              "argFromProfileSetup": false,
              "code": "+" "${selectedCountry.value.dialCode}",
            });
          } else {
            underReviewDialog();
          }
        }
      }
      customLoader.hide();
    } catch (e, str) {
      print("ERROR @@: $e,$str");

      Future.error(NetworkExceptions.getDioException(e, str, "/api/user/social-login"));
      customLoader.hide();
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  final LocalAuthentication _localAuth = LocalAuthentication();

  Future<bool> isBiometricAvailable() async {
    bool isAvailable = await _localAuth.canCheckBiometrics;
    if (!isAvailable) {
      final List<BiometricType> availableBiometrics = await _localAuth.getAvailableBiometrics();
      return availableBiometrics.isNotEmpty;
    }
    return isAvailable;
  }

  Future<bool> authenticate() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Authenticate with Face ID',
        // useErrorDialogs: true,
        // stickyAuth: true,
      );
    } on PlatformException catch (e) {
      print('Error during authentication: ${e.message}');
      return false;
    }
  }

  Future<void> handleFaceIDLogin() async {
    bool isAvailable = await isBiometricAvailable();
    print("isAvailable login $isAvailable");
    if (isAvailable) {
      bool isAuthenticated = await authenticate();
      if (isAuthenticated) {
        hitLoginApi();
      } else {
        showInSnackBar(message: "Authentication failed");
      }
    } else {
      showInSnackBar(message: "Face ID not available");
    }
  }


}
