/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/app/modules/authentication/controllers/forget_controller.dart';
import 'package:platform20/app/modules/authentication/controllers/provider_profile_view_controller.dart';

import '../../../../export.dart';
import '../controllers/change_password_controller.dart';

class AuthenticationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(
      () => LoginController(),
    );
    Get.lazyPut<RegisterController>(
      () => RegisterController(),
    );
    Get.lazyPut<ForgetPasswordController>(
      () => ForgetPasswordController(),
    );
    Get.lazyPut<OtpController>(
      () => OtpController(),
    );
    Get.lazyPut<ProfileController>(
      () => ProfileController(),
    );
    Get.lazyPut<ProfileViewController>(
      () => ProfileViewController(),
    );
    Get.lazyPut<ProviderProfileViewController>(
      () => ProviderProfileViewController(),
    );
    Get.lazyPut<ForgetPasswordController>(
      () => ForgetPasswordController(),
    );
    Get.lazyPut<OtpController>(
      () => OtpController(),
    );
    Get.lazyPut<ProfileController>(
      () => ProfileController(),
    );
    Get.lazyPut<ChangePasswordController>(
      () => ChangePasswordController(),
    );
  }
}
