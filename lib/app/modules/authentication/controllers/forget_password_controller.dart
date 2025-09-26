/*
 *
 *  * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 *  * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 *  * All Rights Reserved.
 *  * Proprietary and confidential :  All information contained herein is, and remains
 *  * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 *  * Unauthorized copying of this file, via any medium is strictly prohibited.
 *
 */

import '../../../../export.dart';
import '../../../data/remote_service/network/network_exceptions.dart';

class ForgetPasswordController extends GetxController {
  RxBool isMobileNumberFocus = false.obs;
  RxBool isEmailFocus = false.obs;
  final formGlobalKey = GlobalKey<FormState>();

  Rx<MessageResponseModel> messageResponseModel = MessageResponseModel().obs;

  TextEditingController mobileNumberTextController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController forgetEmailController = TextEditingController();

  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();

  hitForgetAPI() {
    var requestModel = {
      "Email": forgetEmailController.text.trim().toLowerCase(),
    };
    APIRepository.dioClient!
        .post("/Account/ForgetPassword", data: FormData.fromMap(requestModel))
        .then((value) {
      Future.delayed(Duration(seconds: 2), () {
        Get.offAll(() => LoginScreen());
        forgetEmailController.clear();
      });
    }).onError((error, stackTrace) {
      Future.error(NetworkExceptions.getDioException(
          error, stackTrace, "/Account/ForgetPassword"));
      customLoader.hide();
      toast(error);
    });
  }
}
