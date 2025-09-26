/*
 * @copyright : 'Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 *  All Rights Reserved.
 *  Proprietary and confidential :  All information contained herein is, and remains
 *  the property of Toxsl Technologies Pvt. Ltd. and its partners.
 *  Unauthorized copying of this file, via any medium is strictly prohibited.
 *
 */

import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/export.dart';

class StaticPageScreen extends GetView<StaticPageController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: Get.width,
      height: Get.height,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(
                ic_background,
              ))),
      child: Obx(() => controller.isLoading.value
          ? Center(
              child: CircularProgressIndicator(
              color: colorAppColors,
            ))
          : Column(
              children: [
                // customAppBar(
                //   title: controller.pageType == pageTypePrivacyPolicy
                //       ? keyPrivacyPolicy.tr
                //       : controller.pageType == pageTypeTerms
                //           ? keyTermsAndConditions.tr
                //           : controller.pageType == pageTypeAboutUs
                //               ? keyAboutUs.tr
                //               : "",
                // ),
                NewAppBar(
                  bgColor: appColor,
                  appBarTitleText: controller.pageType == pageTypePrivacyPolicy
                      ? keyPrivacyPolicy.tr
                      : controller.pageType == pageTypeTerms
                          ? keyTermsAndConditions.tr
                          : controller.pageType == pageTypeAboutUs
                              ? keyAboutUs.tr
                              : "",
                ),
                Expanded(
                  child: controller.staticPagesResponseModel.value.detail ==
                          null
                      ? noDataToShow(color: colorWhite)
                      : ListView(
                          padding: EdgeInsets.symmetric(vertical: margin_10),
                          children: [
                            HtmlWidget(
                              controller.staticPagesResponseModel.value.detail
                                      ?.description ??
                                  '',
                              textStyle: TextStyle(
                                color: appColor,
                                fontFamily: FontFamily.publicSans,
                              ),
                            )

                          ],
                        ).marginOnly(
                          left: margin_12, right: margin_12, bottom: margin_20),
                ),
              ],
            )),
    ));
  }
}
