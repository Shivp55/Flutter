/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'app/core/location_details.dart';
import 'app/data/push_notification_manager.dart';

import 'app/modules/logger/logger_utils.dart';
import 'app/modules/nointernet/dependency.dart';
import 'app/modules/splash-module/binding/binding.dart';
import 'export.dart';

var log = Logger();
GetStorage storage = GetStorage();
PreferenceManger preferenceManger = PreferenceManger();
CustomLoader customLoader = CustomLoader();
SignupResponseModel? signUpData;
var tempDir;
var deviceName, deviceType, deviceID, roleType, deviceVersion, deviceToken;
var currentLatitude, currentLongitude;
RxBool isFaceIdEnabled = false.obs;
bool fromNotification = false;

var isSHowDialog=true;

class GlobalVariable {
  static final GlobalKey<ScaffoldMessengerState> navState = GlobalKey<ScaffoldMessengerState>();
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  initApp();
  getDeviceData();
  stripeInit();

  DependencyInjection.init();
  await GetStorage.init();

  try {
    if (Platform.isAndroid) {
      await Firebase.initializeApp(
          options: FirebaseOptions(
              apiKey: 'AIzaSyCldAG4c8N4YyIbBNUJqqjxoQNtjfvfz1U',
              appId: '1:751101321925:android:36c2cc0675ddeeb20f06ac',
              messagingSenderId: '751101321925',
              projectId: 'platform-you-96859'));
    } else {
      await Firebase.initializeApp();
    }
  } catch (e, st) {
    print('e.toString()');
    print(e.toString());
  }

  tempDir = await getTemporaryDirectory();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));
  await PushNotificationsManager().init();
}

stripeInit() {
  //testing
  // Stripe.publishableKey =
    //    'pk_test_51QNVGdEFTWTDte17yBUVBa9ViQ0uo5kmcrxoFJr1rg58FTsl9PR6zNYYa3ttAC9HdmVnRzKv1T7fW0O7eSvn8UoV00Xqp6s6Lh';
  // Stripe.publishableKey = 'pk_test_51QqCiqRxjeBGpgOE3j7nWGA0XDnyf7sEIWY2DNMO6tSgo01fbaEFQCQykVkFADQ9i1jporREP7tEKtHShvXa8I6R00b66cEYXz';
// lives
  Stripe.publishableKey = 'pk_live_51QqCiqRxjeBGpgOEjpkerbQBlvphsDVWGjSjAiAU1icH9WlvAVT6jV6TUD4VByZFaJq09WitzTWb6O2zjT7E19gb00acAXuJAm';
}


initApp() async {
  runApp(MyApp());
}

Future<void> getCurrentLocation() async {
  try {
    LocationDetails locationDetails = await LocationServices.getInstance().getCurrentLocation();
    currentLongitude = locationDetails.longitude;
    currentLatitude = locationDetails.latitude;
  } catch (e, str) {}
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus!.unfocus();
        }
      },
      child: ScreenUtilInit(
        builder: (context, widget) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaleFactor: 1.0,
          ),
          child: GetMaterialApp(
            /*theme: ThemeConfig.lightTheme.copyWith(
                scaffoldBackgroundColor: Colors.black,
                backgroundColor: Colors.black,
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: colorAppColors2,
                  selectionHandleColor: Colors.transparent,
                  selectionColor: colorAppColors2,
                )),*/
            theme: ThemeData(primaryColor: Colors.black, scaffoldBackgroundColor: colorGreyInside
                // primarySwatch:Colors.white
                ),
            initialBinding: SplashBinding(),
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
            scaffoldMessengerKey: GlobalVariable.navState,
            debugShowCheckedModeBanner: false,
            enableLog: true,
            logWriterCallback: LoggerX.write,
            locale: TranslationService.locale,
            fallbackLocale: TranslationService.fallbackLocale,
            translations: TranslationService(),
            builder: EasyLoading.init(),
            defaultTransition: Transition.cupertino,
          ),
        ),
      ),
    );
  }
}

getDeviceData() async {
  getCurrentLocation();
  DeviceInfoPlugin info = DeviceInfoPlugin();
  if (Platform.isAndroid) {
    AndroidDeviceInfo androidDeviceInfo = await info.androidInfo;
    deviceName = androidDeviceInfo.model;
    deviceToken = androidDeviceInfo.id;
    deviceID = androidDeviceInfo.id;
    deviceVersion = androidDeviceInfo.version.release;
    deviceType = "1";
  } else if (Platform.isIOS) {
    IosDeviceInfo iosDeviceInfo = await info.iosInfo;
    deviceName = iosDeviceInfo.model;
    deviceID = iosDeviceInfo.identifierForVendor;
    deviceVersion = iosDeviceInfo.systemVersion;
    deviceType = "2";
  }
}
