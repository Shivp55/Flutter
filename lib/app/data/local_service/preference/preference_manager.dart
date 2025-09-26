import '../../../../export.dart';
import '../../../modules/authentication/model/remember_me.dart';

double lowerValue = 50;
double upperValue = 1000;

class PreferenceManger {
  static bool? isNewArrival = false;
  static bool? isTopItem = false;
  static double lowerValue = 50;
  static double upperValue = 1000;
  static int rating = 0;
  static String size = "";

  static const String isFirstLaunch = "isFirstLaunch";
  static const String authToken = "authToken";
  static const String roleleee = "roleleee";
  static const String loginResponseModel = "loginResponseModel";
  static const String staticResponseModel = "staticResponseModel";
  static const String rememberMe = "rememberMe";
  static const String isNotification = "isNotification";
  static const String email = "email";
  static const String password = "password";
  static const String rememberMeTeacher = "rememberMeTeacher";
  static const String notificationOn = "notificationOn";
  static const String defaultCurrency = "defaultCurrency";
  static const String changeLanguage = "changeLanguage";
  static const String userRole = "userRole";
  static const String isFaceEnable = "isFaceEnable";

  saveRole(ChooseRoleModel role) async {
    storage.write(userRole, role);
  }


  Future getRole() async {
    return await storage.read(userRole);
  }

  firstLaunch(bool? isFirstCheck) {
    storage.write(isFirstLaunch, isFirstCheck);
  }




  setRoleeee(int? isRoleleee) {
    storage.write(roleleee, isRoleleee);
  }

  saveAuthToken(String? token) {
    storage.write(authToken, token);
  }

  saveLoginType(bool value) {
    storage.write("skip", value);
  }

  getLoginType() {
    return storage.read("skip");
  }

  setFaceEnable(bool isFaceIdEnable) async {
    storage.write(isFaceEnable, isFaceIdEnable);
    print('isFaceEnable${isFaceIdEnable}');
  }

  Future getFaceEnable() async {
    return await storage.read(isFaceEnable);
  }

  getAuthToken() async {
    return await storage.read(authToken);
  }

  getStatusFirstLaunch() {
    return storage.read(isFirstLaunch);
  }

  getRolee() {
    return storage.read(roleleee);
  }

  saveRegisterData(SignupResponseModel? model) async {
    String asdf = jsonEncode(model);
    storage.write(signUpResponseModel, asdf);
    getSavedLoginData();
  }

  fetchRegisterData() async {
    return await storage.read(signUpResponseModel);

  }

  setFaceIDCallFirstTime(bool isFirstTime){
    return  storage.write('isFirstTimeFaceIDSave',isFirstTime);
  }
  getFaceIDCallFirstTime(){
    return storage.read('isFirstTimeFaceIDSave');
  }


  setLoginData(SignupResponseModel? signUpData) async {
    final userStr =
        storage.write(signUpResponseModel, jsonEncode(signUpData!.toJson()));
    return userStr;
  }

  getSavedLoginData() async {
    await storage.read(signUpResponseModel);
    Map<String, dynamic>? userMap;
    final userStr = await storage.read(signUpResponseModel);
    print("userStr $userStr");
    if (userStr != null) userMap = jsonDecode(userStr) as Map<String, dynamic>;
    if (userMap != null) {
      SignupResponseModel user = SignupResponseModel.fromJson(userMap);
      print("user $user");
      return user;
    }
    return null;
  }

  saveRemeberMeData(RememberMeModel? model) async {
    storage.write(rememberMe, jsonEncode(model));
  }

  clearRemeberMeData() {
    storage.remove(rememberMe);
  }

  clearLoginData() {
    storage.remove(signUpResponseModel);
    storage.remove(authToken);
    storage.remove(notificationOn);
  }

  Future getsaveRemeberData() async {
    Map<String, dynamic>? userMap;
    final userStr = await storage.read(rememberMe);
    print("userStr remberme $userStr");
    if (userStr != null) userMap = jsonDecode(userStr) as Map<String, dynamic>;
    if (userMap != null) {
      RememberMeModel user = RememberMeModel.fromJson(userMap);
      return user;
    }
    return null;
  }

  saveNotification(bool? notify) {
    storage.write(notificationOn, notify);
  }

  getNotification() {
    return storage.read(notificationOn);
  }

  saveLocalLanguageData(LanguageTypeModel languageDataModel) async {
    storage.write(changeLanguage, languageDataModel);
  }

  Future getLocalLanguageData() async {
    return await storage.read(changeLanguage);
  }

  saveRememberMeData(RememberMeModel? model) async {
    storage.write(rememberMe, jsonEncode(model));
  }

  savePassword(var password) {
    storage.write(password, password);
  }

  clearRememberMeData() {
    storage.remove(rememberMe);
  }
}
