/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/app/modules/authentication/controllers/forget_controller.dart';

import '../../../../../export.dart';
import '../../../core/widgets/country_picker.dart';


class ForgetPasswordScreen extends GetView<ForgetPasswordController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: _bodyWidget2(),
    );
  }

  _bodyWidget2() {
    return Stack(
      children: [
        AssetImageWidget(
          imageUrl: 'assets/icons/backImagee.png',
          imageWidth: Get.height,
          imageFitType: BoxFit.fill,
          imageHeight: Get.height,
        ),
       Positioned(child: SingleChildScrollView(
         child: Column(
           children: [
             authHeader(textt: '',onTapp: (){Get.back();}),
             Column(
               mainAxisSize: MainAxisSize.min,
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 TextView(
                   text: keyForgotPassword.tr,
                   textStyle: textStyleBodyMedium().copyWith(
                     fontWeight: FontWeight.w600,
                     color: Colors.white,
                     fontSize: font_24,
                     fontFamily: FontFamily.publicSans,
                   ),
                 ),
                 SizedBox(
                   height: Get.height * .01,
                 ),
                 TextView(
                   text: 'Select your account to reset your\npassword.',
                   textStyle: textStyleBodyMedium().copyWith(
                       fontFamily: FontFamily.publicSans,
                       color: Colors.white,
                       fontSize: font_13,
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
                 SizedBox(
                     height: height_25
                 ),
                 MaterialButtonWidget(
                   buttonColor: colorAppColors,
                   buttonRadius: radius_10,
                   buttonText: keySend.tr,
                   textColor: Colors.white,
                   padding: margin_13,
                   onPressed: () {
                     if (controller.formGlobalKey.currentState!.validate()) {
                       controller.hitForgetApi();
                     }
                   },
                 ).marginSymmetric(horizontal: margin_15),
               ],
             ).paddingOnly(top: Get.height * 0.2),
           ],
         ).marginSymmetric(horizontal: margin_15),
       ),)
      ],
    );
  }




  _formWidget() {
    return Form(
        key: controller.formGlobalKey,
        autovalidateMode: AutovalidateMode.disabled,
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                controller.selectLoginType.value == 1
                    ? TextFieldWidget(
                            hint: keyEmailAddress.tr,
                            maxLength: 50,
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
                        .marginOnly(top: margin_10)
                    : _phoneNo(),
              ],
            ).marginOnly(top: margin_10, left: margin_15, right: margin_15)));
  }

  _phoneNo() {
    return Obx(
      () => CountryPicker(
        onChange: (phone) {
          if (phone.number == "0") {
            controller.mobileNumberTextController.text = "";
          }
        },
        fillColor: Colors.transparent,
        borderRadius: radius_10,
        headingColor: colorWhite,
        selectedCountry: controller.selectedCountry.value,
        textController: controller.mobileNumberTextController,
        countryController: controller.countryController,
        focusNode: controller.mobileNumberFocusNode,
        isShadow: false,
        borderColor: true,
        onCountryChanged: (country) {
          controller.selectedCountry.value = country;
          controller.selectedCountry.refresh();
        },
      ).marginOnly(top: margin_10),
    );
  }

  _selectWidget() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                controller.selectLoginType.value = 1;
                controller.update();
              },
              child: Row(
                children: [
                  SizedBox(
                    height: height_10,
                    width: height_10,
                    child: Radio(
                      fillColor: controller.selectLoginType.value == 1
                          ? MaterialStateProperty.all(colorAppColors)
                          : MaterialStateProperty.all(Colors.white),
                      value: controller.selectLoginType.value,
                      groupValue: 1,
                      onChanged: (v) {
                        controller.selectLoginType.value = 1;
                      },
                    ),
                  ),
                  SizedBox(
                    width: width_10,
                  ),
                  TextView(
                      text: keyEmailId.tr,
                      textStyle: textStyleBodyMedium().copyWith(
                        fontSize: font_16,
                        fontFamily:FontFamily.publicSans,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      )),
                ],
              ),
            ),
            SizedBox(
              width: width_40,
            ),
            InkWell(
              onTap: () {
                controller.selectLoginType.value = 2;
              },
              child: Row(
                children: [
                  SizedBox(
                    height: height_10,
                    width: height_10,
                    child: Radio(
                        fillColor: controller.selectLoginType.value == 2
                            ? MaterialStateProperty.all(colorAppColors)
                            : MaterialStateProperty.all(Colors.white),
                        value: controller.selectLoginType.value,
                        groupValue: 2,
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
}
