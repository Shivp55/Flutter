/*
 * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import '../../../../../export.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          PageView.builder(
              controller: controller.pageController,
              scrollDirection: Axis.horizontal,
              itemCount: onboardingPages.length,
              onPageChanged: (index) {
                controller.onSlide(index);
              },
              itemBuilder: (context, index) {
                return onboardingPages[index];
              }),
          // Obx(
          //   () => controller.currentIndex.value == 2
          //       ? emptySizeBox()
          //       : Positioned(
          //           right: margin_20,
          //           top: margin_60,
          //           child: GestureDetector(
          //             onTap: () {
          //               preferenceManger.firstLaunch(true);
          //               Get.offAllNamed(AppRoutes.chooseRole);
          //             },
          //             child: TextView(
          //               text: 'Skip',
          //               textStyle: textStyleBodyMedium().copyWith(
          //                 color: Colors.white,
          //                 fontWeight: FontWeight.normal,
          //               ),
          //             ),
          //           ),
          //         ),
          // ),
          // Positioned(
          //   left: 0,
          //   top: null,
          //   bottom: margin_20,
          //   child: _positionItem(),
          // ),
          Obx(() => controller.currentIndex.value == 1
              ? dialog()
              : Align(
                  alignment: Alignment.topCenter,
                  child: content(color: Colors.black),
                )).marginSymmetric(horizontal: margin_20).marginOnly(top: margin_80, bottom: margin_40),
        ],
      ),
    );
  }

  dialog() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black45,
          borderRadius: BorderRadius.circular(radius_20),
        ),
        padding: EdgeInsets.symmetric(horizontal: margin_15, vertical: margin_20),
        child: content(),
      ).marginSymmetric(horizontal: margin_20),
    );
  }

  Widget content({color}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextView(
          text: onboardingPages[controller.currentIndex.value].title,
          maxLine: 2,
          textStyle: textStyleTitle().copyWith(
            height: 0,
            color: color ?? Colors.white,
            fontSize: font_20,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: height_10),
        TextView(
          text: onboardingPages[controller.currentIndex.value].label,
          maxLine: 4,
          textStyle: textStyleTitle().copyWith(
            color: color ?? Colors.white,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.normal,
          ),
        ),
        SizedBox(height: height_5),
        AssetImageWidget(
          imageHeight: height_15,
          imageWidth: width_50,
          imageUrl: onboardingPages[controller.currentIndex.value].footer,
        ),
        SizedBox(height: height_5),
        MaterialButtonWidget(
          onPressed: () {
            if (controller.currentIndex.value == 2) {
              preferenceManger.firstLaunch(true);
              preferenceManger.setFaceIDCallFirstTime(true);
              Get.offAllNamed(AppRoutes.chooseRole);
            } else {
              controller.movePageAction();
            }
          },
          buttonColor: colorGreen,
          buttonRadius: radius_15,
          textColor: Colors.white,
          buttonText: keyNext.tr,
        ),
        GestureDetector(
          onTap: () {
            preferenceManger.firstLaunch(true);
            preferenceManger.setFaceIDCallFirstTime(true);
            Get.offAllNamed(AppRoutes.chooseRole);
          },
          child: TextView(
            text: 'Skip',
            textStyle: textStyleBodyMedium().copyWith(
              fontSize: font_16,
              color: color ?? Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ).marginOnly(top: margin_10),
      ],
    );
  }

  Widget _positionItem() => Obx(
        () => Container(
          width: Get.width,
          padding: EdgeInsets.symmetric(horizontal: margin_15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: onboardingPages[controller.currentIndex.value].title,
                    maxLine: 2,
                    textAlign: TextAlign.start,
                    textStyle: textStyleTitle().copyWith(
                      height: 0,
                      color: Colors.white,
                      fontSize: font_25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: height_10),
                  TextView(
                    text: onboardingPages[controller.currentIndex.value].label,
                    maxLine: 4,
                    textAlign: TextAlign.start,
                    textStyle: textStyleTitle().copyWith(
                      color: subtitleColor,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height_5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AssetImageWidget(
                    imageHeight: height_15,
                    imageWidth: width_50,
                    imageUrl: onboardingPages[controller.currentIndex.value].footer,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (controller.currentIndex.value == 2) {
                        preferenceManger.firstLaunch(true);
                        preferenceManger.setFaceIDCallFirstTime(true);
                        Get.offAllNamed(AppRoutes.chooseRole);
                      } else {
                        controller.movePageAction();
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: colorAppColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: font_20,
                      ).marginAll(margin_10),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}

final List<OnBoardingScreenWidget> onboardingPages = [
  OnBoardingScreenWidget(
    title: "Welcome to Platform You",
    label: "The ultimate platform designed just for you! Seamlessly connecting freelancers with client to book services across beauty, hair, wellness and trades with just one tap",
    image: onboarding1,
    footer: iconSlider1,
  ),
  OnBoardingScreenWidget(
    title: "Your time, Your schedule, Your way",
    label: "Platform You takes 0% commissions",
    image: onboarding2,
    footer: iconSlider2,
    padding: EdgeInsets.zero,
    alignment: Alignment.bottomCenter,
  ),
  OnBoardingScreenWidget(
    title: "Run Your Business Like a Boss",
    label: "Empower Your freelance Journey. The Boss Way To Work!",
    image: onboarding3,
    footer: iconSlider3,
    alignment: Alignment.topCenter,
  ),
];

class OnBoardingScreenWidget extends StatelessWidget {
  final String title;
  final String label;
  final String image;
  final String footer;
  final EdgeInsets? padding;
  final AlignmentGeometry? alignment;

  OnBoardingScreenWidget({Key? key, required this.label, this.padding, this.alignment, required this.image, required this.footer, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.zero,
      alignment: alignment,
      height: Get.height,
      width: Get.width,
      decoration: BoxDecoration(
        color: Colors.white,
        // image: DecorationImage(
        //   fit: BoxFit.contain,
        //   image: AssetImage(image),
        // ),
      ),
      child: AssetImageWidget(
        imageUrl: image,
        imageHeight: Get.height,
        imageWidth: Get.width,
        imageFitType: BoxFit.cover,
      ),
    );
  }
}
