import 'package:platform20/export.dart';

class ProfileViewController extends GetxController {
  ChooseRoleModel? selectedRole;
  RxBool isDisplayEditButton = false.obs;
  final preferenceManager = Get.find<PreferenceManger>();
  Rx<SignupResponseModel> signupResponseModel = SignupResponseModel().obs;

  onReady() async {
    if (await PreferenceManger().getAuthToken() != null) {
      _getSavedLoginData();
      isDisplayEditButton.value = true;
    }
    super.onReady();
  }



  String genderText = "";
  var selectedValue;

  _getSavedLoginData() async {
    await preferenceManager.getSavedLoginData().then((value) {
      try {
        signupResponseModel.value = value;
        selectedValue = signupResponseModel.value.detail?.gender ?? "";
        if (selectedValue.toString() == "1") {
          genderText = "Male";
        } else if (selectedValue.toString() == "2") {
          genderText = "Female";
        } else {
          genderText = "Other";
        }
      } catch (e) {
        signupResponseModel.value = SignupResponseModel.fromJson(value);
      }
      signupResponseModel.refresh();
      update();
    });
  }
}
