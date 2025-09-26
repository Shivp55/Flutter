/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import '../../../../../export.dart';
import '../../../core/widgets/country_picker.dart';

class LoginScreen extends GetView<LoginController> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: _bodyWidget(),
    );
  }

  _bodyWidget() {
    return Stack(
      children: [
        AssetImageWidget(
          imageUrl: 'assets/icons/backImagee.png',
          imageWidth: Get.height,
          imageFitType: BoxFit.fill,
          imageHeight: Get.height,
        ),
        ListView(
          children: [
            authHeader(textt: 'Login'),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextView(
                  text: 'Enter details to login your account.',
                  textStyle: textStyleBody1().copyWith(
                      fontFamily: FontFamily.publicSans,
                      color: Colors.white,
                      fontSize: font_14,
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: Get.height * .05,
                ),
                _selectWidget(),
                SizedBox(
                  height: Get.height * .005,
                ),
                _formWidget(),
                _forgotPassword(),
                SizedBox(
                  height: Get.height * .03,
                ),
                if (controller.userIndexRole.value == 2) ...[
                  GestureDetector(
                    onTap: () {
                      Get.offAllNamed(AppRoutes.mainScreen);
                    },
                    child: TextView(
                      text: 'Login as guest',
                      textStyle: textStyleTitle()
                          .copyWith(color: Colors.white, fontSize: font_14, fontFamily: FontFamily.publicSans,),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * .02,
                  ),
                ],
                MaterialButtonWidget(
                  buttonRadius: radius_10,
                  buttonColor: colorAppColors,
                  buttonText: keyLogin.tr,
                  textColor: Colors.white,
                  padding: margin_13,
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      controller.hitLoginApi();

                    }
                  },
                ).marginSymmetric(horizontal: margin_15),
                InkWell(
                  onTap: () async {
                    if(await PreferenceManger().getFaceIDCallFirstTime() == false){
                      if (await PreferenceManger().getFaceEnable() == true) {
                        controller.handleFaceIDLogin();
                      } else {
                        PreferenceManger().setFaceEnable(true);
                        controller.handleFaceIDLogin();
                      }
                    }else{
                      showInSnackBar(message: "Face Id is not enable, Please log in with your credentials.");
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_15),
                    width: Get.width,
                    padding: EdgeInsets.all(margin_13),
                    decoration: BoxDecoration(color: Colors.white, border: Border.all(color: colorAppColors, width: width_1), borderRadius: BorderRadius.circular(radius_10)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AssetImageWidget(
                          imageUrl: 'assets/icons/face_id.png',
                          imageHeight: height_18,
                          color: colorAppColors2,
                        ).paddingOnly(right: margin_8),
                        TextView(text: "Sign In With Face ID", textStyle: textStyleButton().copyWith(color: colorAppColors, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: Get.height * .02,
                ),
                Column(
                  children: [
                    TextView(
                      text: 'Or Sign In With',
                      textStyle: textStyleTitle()
                          .copyWith(color: Colors.white, fontSize: font_14, fontFamily: FontFamily.publicSans,),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          onTap: () {
                            controller.logInGoogle();
                          },
                          child: AssetImageWidget(
                            imageUrl: iconGoogle,
                            imageHeight: height_30,
                            imageWidth: height_30,
                          ),
                        ),
                        SizedBox(
                          width: width_10,
                        ),
                        Platform.isIOS
                            ? InkWell(
                          splashColor: Colors.transparent,
                          onTap: () {
                            controller.loginWithApple();
                          },
                          child: AssetImageWidget(
                            imageUrl: iconIOS,
                            imageHeight: height_30,
                            imageWidth: height_30,
                          ),
                        )
                            : emptySizeBox(),
                      ],
                    ).marginSymmetric(vertical: margin_15),
                  ],
                ),
                SizedBox(
                  height: Get.height * .01,
                ),
              ],
            ).marginSymmetric(vertical: margin_10),
            SizedBox(height: Get.height * 0.01), // Add some space at the bottom
            alreadyHaveAnAccount(),
            SizedBox(height: Get.height * 0.01),
          ],
        )
      ],
    );
  }




  // Widget _faceIdSetting() => Row(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         Container(
  //           height: height_50,
  //           width: height_50,
  //           child: Obx(
  //             () => Transform.scale(
  //               scale: 0.8,
  //               child: Switch(
  //                 inactiveTrackColor: greyColor,
  //                 activeTrackColor: colorAppColors2,
  //                 trackOutlineColor: MaterialStateProperty.resolveWith<Color?>(
  //                     (Set<MaterialState> states) {
  //                   if (states.contains(MaterialState.disabled)) {
  //                     return greyColor;
  //                   }
  //                   return Colors.transparent; // Use the default color.
  //                 }),
  //                 thumbColor: MaterialStatePropertyAll(Colors.white),
  //                 value: controllers.isFaceEnable.value,
  //                 onChanged: (val) {
  //                   controllers.isFaceEnable.value =
  //                       !controllers.isFaceEnable.value;
  //                   controllers.isFaceEnable.refresh();
  //                   // controllers.hitNotificationOnOff();
  //                 },
  //               ),
  //             ),
  //           ),
  //         ),
  //         TextView(
  //           text: keyEnableFaceId.tr,
  //           textStyle:
  //               TextStyle(fontWeight: FontWeight.w600, color: colorAppColors),
  //           textAlign: TextAlign.start,
  //         )
  //       ],
  //     );

  _formWidget() {
    return Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.disabled,
        child: Obx(() => Column(
              children: [
                controller.selectLoginType.value == 1
                    ? TextFieldWidget(
                        maxLength: 50,
                        hint: keyEmailAddress.tr,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: margin_14,
                          horizontal: margin_15,
                        ),
                        inputType: TextInputType.emailAddress,
                        textController: controller.emailController,
                        validate: (value) {
                          if (value!.isEmpty)
                            return keyEmailEmpty.tr;
                          else if (!GetUtils.isEmail(value.trim()))
                            return keyInvalidEmail.tr;
                          else
                            return null;
                        },
                        focusNode: controller.emailFocusNode)
                    : _phoneNo(),
                _password()
              ],
            ).marginOnly(top: margin_20, left: margin_15, right: margin_15)));
  }

  _phoneNo() {
    return Obx(
      () => CountryPicker(
        onChange: (phone) {
          if (phone.number == "0") {
            controller.mobileEditTextController.text = "";
          }
        },
        fillColor: Colors.transparent,
        borderRadius: radius_10,
        headingColor: colorWhite,
        selectedCountry: controller.selectedCountry.value,
        textController: controller.mobileEditTextController,
        countryController: controller.countryController,
        focusNode: controller.mobileNumberFocusNode,
        isShadow: false,
        borderColor: true,
        onCountryChanged: (country) {
          controller.selectedCountry.value = country;
          controller.selectedCountry.refresh();
        },
      ),
    );
  }

  _password() {
    return Obx(() {
      return TextFieldWidget(
              contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_18),
              inputType: TextInputType.visiblePassword,
              hint: keyPassword.tr,
              obscureText: controller.viewPassword.value,
              suffixIcon: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    controller.showOrHidePasswordVisibility();
                  },
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  icon: Icon(
                    controller.viewPassword.value ? Icons.visibility_off : Icons.visibility,
                    color: colorAppColors2,
                    size: font_15,
                  )),
              textController: controller.passwordController,
              validate: (value) => Validator.fieldChecker(value, keyPassword.tr),
              maxLength: 30,
              focusNode: controller.passwordFocusNode)
          .paddingOnly(top: margin_15);
    });
  }

  _selectWidget() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                controller.selectLoginType.value = 1;
                controller.passwordController.clear();
                formKey.currentState!.reset();
                controller.getRememberMeData();
                controller.update();
              },
              child: Row(
                children: [
                  SizedBox(
                    height: height_10,
                    width: height_10,
                    child: Radio(
                      fillColor: controller.selectLoginType.value == 1 ? MaterialStateProperty.all(colorAppColors) : MaterialStateProperty.all(Colors.white),
                      value: controller.selectLoginType.value,
                      groupValue: 1,
                      onChanged: (v) {
                        controller.selectLoginType.value = 1;
                        controller.passwordController.clear();
                        formKey.currentState!.reset();
                        controller.getRememberMeData();
                      },
                    ),
                  ),
                  SizedBox(
                    width: width_10,
                  ),
                  TextView(
                      text: keyEmailID.tr,
                      textStyle: textStyleBodyMedium().copyWith(
                        fontSize: font_16,
                        fontFamily: FontFamily.publicSans,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      )),
                ],
              ),
            ),
            SizedBox(
              width: width_50,
            ),
            InkWell(
              onTap: () {
                controller.selectLoginType.value = 2;
                controller.passwordController.clear();
                controller.getRememberMeData();
                formKey.currentState?.reset();
              },
              child: Row(
                children: [
                  SizedBox(
                    height: height_10,
                    width: height_10,
                    child: Radio(
                        value: controller.selectLoginType.value,
                        groupValue: 2,
                        activeColor: colorAppColors,
                        fillColor: controller.selectLoginType.value == 2 ? MaterialStateProperty.all(colorAppColors) : MaterialStateProperty.all(Colors.white),
                        onChanged: (v) {
                          controller.selectLoginType.value = 2;
                        }),
                  ),
                  SizedBox(
                    width: width_10,
                  ),
                  TextView(
                      text: keyPhoneNumber2.tr,
                      textStyle: textStyleBodyMedium().copyWith(
                        fontSize: font_16,
                        fontFamily: FontFamily.publicSans,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      )),
                ],
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: margin_15));
  }

  _forgotPassword() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        rememberMeWidget(),
        InkWell(
            onTap: () {
              Get.toNamed(AppRoutes.forgotPassword);
            },
            child: TextView(
              text: keyForgotPassword.tr + "?",
              textStyle: textStyleTitle().copyWith(color: Colors.white, fontSize: font_14, fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500),
            )),
      ],
    ).marginSymmetric(horizontal: margin_15, vertical: margin_10);
  }

  rememberMeWidget() {
    return Row(
      children: [
        Obx(() => Transform.scale(
              scale: 1.0,
              child: Checkbox(
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                  checkColor: colorAppColors2,
                  side: MaterialStateBorderSide.resolveWith(
                    (states) => BorderSide(width: 2.0, color: colorAppColors2),
                  ),
                  fillColor: MaterialStateProperty.resolveWith((states) {
                    return Colors.transparent;
                  }),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius_4)),
                  value: controller.isRememberMe.value,
                  onChanged: (val) {
                    controller.isRememberMe.value = val!;
                    controller.update();
                  }),
            )),
        TextView(
            text: " " + keyRememberMe.tr,
            textStyle: textStyleBodyMedium().copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w400,
              fontFamily: FontFamily.publicSans,
            ))
      ],
    );
  }

  alreadyHaveAnAccount() {
    return Text.rich(
      TextSpan(children: [
        TextSpan(
            text: ' ${stringDontHaveAccount.tr} ',
            recognizer: new TapGestureRecognizer()
              ..onTap = () {
                Get.toNamed(AppRoutes.signUp);
              },
            style: TextStyle(fontFamily: FontFamily.publicSans, color: Colors.white, fontWeight: FontWeight.w500, fontSize: font_14),
            children: [
              TextSpan(
                text: stringRegister.tr,
                style: TextStyle(fontFamily: FontFamily.publicSans, color: Colors.white, fontWeight: FontWeight.w600, fontSize: font_14),
                recognizer: new TapGestureRecognizer()
                  ..onTap = () {
                    Get.toNamed(AppRoutes.signUp);
                  },
              )
            ])
      ]),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: FontFamily.publicSans,
        color: Colors.black,
        fontSize: font_16,
        fontWeight: FontWeight.w400,
      ),
    ).paddingOnly(bottom: margin_45);
  }
}
