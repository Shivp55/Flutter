import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:platform20/export.dart';

class ProviderProfileViewController extends GetxController {
  RxInt selectedTab = 0.obs;
  int page = 0;

  RxString createdByName = "".obs;
  RxString bio = "".obs;
  var createdByAddress;
  RxString createdByContact = "".obs;
  RxString createdByCountryCode = "".obs;
  RxString createdByEmail = "".obs;
  RxString createdByProfileImage = "".obs;
  var createdByBio;
  RxString createAddress = "".obs;
  RxString createdByWebLink = "".obs;
  RxString createdByFreshaLink = "".obs;
  RxString createdByInstaLink = "".obs;
  RxString createdByGoogleLink = "".obs;
  RxString createdByFacebookLink = "".obs;
  RxString createdByLinkedIn = "".obs;

  RxString accountHolderName = "".obs;
  RxString accountNumber = "".obs;
  RxString ibanNumber = "".obs;
  RxList<dynamic> bankServiceList = <dynamic>[].obs;
  SignupResponseModel signupResponseModel = SignupResponseModel();
  @override
  void onInit() {
    getProfileData();
    super.onInit();
  }

  onReady() {
    update();
    super.onReady();
  }

  hitTransactionAccountListApi() async {
    customLoader.show(Get.context);
    try {
      DioClient().get(
        "/api/transaction/account-list",
        skipAuth: false,
        queryParameters: {"page": '0'},
      ).then((value) {
        if (value["list"].length == 0) {
          accountHolderName.value = "";
          accountNumber.value = "";
          ibanNumber.value = "";
        } else {
          for (int i = 0; i < value["list"].length; i++) {
            if (value['list'][i]['type_id'] == 1) {
              accountHolderName.value =
                  value['list'][i]['acc_holder_name'] ?? "";
              accountNumber.value = value['list'][i]['account_no'] ?? "";
              ibanNumber.value = value['list'][i]['iban_no'] ?? "";
            }
          }
        }
      });
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/transaction/account-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    } finally {
      customLoader.hide();
    }
  }

  getProfileData() async {
    // final aUserStr = await storage.read(signUpResponseModel);

    //
    //   createdByEmail.value = aUserStr["detail"]["email"]??"";

    final aUserStr = await storage.read(signUpResponseModel);
    final Map<String, dynamic> userMap = jsonDecode(aUserStr);
    createdByName.value = userMap["detail"]["full_name"] ?? "";
    bio.value = userMap["detail"]["bio"] ?? "";

    createdByName.value =  userMap["detail"]["full_name"] ?? "";
    bio.value =  userMap["detail"]["bio"] ?? "";
    createdByEmail.value = userMap["detail"]["email"] ?? "";
    createdByContact.value = userMap["detail"]["contact_no"] ?? "";
    createAddress.value = userMap["detail"]["address"] ?? "";
    createdByWebLink.value = userMap["detail"]["website_link"] ?? "";
    createdByFreshaLink.value = userMap["detail"]["fresha_link"] ?? "";
    createdByGoogleLink.value = userMap["detail"]["google_link"] ?? "";
    createdByInstaLink.value = userMap["detail"]["instagram_link"] ?? "";
    createdByFacebookLink.value = userMap["detail"]["facebook_link"] ?? "";
    createdByLinkedIn.value = userMap["detail"]["linkedin_link"] ?? "";
    createdByProfileImage.value = userMap["detail"]["profile_file"] ?? "";
  }
}
