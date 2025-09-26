import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/service_provider_app/bookings/controllers/booking_detail_controller_provider.dart';

import '../../../../export.dart';

class BookingDetailProvider extends GetView<BookingsDetailControllerProvider> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: Get.width,
        height: Get.height,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(
                  ic_background,
                ))),
        child: Obx(() => Column(
              children: [
                NewAppBar(
                  onTap: () {
                    if (fromNotification == true) {
                      Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':false});
                      fromNotification = false;
                    } else {
                      Get.back(result: true);
                    }
                  },
                  appBarTitleText: "Customer Details",
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    children: [
                      Container(
                        padding: EdgeInsets.only(top: margin_10, bottom: margin_10, left: margin_5, right: margin_10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(radius_10),
                            border: Border.all(
                              color: colorGrey,
                            )),
                        child: Row(
                          children: [
                            Container(
                              margin: EdgeInsets.only(right: margin_10, left: margin_10),
                              height: height_50,
                              width: height_50,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.transparent,
                                  )),
                              child: NetworkImageWidget(
                                imageWidth: height_55,
                                imageHeight: height_55,
                                radiusAll: height_55,
                                imageurl: controller.bookingDetail.value.createdBy?.profileFile ?? "",
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                 Row(
                                   children: [
                                     TextView(
                                         text: controller.bookingDetail.value.createdBy?.fullName.toString().capitalize ?? "",
                                         textStyle: textStyleBodyMedium().copyWith(
                                           color: appColor,
                                           fontSize: font_15,
                                           fontFamily: FontFamily.publicSans,
                                         )).paddingOnly(bottom: margin_2),

                                     Spacer(),
                                     ratingsView(
                                       rating:  0.0,
                                     ),
                                     TextView(text: controller.bookingDetail.value.createdBy?.avgRating.toString() ??"0.0", textStyle: textStyleBody1().copyWith(fontSize: font_15, color: appColor)).paddingOnly(left: margin_10)
                                   ],
                                 ).paddingOnly(bottom: margin_2),
                                  Row(
                                    children: [
                                      TextView(
                                          text: 'Appointment Number: ${controller.bookingDetail.value.appointmentNo.toString() ?? ''}',
                                          textStyle: textStyleBodySmall().copyWith(
                                            color: appColor,
                                            fontSize: font_13,
                                            fontFamily: FontFamily.publicSans,
                                            fontWeight: FontWeight.normal,
                                          )).paddingOnly(bottom: margin_2),

                                      Spacer(),
                                      controller.bookingDetail.value.stateId == STATE_ACCEPTED || controller.bookingDetail.value.stateId == STATE_INPROGRESS
                                          ? GestureDetector(
                                        onTap: () {
                                          Get.toNamed(AppRoutes.msgChatScreen, arguments: {
                                            "toId": controller.bookingDetail.value.createdById,
                                            "toName": controller.bookingDetail.value.createdBy?.fullName,
                                            "toProfile": controller.bookingDetail.value.createdBy?.profileFile,
                                            "bookingId": controller.bookingDetail.value.id,
                                          });
                                        },
                                        child: AssetImageWidget(
                                          imageUrl: 'assets/icons/chatWhite.png',
                                          imageHeight: height_25,
                                          imageWidth: height_25,
                                        ),
                                      )
                                          : const SizedBox()
                                    ],
                                  )

                                ],
                              ),
                            ),

                          ],
                        ),
                      ),
                      Obx(
                        () => controller.isLoading.value
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: colorAppColors,
                                ),
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      titleTxt(title: keyAppointmentStatus.tr, txtColor: appColor),
                                      Container(
                                        padding: EdgeInsets.symmetric(vertical: margin_3, horizontal: margin_8),
                                        margin: EdgeInsets.symmetric(horizontal: margin_8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(radius_5),
                                          color: statusTextColor(stateId: controller.bookingDetail.value.stateId),
                                        ),
                                        child: TextView(
                                          text: statusTxt(stateId: controller.bookingDetail.value.stateId),
                                          textStyle: textStyleBody1().copyWith(fontSize: font_12, color: Colors.white),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: height_10,
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(margin_5),
                                    decoration: BoxDecoration(
                                        color: Colors.transparent, borderRadius: BorderRadius.circular(radius_10), border: Border.all(color: colorGrey, width: width_1)),
                                    child: Column(
                                      children: [
                                        controller.bookingDetail.value.date == null
                                            ? const SizedBox()
                                            : customRow(
                                                leadingIcon: iconCalender,
                                                title: "${keyDayAndDate.tr}",
                                                value:
                                                    "${utcToLocalyesLatestNewsDate("${controller.bookingDetail.value.date} ")} ${utcToLocalLatest('${DateTime.parse('${DateFormat('yyyy-MM-dd').format(controller.bookingDetail.value.date!)} ${controller.bookingDetail.value.startTime}')}', "hh:mm a")}",
                                              ),
                                        customRow(leadingIcon: iconVector, title: "${keyDuration.tr}", value: '${formatDuration(int.parse(controller.bookingDetail.value.duration ?? ''))}' ),
                                        customRow(leadingIcon: iconCreditCard, title: "${keyPaymentMode.tr}", value: "Online"),
                                        customRow(leadingIcon: iconMap, title: "${keyLocation.tr}", value: controller.bookingDetail.value.createdBy?.location ?? ""),
                                      ],
                                    ),
                                  ),
                                  // titleTxt(title: 'About Customer', txtColor: appColor),
                                  // Container(
                                  //   padding: EdgeInsets.all(margin_5),
                                  //   decoration: BoxDecoration(
                                  //       color: Colors.transparent, border: Border.all(color: colorGrey, width: width_1), borderRadius: BorderRadius.circular(radius_10)),
                                  //   child: Column(
                                  //     children: [
                                  //       customRow(title: "${keyPhoneNumber.tr}", value: "${controller.bookingDetail.value.createdBy?.contactNo}"),
                                  //       customRow(title: "${keyEmailAddress.tr}", value: controller.bookingDetail.value.createdBy?.email),
                                  //     ],
                                  //   ),
                                  // ),

                                  //map
                                  SizedBox(
                                    height: margin_15,
                                  ),
                                  Container(
                                      height: height_130,
                                      child: Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          Obx(
                                            () => GoogleMap(
                                              onMapCreated: controller.onMapCreated,
                                              initialCameraPosition: CameraPosition(
                                                target: controller.lastMapPosition,
                                                zoom: 13.0,
                                              ),
                                              markers: controller.markers.toSet(),
                                              onTap: (LatLng tappedPoint) {
                                                // controller.markers.clear();
                                                // controller.markers.add(Marker(
                                                //   markerId: MarkerId(tappedPoint.toString()),
                                                //   position: tappedPoint,
                                                //   infoWindow: InfoWindow(
                                                //     title: 'Marker Location',
                                                //     snippet:
                                                //     '(${tappedPoint.latitude}, ${tappedPoint.longitude})',
                                                //   ),
                                                // ));
                                              },
                                            ),
                                          ),
                                          Positioned(
                                            child: GestureDetector(
                                              onTap: controller.onAddMarkerButtonPressed,
                                              child: const Icon(Icons.add_location),
                                            ),
                                          )
                                        ],
                                      )),

                                  ///for future use
                                  titleTxt(title: 'Request for'.tr, txtColor: appColor),
                                  TextView(
                                    text: controller.bookingDetail.value.serviceName ?? '',
                                    textAlign: TextAlign.start,
                                    textStyle: textStyleBodyMedium().copyWith(color: colorGreen, fontSize: font_14),
                                  ),
                                  titleTxt(title: keyPrice.tr, txtColor: appColor),
                                  Container(
                                    padding: EdgeInsets.symmetric(vertical: margin_5),
                                    decoration: BoxDecoration(
                                        color: Colors.transparent, border: Border.all(color: colorGrey, width: width_1), borderRadius: BorderRadius.circular(radius_10)),
                                    child: Column(
                                      children: [
                                        customRow(title: "${keyServiceFee.tr}", value: "${statusCurrencySymbol(currency: controller.bookingDetail.value.currency) ?? ""}${controller.bookingDetail.value.price ?? 0}", space: true),
                                        Divider(height: height_1, color: Colors.grey.shade400),
                                        customRow(title: "${keyBookingFee.tr}", value: "${statusCurrencySymbol(currency: controller.bookingDetail.value.currency) ?? ""}${controller.bookingDetail.value.commission ?? 0}", space: true),
                                        Divider(height: height_1, color: Colors.grey.shade400),
                                        customRow(
                                            title: "${keyTotalPrice.tr}",
                                            value:
                                                "${statusCurrencySymbol(currency: controller.bookingDetail.value.currency) ?? ""}${double.parse(controller.bookingDetail.value.totalPrice ?? "0") + double.parse(controller.bookingDetail.value.commission ?? "0")}",
                                            space: true),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: margin_30,),
                                  if (controller.bookingDetail.value.stateId == STATE_COMPLETED)...[

                                    MaterialButtonWidget(
                                      padding2: EdgeInsets.all(margin_13),
                                      elevation: 0.0,
                                      onPressed: () {
                                        Get.toNamed(AppRoutes.giveRatingProviderScreen,
                                            arguments: {
                                              "id":controller.bookingDetail.value.id,
                                              "image":controller.bookingDetail.value.createdBy?.profileFile,
                                              "fullName" :controller.bookingDetail.value.createdBy?.fullName.toString().capitalize,
                                              "customerID":controller.bookingDetail.value.createdBy?.id.toString(),
                                              "email":controller.bookingDetail.value.createdBy?.email.toString(),
                                              "providerFullName":controller.bookingDetail.value.providerName
                                            }
                                        );
                                      },
                                      buttonRadius: radius_5,
                                      textColor: Colors.white,
                                      buttonColor: colorAppColors3,
                                      borderColor: colorAppColors3,
                                      buttonText: 'Rating & Review'.tr,
                                    ).paddingSymmetric(horizontal: 20,vertical: 10),
                                  ],

                                  //  if (controller.bookingDetail.value.uploadReport!.length > 0) _upLoadedReport(),
                                  //
                                  // SizedBox(height: height_10),
                                  // if (controller.bookingDetail.value.stateId ==
                                  //     STATE_COMPLETED)
                                  //   controller.bookingDetail.value.isReportSubmit ==
                                  //           false
                                  //       ? GestureDetector(
                                  //           onTap: () {
                                  //             Get.toNamed(AppRoutes.submitReport,
                                  //                 arguments: {
                                  //                   "bookingDetail":
                                  //                       controller.bookingDetail
                                  //                 });
                                  //           },
                                  //           child: Text(
                                  //             keySubmitReport.tr,
                                  //             style: TextStyle(
                                  //               decoration:
                                  //                   TextDecoration.underline,
                                  //               decorationColor: colorAppColors,
                                  //               color: colorAppColors,
                                  //               fontSize: font_16,
                                  //             ),
                                  //           ),
                                  //         )
                                  //       : Text(
                                  //           keyReportSubmitted.tr,
                                  //           style: TextStyle(
                                  //             color: Colors.green,
                                  //             fontSize: font_16,
                                  //           ),
                                  //         ),
                                  SizedBox(height: height_15),
                                  controller.bookingDetail.value.stateId == STATE_PENDING
                                      ? Row(
                                          children: [
                                            Expanded(
                                              child: customButton(
                                                title: keyAccept.tr,
                                                txtColor: Colors.white,
                                                color: colorGreen,
                                                onTap: () {
                                                  controller.hitAcceptRejectApi(stateID: STATE_ACCEPTED);
                                                },
                                              ),
                                            ),
                                            SizedBox(width: width_20),
                                            Expanded(
                                              child: customButton(
                                                title: 'Decline',
                                                onTap: () {
                                                  controller.hitAcceptRejectApi(stateID: STATE_REJECTED);
                                                },
                                                txtColor: colorWhite,
                                                color: redColor,
                                              ),
                                            ),
                                          ],
                                        )
                                      : controller.bookingDetail.value.stateId == STATE_ACCEPTED
                                          ? startServiceBtn()
                                          : controller.bookingDetail.value.stateId == STATE_INPROGRESS
                                              ? markAsCompletedBtn()
                                              : /*controller.bookingDetail.value
                                                    .stateId ==
                                                STATE_COMPLETED &&
                                            controller.bookingDetail.value
                                                    .isRating ==
                                                false
                                        ? _giveRatingsBtn()
                                        :*/
                                              const SizedBox(),
                                  SizedBox(height: height_10),
                                ],
                              ),
                      ),
                    ],
                  ).marginSymmetric(horizontal: margin_15),
                ),
              ],
            )),
      ),
    );
  }

  Widget customButton({title, color, txtColor, onTap}) {
    return MaterialButtonWidget(
      onPressed: onTap,
      buttonText: title,
      minWidth: width_50,
      minHeight: width_40,
      padding: 0,
      buttonColor: color,
      textColor: txtColor ?? Colors.transparent,
      elevation: elvation_0,
      padding2: EdgeInsets.symmetric(horizontal: margin_15),
      buttonRadius: radius_10,
    );
  }

  startServiceBtn() => MaterialButtonWidget(
        onPressed: () {
          var startTimep = DateTime.parse('${DateFormat('yyyy-MM-dd').format(controller.bookingDetail.value.date!)} ${controller.bookingDetail.value.startTime}');
          debugPrint("${startTimep} - ${DateTime.now()}");
          if (startTimep.isBefore(DateTime.now())) {
            controller.hitAcceptRejectApi(stateID: STATE_INPROGRESS);
          } else {
            showInSnackBar(message: "You can only start service at scheduled time");
          }
        },
        buttonText: keyStartService.tr,
        textColor: Colors.white,
        buttonColor: colorAppColors,
        padding: margin_13,
        buttonRadius: radius_5,
      );

  markAsCompletedBtn() => MaterialButtonWidget(
        onPressed: () {
          controller.hitAcceptRejectApi(stateID: STATE_COMPLETED);
        },
        buttonText: keyMarkAsCompleted.tr,
        textColor: Colors.white,
        buttonColor: colorAppColors,
        padding: margin_13,
        buttonRadius: radius_10,
      );
}

Widget customRow({leadingIcon, title, value, bool space = false, verticalPadding}) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (leadingIcon != null)
                      AssetImageWidget(
                        imageUrl: leadingIcon ?? iconAccount_info,
                        imageHeight: height_13,
                        color: colorGreen,
                        imageWidth: height_13,
                      ),
                    SizedBox(
                      width: width_5,
                    ),
                    Flexible(
                      child: TextView(
                        text: "${title ?? ""}",
                        textAlign: TextAlign.start,
                        textStyle: textStyleBodySmall().copyWith(
                          color: appColor,
                          fontSize: font_13,
                          fontWeight: FontWeight.w500,
                          fontFamily: FontFamily.publicSans,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Container(
              //   padding: EdgeInsets.symmetric(horizontal: width_2),
              //   child: TextView(
              //     text: ": ",
              //     textStyle: textStyleBodySmall().copyWith(color: appColor, fontWeight: FontWeight.normal),
              //   ),
              // ),
            ],
          ),
        ),
        Expanded(
          flex: 5,
          child: TextView(
            textAlign: space ? TextAlign.end : TextAlign.start,
            text: "${value ?? ""}",
            textStyle: textStyleBodySmall().copyWith(
              color: Colors.grey.shade700,
              fontSize: font_13,
              fontWeight: FontWeight.normal,
              fontFamily: FontFamily.publicSans,
            ),
          ),
        ),

      ],
    ).paddingSymmetric(horizontal: margin_5, vertical: verticalPadding ?? margin_5);

Widget customRRow({leadingIcon, title, value, verticalPadding, unAvailable}) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (leadingIcon != null)
                AssetImageWidget(
                  imageUrl: leadingIcon ?? iconAccount_info,
                  imageHeight: height_13,
                  color: colorGreen,
                  imageWidth: height_13,
                ),
              SizedBox(
                width: width_5,
              ),
              Flexible(
                child: TextView(
                  text: "${title ?? ""}",
                  textAlign: TextAlign.start,
                  textStyle: textStyleBodySmall().copyWith(
                    color: appColor,
                    fontSize: font_13,
                    fontWeight: FontWeight.w500,
                    fontFamily: FontFamily.publicSans,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Expanded(    flex: 2,
        //   child: TextView(
        //     text: ": ",
        //     textStyle: textStyleBodySmall().copyWith(color: appColor, fontWeight: FontWeight.normal),
        //   ),
        // ),
        Expanded(
          child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                  vertical: 0 ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: unAvailable.availability!.length,
              itemBuilder: (context, index1) {
                return unAvailable.availability![index1].startTime ==
                    null
                    ? const SizedBox()
                    : textFieldTitle(

                  "${utcToLocalLatest(DateFormat("yyyy-MM-dd ").format(DateTime.now()) + unAvailable.availability![index1].startTime!, "hh:mm a") ?? ''}  - "
                      "${utcToLocalLatest(DateFormat("yyyy-MM-dd ").format(DateTime.now()) + unAvailable.availability![index1].endTime!, "hh:mm a") ?? ''}",
                  color: appColor.withOpacity(0.5),
                  textAlign: TextAlign.end,
                ).marginOnly(bottom: margin_5);
              }),
        )

      ],
    ).paddingSymmetric(horizontal: margin_5, vertical: verticalPadding ?? margin_5);
