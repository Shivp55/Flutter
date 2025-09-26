import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../../export.dart';

class OtpScreen extends GetView<OtpController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _bodyWidget(),
    );
  }

  _bodyWidget() {
    return SingleChildScrollView(
      child: Container(
        width: Get.width,
        height: Get.height,
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(
                  'assets/icons/backImagee.png',
                ))),
        child: Center(
          child: Column(
            children: [
              NewAppBar(

              ),
              // authHeader(textt: '').marginOnly(left: margin_15),
              Column(
                children: [
                  TextView(
                    text: keyVerification.tr,
                    textStyle: textStyleBodyMedium().copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: font_22,
                        fontFamily:FontFamily.publicSans,
                        color: Colors.white),
                  ),
                  TextView(
                    text: 'Enter your four digit code',
                    textStyle: textStyleBodyMedium().copyWith(
                        fontFamily: FontFamily.publicSans, color: Colors.white),
                  ),
                  SizedBox(
                    height: Get.height * .05,
                  ),
                  _form(),
                  _resendOtp(),
                  _verifyButton(),
                ],
              ).paddingOnly(
                  top: Get.height * 0.2, left: margin_30, right: margin_30)
            ],
          ),
        ),
      ),
    );
  }

  _form() {
    return Container(
      child: _otpViewWidget(),
    ).marginOnly(top: margin_20);
  }

  _otpViewWidget() => Center(
        child: Pinput(
          controller: controller.pinController,
          focusNode: controller.focusNode,
          preFilledWidget: Text(
            "",
            style: textStyleBodySmall()
                .copyWith(color: Colors.white, fontSize: font_22),
          ),
          pinContentAlignment: Alignment.center,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          focusedPinTheme: PinTheme(
            margin: EdgeInsets.all(margin_2),
            width: height_40,
            height: height_40,
            textStyle: textStyleBodySmall()
                .copyWith(fontSize: font_16, color: Colors.white),
            decoration: BoxDecoration(
              border: Border.all(color: colorLightWhite, width: width_2),
              borderRadius: BorderRadius.circular(radius_10),
            ),
          ),
          defaultPinTheme: PinTheme(
            margin: EdgeInsets.all(margin_2),
            width: height_40,
            height: height_40,
            textStyle: textStyleBodySmall()
                .copyWith(fontSize: font_16, color: Colors.white),
            decoration: BoxDecoration(
              border: Border.all(color: colorLightWhite, width: width_2),
              borderRadius: BorderRadius.circular(radius_10),
            ),
          ),
          hapticFeedbackType: HapticFeedbackType.lightImpact,
        ),
      );

  _verifyButton() {
    return MaterialButtonWidget(
      buttonRadius: radius_10,
      buttonColor: colorAppColors,
      padding: 14,
      buttonText: keyVerify.tr,
      onPressed: () {
        controller.validateOtp();
      },
    ).marginOnly(top: margin_25, bottom: margin_25);
  }

  _resendOtp() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() => Row(
                children: [
                  controller.start.value == 0
                      ? emptySizeBox()
                      : Text(
                          controller.start.value.toString() != "0"
                              ? "00:${controller.start.value > 9 ? controller.start.value.toString() : '0${controller.start.toString()}'} "
                              : '',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                            fontSize: font_14,
                          ),
                        ),
                  Text(
                    controller.start.value.toString() != "0" ? keySec.tr : '',
                    style: TextStyle(
                        fontFamily: FontFamily.publicSans,
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                        fontSize: 14),
                  ),
                ],
              )),
          Obx(() => controller.start.value == 0
              ? GestureDetector(
                  onTap: () {
                    controller.hitResendOtpApi();
                  },
                  child: Center(
                    child: TextView(
                        text: keyResend.tr,
                        textAlign: TextAlign.center,
                        textStyle: Theme.of(Get.context!)
                            .textTheme
                            .displayLarge!
                            .copyWith(
                                fontSize: font_16,
                                fontFamily: FontFamily.publicSans,
                                fontWeight: FontWeight.w500,
                                color: Colors.white)),
                  ))
              : emptySizeBox()),
        ],
      ).paddingOnly(
        top: margin_20,
      );
}
