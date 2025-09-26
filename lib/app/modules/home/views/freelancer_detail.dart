import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/home/controllers/freelancer_details_controller.dart';
import 'package:platform20/app/modules/home/controllers/see_all_controller.dart';

import '../../../../export.dart';

class FreelancerDetails extends GetView<FreelancerDetailController> {

  final controller = Get.put(FreelancerDetailController());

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
            child: Obx(() => Column(children: [
                  NewAppBar(
                    appBarTitleText: controller.freelanceDetailResponseModel
                            .value.detail?.fullName ??
                        '',
                    centerTitle: true,
                    isBackIcon: true,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          NetworkImageWidget(
                            imageurl: controller.freelanceDetailResponseModel
                                    .value.detail?.profileFile ??
                                '',
                            imageWidth: Get.width,
                            radiusAll: radius_15,
                            imageFitType: BoxFit.contain ,
                            imageHeight: height_150,
                          ).paddingOnly(bottom: margin_15),
                          TextView(
                                  text: controller.freelanceDetailResponseModel
                                          .value.detail?.fullName ??
                                      '',
                                  textStyle: TextStyle(
                                      color: appColor,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: FontFamily.publicSans,
                                      fontSize: font_18))
                              .paddingOnly(bottom: margin_2),
                          TextView(
                                  text: controller.freelanceDetailResponseModel
                                          .value.detail?.location ??
                                      '',
                                  textStyle: TextStyle(
                                      color: appColor,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: FontFamily.publicSans,
                                      fontSize: font_15))
                              .paddingOnly(bottom: margin_2),
                          TextView(
                              text: controller.freelanceDetailResponseModel
                                      .value.detail?.bio ??
                                  '',
                              textAlign: TextAlign.start,
                              textStyle: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: FontFamily.publicSans,
                                  fontSize: font_15)),
                          Divider(
                            color: Colors.grey,
                            height: height_1,
                          ).paddingSymmetric(vertical: margin_10),
                          TextView(
                              text: keyServices.tr,
                              textStyle: TextStyle(
                                  color: appColor,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: FontFamily.publicSans,
                                  fontSize: font_17)),
                          SizedBox(
                            height: Get.height * 0.065,
                            child: ListView.builder(
                              shrinkWrap: false,
                              padding: const EdgeInsets.fromLTRB(0, 6,0, 6),
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.services.length ?? 0,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  onTap: () {
                                    Get.toNamed(
                                        AppRoutes.serviceDetailsScreenRoute,
                                        arguments: {
                                          "id": controller.services[index].id,
                                          "dataModel":
                                              (controller.services)[index],
                                        });
                                  },
                                  child: Container(
                                    margin: EdgeInsets.only(right: margin_8),
                                    padding: EdgeInsets.only(
                                        right: margin_8, left: margin_8),
                                    decoration: BoxDecoration(
                                        color: Color(0xff3E3E3E),
                                        borderRadius:
                                            BorderRadius.circular(radius_5)),
                                    child: Center(
                                      child: TextView(
                                          text: controller
                                                  .services[index].title ??
                                              '',
                                          textStyle: TextStyle(
                                              color: Color(0xffFFFFFF),
                                              fontSize: font_12,
                                              fontFamily:
                                                  FontFamily.publicSans)),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                           const SizedBox(height: 20,),
                          // controller.freelanceDetailResponseModel.value.detail
                          //             ?.averageTime !=
                          //         null
                          //     ? Row(
                          //         mainAxisAlignment: MainAxisAlignment.start,
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: [
                          //           Icon(
                          //             Icons.av_timer,
                          //             color: colorGreen,
                          //             size: height_20,
                          //           ).paddingOnly(right: margin_10),
                          //
                          //           Row(
                          //             crossAxisAlignment:
                          //                 CrossAxisAlignment.start,
                          //             children: [
                          //               TextView(
                          //                   text: "Avg. response time:",
                          //                   textStyle: TextStyle(
                          //                       color: appColor,
                          //                       fontWeight: FontWeight.w500,
                          //                       fontFamily:
                          //                           FontFamily.publicSans,
                          //                       fontSize: font_15)),
                          //               SizedBox(width: 15,),
                          //               TextView(
                          //                   text:
                          //                       '${formatHoursFromSeconds(controller.freelanceDetailResponseModel.value.detail?.averageTime.toString() ?? "")} Hours',
                          //                   textStyle: TextStyle(
                          //                       color: appColor,
                          //                       fontFamily:
                          //                           FontFamily.publicSans,
                          //                       fontSize: font_14)),
                          //             ],
                          //           ),
                          //         ],
                          //       ).paddingOnly(bottom: margin_10)
                          //     : SizedBox(),

                          TextView(
                                  text: "Follow me",
                                  textStyle: TextStyle(
                                      color: appColor,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: FontFamily.publicSans,
                                      fontSize: font_17))
                              .paddingOnly(bottom: margin_2),
                          controller.freelanceDetailResponseModel.value.detail
                                      ?.websiteLink ==
                                  ''
                              ? SizedBox()
                              : _tileView(
                                  disableDivider: true,
                                  title: 'Website',
                                  description: controller
                                          .freelanceDetailResponseModel
                                          .value
                                          .detail
                                          ?.websiteLink ??
                                      ''),
                          controller.freelanceDetailResponseModel.value.detail
                                      ?.freshaLink ==
                                  ''
                              ? SizedBox()
                              : _tileView(
                                  disableDivider: true,
                                  title: 'Booking Platform Link',
                                  description: controller
                                          .freelanceDetailResponseModel
                                          .value
                                          .detail
                                          ?.freshaLink ??
                                      ''),
                          controller.freelanceDetailResponseModel.value.detail
                                      ?.googleLink ==
                                  ''
                              ? SizedBox()
                              : _tileView(
                                  disableDivider: true,
                                  title: 'GMB',
                                  description: controller
                                          .freelanceDetailResponseModel
                                          .value
                                          .detail
                                          ?.googleLink ??
                                      ''),
                          controller.freelanceDetailResponseModel.value.detail
                                      ?.instagramLink ==
                                  ''
                              ? SizedBox()
                              : _tileView(
                                  disableDivider: true,
                                  title: 'Instagram',
                                  description: controller
                                          .freelanceDetailResponseModel
                                          .value
                                          .detail
                                          ?.instagramLink ??
                                      ''),
                          controller.freelanceDetailResponseModel.value.detail
                                      ?.facebookLink ==
                                  ''
                              ? SizedBox()
                              : _tileView(
                                  disableDivider: true,
                                  title: 'Facebook',
                                  description: controller
                                          .freelanceDetailResponseModel
                                          .value
                                          .detail
                                          ?.facebookLink ??
                                      ''),
                          controller.freelanceDetailResponseModel.value.detail
                                      ?.linkedinLink ==
                                  ''
                              ? SizedBox()
                              : _tileView(
                                  disableDivider: true,
                                  title: 'Linkedin',
                                  description: controller
                                          .freelanceDetailResponseModel
                                          .value
                                          .detail
                                          ?.linkedinLink ??
                                      ''),
                          MaterialButtonWidget(
                            buttonRadius: radius_10,
                            buttonColor: colorGreen,
                            textColor: Colors.white,
                            buttonText: 'View All Services',
                            onPressed: () {
                              if (Get.isRegistered<SeeAllController>() ==
                                  true) {
                                Get.delete<SeeAllController>();
                                Get.toNamed(AppRoutes.seeAll, arguments: {
                                  'fromScreen': 'freelancers',
                                  'freelancerId': controller
                                      .freelanceDetailResponseModel
                                      .value
                                      .detail
                                      ?.id,
                                  'isDetail':true,
                                  'isBackButton': true,
                                });
                              } else {
                                Get.toNamed(AppRoutes.seeAll, arguments: {
                                  'fromScreen': 'freelancers',
                                  'freelancerId': controller
                                      .freelanceDetailResponseModel
                                      .value
                                      .detail
                                      ?.id,
                                  'isDetail':true,
                                  'isBackButton': true,
                                });
                              }
                            },
                          ).paddingOnly(top: margin_15)
                        ],
                      ).paddingAll(margin_15),
                    ),
                  )
                ]))));
  }

  _tileView({title, description, disableDivider = false}) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 3,
              child: TextView(
                textAlign: TextAlign.start,
                text: '${title.toString()}'?? '',
                textStyle: textStyleBodyMedium().copyWith(
                    fontFamily: FontFamily.publicSans,
                    fontWeight: FontWeight.w500,
                    color: appColor),
              ),
            ),
            Expanded(
              flex: 1,
              child: TextView(
                textAlign: TextAlign.start,
                text: ":",
                textStyle: textStyleBodyMedium().copyWith(color: appColor),
              ),
            ),
            Expanded(
              flex: 5,
              child: InkWell(
                splashColor: Colors.transparent,
                onTap: () {
                  if (description.toString().contains('http')) {
                    launchURL(description.toString());
                  }
                },
                child: TextView(
                  textAlign: TextAlign.start,
                  text: description.toString() ?? '',
                  textStyle: textStyleBodyMedium().copyWith(
                      color: description.toString().contains('http')
                          ? appColorBlue
                          : Colors.white),
                ),
              ),
            ),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [


            //   ],
            // ),

          ],
        ).paddingSymmetric(vertical: margin_5),
        disableDivider == true
            ? SizedBox()
            : SizedBox(
                height: height_10,
                child: Divider(
                  color: Colors.grey.shade400,
                ),
              )
      ],
    ).paddingSymmetric(vertical: margin_0).marginOnly(bottom: margin_2);
  }

  void launchURL(url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      print('Could not launch $url');
    }
  }

  String formatHoursFromSeconds(String secondsStr) {
    // Parse the input string to an integer
    int totalSeconds = int.tryParse(secondsStr) ?? 0;

    // Calculate the number of hours
    int hours = totalSeconds ~/ 3600;

    // Return the hours as a string
    return hours.toString();
  }
}
