/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:local_auth/local_auth.dart';
import 'package:platform20/export.dart';

import '../../nointernet/network_controller.dart';
import '../../nointernet/no_internet_screen.dart';
import '../../splash/splash_animation.dart';


class SplashController extends GetxController  with GetSingleTickerProviderStateMixin{
  bool isAuthenticated = false;
  final LocalAuthentication auth = LocalAuthentication();
  bool isDeviceSupported = false;
  List<BiometricType>? availableBiometrics;

  String animationType = "zoomIn";
  late AnimationController animationController;
  late SplashAnimation splashAnimation;

  @override
  void onInit() {
    animationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    splashAnimation = SplashAnimation(
      controller: animationController,
      animationType: animationType,
    );

    animationController.forward();
    checkDeviceSupported();
    Get.put(NetworkController());
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    checkInternetAvailable();

    super.onInit();
  }

  checkDeviceSupported() {
    auth.isDeviceSupported().then((bool isSupported) {
      isDeviceSupported = isSupported;
    });
    if (isDeviceSupported) {
      getAvailableBiometrics();
    }
  }

  getAvailableBiometrics() async {
    try {
      availableBiometrics = await auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      availableBiometrics = <BiometricType>[];
      print(e);
    }
  }

  void checkInternetAvailable() async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      Get.to(
        NoInternetConnectionScreen(
          screenType: 0,
        ),
      )?.then((value) {
        checkInternetAvailable();
      });
    } else {
      _navigateToNextScreen();
    }
  }

  _navigateToNextScreen() => Timer(Duration(milliseconds: 3500), () async {
    /*   if (appExpirationDateCheck()) {
          appExpirationDialog();
        } else {*/
    if (await PreferenceManger().getStatusFirstLaunch() == null) {
      Get.offAllNamed(AppRoutes.onBoarding);
    } else {
      preferenceManger.setFaceIDCallFirstTime(false);
      if (await PreferenceManger().getAuthToken() != null) {
        if (fromNotification == false) {
          hitUserCheck();
        }
      } else {
        Get.offAllNamed(AppRoutes.chooseRole);
      }
    }
  });

  // bool appExpirationDateCheck() {
  //   return DateTime.now().isAfter(
  //     DateTime(2025, 01, 28).add(
  //       Duration(days: 15),
  //     ),
  //   );
  // }

  hitUserCheck() async {
    try {
      final response = DioClient().get("/api/user/check", skipAuth: false);
      //signUpData = SignupResponseModel.fromJson(await response);
      SignupResponseModel signUpResModel =
      SignupResponseModel.fromJson(await response);
      print('signUpResModel.detail?.roleId.toString()');
      print(signUpResModel.detail?.roleId.toString());
      print(signUpResModel.detail?.roleId.runtimeType.toString());
      PreferenceManger().saveRegisterData(signUpResModel);
      handleFaceIDLogin(signUpResModel);
      // _navigateScreen(signUpResModel);
    } catch (e, str) {
      Get.offAllNamed(AppRoutes.logIn);
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/user/check"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  saveDataToLocalStorage(SignupResponseModel value) {
    PreferenceManger().saveAuthToken(value.accessToken ?? "");
    PreferenceManger().setLoginData(value);
  }

  _navigateScreen(SignupResponseModel signUpResModel) {
    preferenceManger.setFaceIDCallFirstTime(false);
    if (signUpResModel.detail?.isProfileSetup == 1) {
      if (signUpResModel.detail?.roleId == ROLE_CUSTOMER) {
        Get.offAllNamed(AppRoutes.mainScreen);
      } else {
        if (signUpResModel.detail?.isApproved == 1) {
          Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':true});
        } else if (signUpResModel.detail?.isApproved == 3) {
          Get.offAllNamed(AppRoutes.profileSetupProvider, arguments: {
            "loginDataModel": signUpResModel,
            "argFromProfileSetup": true,
            "code": "+" "${signUpResModel.detail?.countryCode}",
          });
        } else {
          underReviewDialog();
        }
      }
    } else {
      Get.offAllNamed(AppRoutes.logIn);
    }
  }

  Future<bool> isBiometricAvailable() async {
    bool isAvailable = await auth.canCheckBiometrics;
    if (!isAvailable) {
      final List<BiometricType> availableBiometrics =
      await auth.getAvailableBiometrics();
      return availableBiometrics.isNotEmpty;
    }
    return isAvailable;
  }

  Future<bool> authenticate() async {
    try {
      return await auth.authenticate(
        localizedReason: 'Authenticate with Face ID',
        // useErrorDialogs: true,
        // stickyAuth: true,
      );
    } on PlatformException catch (e) {
      print('Error during authentication: ${e.message}');
      return false;
    }
  }

  // Future<void> handleFaceIDLogin(SignupResponseModel? signUpResModel) async {
  //   bool isAvailable = await isBiometricAvailable();
  //   print("isAvailable login $isAvailable");
  //   if (await PreferenceManger().getFaceEnable() == true) {
  //
  //     if (isAvailable) {
  //       bool isAuthenticated = await authenticate();
  //       print("isAuthenticated $isAuthenticated");
  //       if (isAuthenticated) {
  //
  //         _navigateScreen(signUpResModel!);
  //       } else if(!isAuthenticated) {
  //
  //         _navigateScreen(signUpResModel!);
  //       }
  //     }
  //   } else {
  //
  //     if (signUpResModel?.detail?.roleId == ROLE_CUSTOMER) {
  //       Get.offAllNamed(AppRoutes.mainScreen);
  //     } else {
  //       Get.offAllNamed(AppRoutes.mainScreenProvider);
  //     }
  //   }
  // }

  Future<void> handleFaceIDLogin(SignupResponseModel? signUpResModel) async {
    bool isAvailable = await isBiometricAvailable();
    print("isAvailable login $isAvailable");


    if (await PreferenceManger().getFaceEnable() == true) {


      if (isAvailable) {
        bool isAuthenticated = await authenticate();
        print("isAuthenticated $isAuthenticated");
        if (isAuthenticated) {
          _navigateScreen(signUpResModel!);
        }else{
          Get.offAllNamed(AppRoutes.chooseRole);
        }
      }
    } else {
      print("Face ID authentication is not enabled.");
      if (signUpResModel?.detail?.roleId == ROLE_CUSTOMER) {
        Get.offAllNamed(AppRoutes.mainScreen);
      } else {
        Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':true});
      }
    }
  }
}

