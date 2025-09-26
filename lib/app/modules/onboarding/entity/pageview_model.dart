/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:carousel_slider/carousel_controller.dart';
import 'package:platform20/export.dart';

class OnBoardingScreen extends StatelessWidget {
  OnBoardingScreen({Key? key, required this.label, required this.carouselSliderController, required this.image, required this.description, required this.currentIndex, required this.footer}) : super(key: key);
  final String label;
  final String image;
  final String description;
  final String footer;
  int currentIndex;
  final CarouselSliderController carouselSliderController;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              buildImage(image),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade400,
                            blurRadius: 5,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(radius_15),
                      ),
                      padding: EdgeInsets.all(margin_20),
                      margin: EdgeInsets.all(margin_20),
                      child: Column(
                        children: [
                          TextView(
                            text: label,
                            maxLine: 4,
                            textStyle: textStyleTitle().copyWith(
                              color: onBoardingTitleClr,
                              fontSize: font_20,
                              fontFamily: FontFamily.monteHeading,
                              fontWeight: FontWeight.w600,
                            ),
                          ).marginOnly(bottom: margin_10),
                          TextView(
                                  text: description,
                                  maxLine: 4,
                                  textStyle: textStyleBody1().copyWith(
                                    color: onBoardingSubTitleClr,
                                    fontSize: font_14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  textAlign: TextAlign.center)
                              .paddingOnly(top: margin_5),
                          AssetImageWidget(
                            imageUrl: footer,
                            imageHeight: height_10,
                            imageWidth: width_50,
                          ).paddingOnly(top: margin_15, bottom: margin_20),
                          MaterialButtonWidget(
                            buttonRadius: radius_5,
                            buttonText: currentIndex == 2 ? keyGetStarted.tr : keyNext.tr,
                            textColor: Colors.white,
                            onPressed: () {
                              if (currentIndex == 2) {
                                Get.find<PreferenceManger>().firstLaunch(true);
                                Get.offAllNamed(AppRoutes.selectLanguage);
                              } else {
                                currentIndex++;
                                carouselSliderController.animateToPage(
                                  currentIndex,
                                  curve: Curves.easeIn,
                                  duration: Duration(milliseconds: 200),
                                );
                              }
                            },
                          ).marginSymmetric(horizontal: margin_10),
                        ],
                      ),
                    ),
                    Spacer(),
                    currentIndex == 2
                        ? SizedBox()
                        : GestureDetector(
                            onTap: () {
                              Get.find<PreferenceManger>().firstLaunch(true);
                              Get.offAllNamed(AppRoutes.selectLanguage);
                            },
                            child: TextView(
                              text: keySkip.tr,
                              textStyle: textStyleTitle().copyWith(
                                color: Colors.grey.shade600,
                              ),
                            ).paddingOnly(bottom: margin_15)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget buildImage(
  String assetName,
) {
  return Container(
    height: Get.height * 0.4,
    width: Get.width * 0.8,
    child: Image.asset(
      assetName,
    ),
  ).paddingOnly(top: Get.height * .1);
}
