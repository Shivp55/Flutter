import 'package:flutter/cupertino.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';

import '../../../export.dart';

class CommonWidget extends StatelessWidget {
  final bool? iconWidget;
  final actionWidget;
  final otherData;
  final itemIndex;
  final controller;
  final onTapp;

  const CommonWidget({
    Key? key,
    this.iconWidget,
    this.otherData,
    this.actionWidget,
    this.onTapp,
    this.itemIndex,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTapp ??
              () {
                Get.toNamed(AppRoutes.serviceDetailsScreenRoute, arguments: {
                  "id": (controller.services)[itemIndex].id,
                  "dataModel": (controller.services)[itemIndex],
                });
              },
          child: Container(
            padding: EdgeInsets.all(margin_5),
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.transparent, border: Border.all(color: colorGrey, width: width_1), borderRadius: BorderRadius.circular(radius_10)),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  NetworkImageWidget(
                    imageFitType: BoxFit.contain,
                    imageurl: (controller.services)[itemIndex].profileFile ?? "",
                    imageWidth: width_110,
                    radiusAll: radius_10,
                    imageHeight: height_80,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        iconWidget == true
                            ? Row(
                                children: [
                                  AssetImageWidget(imageUrl: iconClock, imageHeight: height_18).paddingOnly(right: margin_8),
                                  TextView(text: "22 Sep, 2024", textStyle: textStyleBody1().copyWith(fontSize: font_15, color: appColor))
                                ],
                              )
                            : (controller.services)[itemIndex].avgRating == null
                                ? Row(
                                    children: [
                                      ratingsView(
                                        rating: (controller.services)[itemIndex].avgRating ?? 0.0,
                                      ),
                                      TextView(text: '0', textStyle: textStyleBody1().copyWith(fontSize: font_15, color: appColor)).paddingOnly(left: margin_10)
                                    ],
                                  )
                                : Row(
                                    children: [
                                      ratingsView(
                                        rating: (controller.services)[itemIndex].avgRating ?? 0.0,
                                      ),
                                      TextView(
                                              text: (controller.services)[itemIndex].avgRating.toString(),
                                              textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_13, color: appColor))
                                          .paddingOnly(left: margin_10)
                                    ],
                                  ),
                        TextView(
                          text: (controller.services)[itemIndex].fullName ?? "",
                          textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_15, fontWeight: FontWeight.w500, color: appColor),
                        ).paddingOnly(bottom: margin_5, top: margin_5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width : 100,
                              child: TextView(
                                maxLine: 1,
                                textAlign: TextAlign.start,
                                text: '${(controller.services)[itemIndex].location ?? ""}',
                                textStyle:
                                textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_13, fontWeight: FontWeight.w400, color: Colors.grey.shade600),
                              ),
                            ),
                            const Spacer(),
                            TextView(
                              maxLine: 1,
                              textAlign: TextAlign.start,
                              text: '(${(controller.services)[itemIndex].servicesCount.toString() ?? ""} Services)',
                              textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_12, fontWeight: FontWeight.w400, color: Colors.grey.shade600),
                            ),
                          ],
                        ).paddingOnly(right: margin_10),
                      ],
                    ).paddingOnly(left: margin_10, top: margin_8, bottom: margin_8),
                  ),
                ],
              ),
            ),
          ).paddingOnly(top: margin_10),
        ),
      ],
    ).paddingOnly(bottom: margin_10);
  }
}

class CommonServicesWidget extends StatelessWidget {
  final bool? iconWidget;
  final actionWidget;
  final otherData;
  final itemIndex;
  final controller;
  final onTapp;

  const CommonServicesWidget({
    Key? key,
    this.iconWidget,
    this.otherData,
    this.actionWidget,
    this.onTapp,
    this.itemIndex,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTapp ??
              () {
                Get.toNamed(AppRoutes.serviceDetailsScreenRoute, arguments: {
                  "id": (controller.services)[itemIndex].id,
                  "dataModel": (controller.services)[itemIndex],
                });
              },
          child: Container(
            padding: EdgeInsets.all(margin_5),
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.transparent, border: Border.all(color: colorGrey), borderRadius: BorderRadius.circular(radius_10)),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Container(
                    height: height_70,
                    width: width_110,
                    // decoration: BoxDecoration(color: Colors.transparent, border: Border.all(color: colorGrey), borderRadius: BorderRadius.circular(radius_10)),

                    child: NetworkImageWidget(
                      imageFitType: BoxFit.contain,
                      imageurl: (controller.services)[itemIndex].images.length == 0 ? '' : (controller.services)[itemIndex].images?.first.url ?? "",
                      imageWidth: width_110,
                      radiusAll: radius_10,
                      imageHeight: height_70,
                    ).paddingOnly(left: margin_5),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        iconWidget == true
                            ? Row(
                                children: [
                                  AssetImageWidget(imageUrl: iconClock, imageHeight: height_14).paddingOnly(right: margin_8),
                                  TextView(text: "22 Sep, 2024", textStyle: textStyleBody1().copyWith(fontSize: font_15))
                                ],
                              )
                            : (controller.services)[itemIndex].serviceAvgRating == null
                                ? Row(
                                    children: [
                                      ratingsView(
                                        rating: (controller.services)[itemIndex].serviceAvgRating ?? 0,
                                      ),
                                      TextView(text: '0', textStyle: textStyleBody1().copyWith(fontSize: font_13, color: appColor)).paddingOnly(left: margin_10)
                                    ],
                                  )
                                : Row(
                                    children: [
                                      ratingsView(
                                        rating: (controller.services)[itemIndex].serviceAvgRating ?? 0,
                                      ),
                                      TextView(
                                              text: (controller.services)[itemIndex].serviceAvgRating.toString(),
                                              textStyle: textStyleBody1().copyWith(fontSize: font_13, color: appColor))
                                          .paddingOnly(left: margin_10)
                                    ],
                                  ),
                        TextView(
                          text: (controller.services)[itemIndex].title ?? "",
                          textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_15, fontWeight: FontWeight.w500, color: appColor),
                          maxLine: 1,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            TextView(
                              maxLine: 1,
                              textAlign: TextAlign.start,
                              text: 'Duration: ${formatDuration(int.tryParse((controller.services)[itemIndex].duration?.toString() ?? "") ?? 0)}',
                              // text: 'Duration: ${formatDuration(int.parse((controller.services)[itemIndex].duration ?? ''))}',
                              textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_14, fontWeight: FontWeight.w400, color: appColor),
                            ),
                            Expanded(
                              child: TextView(

                                maxLine: 1,
                                textAlign: TextAlign.end,//
                                text: '${statusCurrencySymbol(currency: controller.services[itemIndex].currency)} ${(controller.services)[itemIndex].price ?? ""}',
                                textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_14, fontWeight: FontWeight.w400, color: colorGreen),
                              ).paddingSymmetric(vertical: margin_3),
                            ),
                          ],
                        ).paddingOnly(right: margin_10),
                      ],
                    ).paddingOnly(left: margin_10, top: margin_8),
                  ),
                ],
              ),
            ),
          ).paddingOnly(top: margin_10),
        ),
      ],
    ).paddingOnly(bottom: margin_10);
  }
}

class CommonGridWidget extends StatelessWidget {
  final bool? iconWidget;
  final actionWidget;
  final otherData;
  final itemIndex;
  final controller;
  final List<ServiceList> services;

  const CommonGridWidget({
    Key? key,
    this.iconWidget,
    this.otherData,
    this.actionWidget,
    this.itemIndex,
    required this.controller,
    required this.services,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Get.toNamed(AppRoutes.freelancersList, arguments: {'title': (services)[itemIndex].title});
          },
          child: Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius_12), // Rounded corners
                  border: Border.all(
                    color: appColor, // Border color
                  )
                ),
                child: NetworkImageWidget(
                  imageFitType: BoxFit.contain,
                  imageurl: ((services)[itemIndex].images?.length ?? 0) > 0 ? (services)[itemIndex].images?.first.url : "",
                  radiusAll: radius_10,
                  imageWidth: Get.width / 2,
                  imageHeight: Get.height / 6,
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: Get.height / 10, // Height of the shade
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius_10),
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(

                  height: Get.height / 10,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius_10),
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                     width: width_170,
                    child: TextView(
                      text: "Category: " + (services)[itemIndex].categoryTitle ?? "" * 9,
                      maxLine: 1,
                      textAlign: TextAlign.start,
                      textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_13, color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ),
                  Container(
                    width: width_170,
                    child: TextView(
                      text: (services)[itemIndex].title ?? "" * 9,
                      maxLine: 1,
                      textAlign: TextAlign.start,
                      textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_13, color: Colors.white, fontWeight: FontWeight.w400),
                    ),
                  ),
                ],
              ).paddingOnly(left: margin_10, top: margin_10, bottom: margin_10),
            ],
          ).paddingOnly(top: margin_10),
        ),
      ],
    );
  }
}
