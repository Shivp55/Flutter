/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import '../../../../../export.dart';
import '../../../core/utils/validator.dart';
import '../../../core/widgets/country_picker.dart';

class RegisterScreen extends GetView<RegisterController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _bodyWidget(),
    );
  }

  _bodyWidget() {
    return Stack(
      children: [
        AssetImageWidget(
          imageUrl: 'assets/icons/backImagee.png',
          imageWidth: Get.width,
          imageFitType: BoxFit.fill,
          imageHeight: Get.height,
        ),
        ListView(
          children: [
            authHeader(
                textt: 'Create Account',
                onTapp: () {
                  Get.back();
                }),
            SizedBox(
              height: height_5,
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextView(
                  text: 'Enter following details to create\nyour account.',
                  textStyle: textStyleBodyMedium().copyWith(
                      fontFamily: FontFamily.publicSans, color: Colors.white),
                ),
                SizedBox(
                  height: Get.height * .005,
                ),
                _form(),
                Container(
                  child: Flexible(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() {
                          return Transform.translate(
                            offset: Offset(-1 * margin_5, margin_4),
                            child: Checkbox(
                              checkColor: Colors.white70,
                              activeColor: colorAppColors3,
                              value: controller.tCCheck.value,
                              onChanged: (bool? value) {
                                // Only update if value is not null
                                if (value != null) {
                                  controller.tCCheck.value = value;
                                }
                              },
                            ),
                          );
                        }),
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(AppRoutes.staticPagesScreen,
                                arguments: {argStaticPageType: pageTypeTerms});
                          },
                          child: Text.rich(
                            TextSpan(children: [
                              TextSpan(
                                text:
                                    'By clicking to Register, you agree to our\n',
                                style: textStyleBodySmall().copyWith(
                                    fontSize: font_11,
                                    color: Colors.white,
                                    fontFamily: FontFamily.publicSans,
                                    fontWeight: FontWeight.normal),
                              ),
                              TextSpan(
                                text: '${keyTermsAndConditions.tr}.',
                                recognizer: new TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.toNamed(AppRoutes.staticPagesScreen,
                                        arguments: {
                                          argStaticPageType: pageTypeTerms
                                        });
                                  },
                                style: textStyleBodySmall().copyWith(
                                    fontSize: font_11,
                                    color: Colors.white,
                                    fontFamily: FontFamily.publicSans,
                                    fontWeight: FontWeight.w600),
                              )
                            ]),
                            // textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: font_16,
                              fontWeight: FontWeight.w400,
                            ),
                          ).paddingOnly(top: margin_10, bottom: margin_20),
                        ).marginOnly(right: margin_15),
                      ],
                    ), //place the check box and text on the starting of the line here check box is comming some below to the text i want their start point should be same
                  ),
                ),
                MaterialButtonWidget(
                  buttonRadius: radius_10,
                  buttonText: stringRegister.tr,
                  textColor: Colors.white,
                  buttonColor: colorAppColors,
                  padding: margin_13,
                  onPressed: () {
                    if (controller.formGlobalKey.currentState!.validate()) {
                      controller.hitSignUpApi();
                    }
                  },
                ),
                Column(
                  children: [
                    TextView(
                      text: 'Or Sign In With',
                      textStyle: textStyleBodySmall().copyWith(
                          fontSize: font_12,
                          color: Colors.white,
                          fontFamily: FontFamily.publicSans,
                          fontWeight: FontWeight.normal),
                    ).marginOnly(top: margin_10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          onTap: () {
                            Get.find<LoginController>().logInGoogle();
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
                                  Get.find<LoginController>().loginWithApple();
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
              ],
            ).marginSymmetric(horizontal: margin_15),
            _alreadyMember(),
          ],
        ),
      ],
    );
  }

  _form() {
    return Form(
      key: controller.formGlobalKey,
      child: Column(
        children: [
          _name(title: keyFirstName.tr, controller: controller.firstController),
          _name(title: keyLastName.tr, controller: controller.lastController),
          _email(),
          SizedBox(
            height: height_15,
          ),
          _phoneNumberTextField(),
          _password(),
          _confirmPassword(),
          // _termConditionWidget(),
        ],
      ),
    ).marginOnly(top: margin_10);
  }

  _password() {
    return Obx(() {
      return TextFieldWidget(
              radius: radius_10,
              contentPadding: EdgeInsets.only(
                  top: margin_13, bottom: margin_13, left: margin_18),
              inputType: TextInputType.visiblePassword,
              obscureText: controller.viewPassword.value,
              hint: keyPassword.tr,
              suffixIcon: IconButton(
                  onPressed: () {
                    controller.showOrHidePasswordVisibility();
                  },
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  icon: Icon(
                    controller.viewPassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: colorAppColors2,
                    size: font_16,
                  )),
              textController: controller.passwordController,
              validate: (value) =>
                  PasswordFormValidator.validatePassword(value),
              maxLength: 30,
              focusNode: controller.passwordFocusNode)
          .paddingOnly(bottom: margin_15);
    });
  }

  _confirmPassword() {
    return Obx(() {
      return TextFieldWidget(
          radius: radius_10,
          contentPadding: EdgeInsets.only(
              top: margin_13, bottom: margin_13, left: margin_18),
          inputType: TextInputType.visiblePassword,
          hint: keyConfirmPassword.tr,
          obscureText: controller.viewConfirmPassword.value,
          suffixIcon: IconButton(
              onPressed: () {
                controller.showOrHideConfirmPasswordVisibility();
              },
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              icon: Icon(
                controller.viewConfirmPassword.value
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: colorAppColors2,
                size: font_16,
              )),
          textController: controller.confirmPasswordController,
          validate: (value) {
            return PasswordFormValidator.validateConfirmPasswordMatch(
                value: value,
                valueMessage: "$stringRepeatPassword $strCannotBeEmpty",
                password: controller.passwordController.text);
          },
          maxLength: 30,
          focusNode: controller.confirmPasswordFocusNode);
    });
  }

  _name({title, controller}) {
    return TextFieldWidget(
      radius: radius_10,
      textCapitalization: TextCapitalization.words,
      maxLength: 16,
      inputFormatter: [
        FilteringTextInputFormatter.deny(RegExp('[ ]')),
      ],
      inputType: TextInputType.name,
      hint: title,
      onChange: (val) {},
      contentPadding:
          EdgeInsets.symmetric(vertical: margin_14, horizontal: margin_14),
      textController: controller,
      validate: (value) => Validator.fieldChecker(value, title),
    ).marginOnly(top: margin_15);
  }

  _email() {
    return TextFieldWidget(
            radius: radius_10,
            maxLength: 50,
            hint: keyEmailId.tr,
            contentPadding: EdgeInsets.symmetric(
                vertical: margin_14, horizontal: margin_15),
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
        .marginOnly(top: margin_15);
  }

  _signUpButton() {
    return MaterialButtonWidget(
      buttonColor: colorAppColors,
      padding: margin_13,
      textColor: Colors.black,
      buttonRadius: radius_10,
      buttonText: keySignUp.tr,
      onPressed: () {
        controller.validateSignUpData();
      },
    ).paddingOnly(top: margin_40, bottom: margin_10);
  }

  _phoneNumberTextField() => Obx(
        () => CountryPicker(
          fillColor: Colors.transparent,
          borderRadius: radius_10,
          headingColor: colorWhite,
          selectedCountry: controller.selectedCountry.value,
          textController: controller.mobileNumberTextController,
          countryController: controller.countryController,
          focusNode: controller.mobileNumberFocusNode,
          isShadow: false,
          borderColor: true,
          onCountryChanged: (country) async {
            controller.selectedCountry.value = country;
            controller.selectedCountry.refresh();
          },
        ).paddingOnly(bottom: margin_15),
      );

  _alreadyMember() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextView(
          text: keyAlreadyHaveAccount.tr,
          textStyle: textStyleBodySmall().copyWith(
              fontSize: font_12,
              color: Colors.white,
              fontFamily: FontFamily.publicSans,
              fontWeight: FontWeight.normal),
        ),
        GestureDetector(
          onTap: () {
            Get.offAllNamed(AppRoutes.logIn);
          },
          child: TextView(
            text: ' ${keyLogin.tr}',
            textStyle: TextStyle(
                fontFamily: FontFamily.publicSans,
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: font_12),
          ),
        ),
      ],
    ).paddingOnly(bottom: margin_60, top: margin_10);
  }
}
