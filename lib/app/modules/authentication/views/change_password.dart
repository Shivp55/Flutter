/*
 * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';
import '../../../core/utils/validator.dart';
import '../controllers/change_password_controller.dart';

class ChangePasswordScreen extends GetView<ChangePasswordController> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) {
          return;
        }
        Get.back();
        if (Get.previousRoute == AppRoutes.settingScreen) {
          Get.back();
        } else {
          await PreferenceManger().clearLoginData();
          Get.offAllNamed(AppRoutes.logIn);
        }
      },
      child: Scaffold(
          body: Container(
        width: Get.width,
        height: Get.height,
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(
                  ic_background,
                ))),
        child: _body(),
      )),
    );
  }

  _body() {
    return Column(
      children: [
        NewAppBar(
            bgColor: appColor,
            appBarTitleText: Get.previousRoute == AppRoutes.otpScreen ? keyResetPassword.tr : keyChangePassword.tr,
            onTap: () async {
              if (Get.previousRoute == AppRoutes.settingScreen) {
                Get.back();
              } else {
                await PreferenceManger().clearLoginData();
                Get.offAllNamed(AppRoutes.logIn);
              }
            }),
        SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Get.previousRoute == AppRoutes.settingScreen
                    ? Obx(
                        () => TextFieldWidget(
                            styleColor: appColor,
                            radius: radius_7,
                            inputAction: TextInputAction.next,
                            inputType: TextInputType.emailAddress,
                            obscureText: controller.currentPassword.value,
                            textController: controller.currentPasswordController,
                            // tvHeading: "Current Password",
                            hint: "Current Password",
                            hintStyle: TextStyle(color: appColor),
                            contentPadding: EdgeInsets.symmetric(horizontal: margin_10),
                            suffixIcon: GestureDetector(
                              onTap: () {
                                controller.showOrHideCurrentPasswordVisibility();
                              },
                              child: Icon(
                                (controller.currentPassword.value == true) ? Icons.visibility_off : Icons.visibility,
                                color: colorGreen,
                                size: font_18,
                              ),
                            ),
                            validate: (value) => PasswordFormValidator.validateConfirmPassword(value),
                            focusNode: controller.currentPasswordFocusNode),
                      ).marginOnly(top: margin_20)
                    : SizedBox(),
                Obx(
                  () => TextFieldWidget(
                      styleColor: appColor,
                      radius: radius_7,
                      inputAction: TextInputAction.next,
                      inputType: TextInputType.emailAddress,
                      obscureText: controller.viewPassword.value,
                      textController: controller.passwordController,
                      // tvHeading: "New Password",
                      hint: "New Password",
                      hintStyle: TextStyle(color: appColor),
                      contentPadding: EdgeInsets.symmetric(horizontal: margin_10),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          controller.showOrHidePasswordVisibility();
                        },
                        child: Icon(
                          (controller.viewPassword.value == true) ? Icons.visibility_off : Icons.visibility,
                          color: colorGreen,
                          size: font_18,
                        ),
                      ),
                      validate: (value) => PasswordFormValidator.validateNewPassword(value),
                      focusNode: controller.passwordFocusNode),
                ).marginSymmetric(vertical: margin_20),
                Obx(
                  () => TextFieldWidget(
                      styleColor: appColor,
                      radius: radius_7,
                      contentPadding: EdgeInsets.symmetric(horizontal: margin_10),
                      // tvHeading: "Confirm Password",
                      hint: "Confirm Password",
                      hintStyle: TextStyle(color: appColor),
                      obscureText: controller.confirmViewPassword.value,
                      textController: controller.confirmPasswordController,
                      suffixIcon: GestureDetector(
                        onTap: () {
                          controller.showOrHideConfirmPasswordVisibility();
                        },
                        child: Icon(
                          (controller.confirmViewPassword.value == true) ? Icons.visibility_off : Icons.visibility,
                          color: colorGreen,
                          size: font_18,
                        ),
                      ),
                      validate: (value) => PasswordFormValidator.validateConfirmNewPasswordMatch(
                            value: value,
                            password: controller.passwordController.text,
                          ),
                      focusNode: controller.confirmPasswordFocusNode),
                ),
                SizedBox(
                  height: height_30,
                ),
                MaterialButtonWidget(
                  buttonColor: colorGreen,
                  minWidth: Get.width,
                  buttonRadius: radius_10,
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      controller.changePass();
                    }
                  },
                  buttonText: 'Save',
                  textColor: Colors.white,
                )
              ],
            ).marginSymmetric(horizontal: margin_15),
          ),
        ),
      ],
    );
  }
}
