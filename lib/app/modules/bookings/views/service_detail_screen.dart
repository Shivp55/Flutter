import 'package:intl/intl.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/bookings/controller/bookings_view_list_controller.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';

import '../../../../export.dart';
import '../controller/service_detail_controller.dart';

class ServiceDetailScreen extends GetView<ServiceDetailController> {
  final controller = Get.put(ServiceDetailController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () {
          if (fromNotification == true) {
            Get.offAllNamed(AppRoutes.mainScreen);
            fromNotification = false;
          } else {
            Get.back(result: true);
          }
          return Future.value(false);
        },
        child: Scaffold(
          body: Container(
            width: Get.width,
            height: Get.height,
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(
                      ic_background,
                    ))),
            child: Column(
              children: [
                NewAppBar(
                  centerTitle: controller.center,
                  onTap: () {
                    if (fromNotification == true) {
                      Get.offAllNamed(AppRoutes.mainScreen);
                      fromNotification = false;
                    } else {
                      Get.back(result: true);
                    }
                  },
                  appBarTitleText: "${keyServiceDetail.tr}",
                ),
                Expanded(
                  child: Obx(() {
                    return controller.isLoading.value
                        ? Center(child: CircularProgressIndicator(color: colorGreen))
                        : SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: height_20,
                                ),
                                Container(
                                  padding: EdgeInsets.all(margin_10),
                                  decoration: BoxDecoration(
                                      color: Colors.transparent, borderRadius: BorderRadius.circular(radius_15), border: Border.all(color: colorGrey, width: width_1)),
                                  child: commonListTitle(
                                      leadingImg: controller.bookingServiceDetail.value.providerProfile,
                                      serviceName: controller.bookingServiceDetail.value.serviceName.toString().capitalizeFirst ?? "",
                                      userName:
                                      'Duration : ${formatDuration(int.parse(controller.bookingServiceDetail.value.duration ?? ''))}',
                                      subtitle: '${statusCurrencySymbol(currency: controller.bookingServiceDetail.value.currency) ?? ''}${controller.bookingServiceDetail.value.price}',
                                      deposit: controller.bookingServiceDetail.value.deposit,
                                      textClr: appColor,
                                      userNameTextClr: appColor,
                                      imgHeight: height_80,
                                      trailingWidget: SizedBox()),
                                ),
                                SizedBox(
                                  height: height_15,
                                ),
                                _iconTextView(
                                  text: controller.bookingServiceDetail.value.createdBy?.location ?? "",
                                  enableUnderline: true,
                                  icon: Icons.location_on_rounded,
                                ),
                                TextView(
                                    text: "${keyServiceProvider.tr}: ${controller.bookingServiceDetail.value.providerName.toString().capitalizeFirst ?? ""}",
                                    textStyle: textStyleBodyMedium().copyWith(
                                      fontSize: font_13,
                                      fontWeight: FontWeight.w500,
                                      color: appColor,
                                      fontFamily: FontFamily.publicSans,
                                    )),
                                TextView(
                                    text: "${keyAppointmentNO.tr}: ${controller.bookingServiceDetail.value.appointmentNo.toString().capitalizeFirst ?? ""}",
                                    textStyle: textStyleBodyMedium().copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: appColor,
                                      fontSize: font_13,
                                      fontFamily: FontFamily.publicSans,
                                    )),
                                controller.bookingServiceDetail.value.date == null
                                    ? SizedBox()
                                    : TextView(
                                        text:
                                            '${keyDateAndTime.tr}: ${DateFormat('dd MMM yyyy').format(controller.bookingServiceDetail.value.date!)} (${utcToLocalLatest('${DateTime.parse('${DateFormat('yyyy-MM-dd').format(controller.bookingServiceDetail.value.date!)} ${controller.bookingServiceDetail.value.startTime}')}', "hh:mm a")})',
                                        textStyle: textStyleBodyMedium().copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: font_13,
                                          fontFamily: FontFamily.publicSans,
                                          color: appColor,
                                        ),
                                      ),
                                //SizedBox(height: height_8),
                                Divider(
                                  color: Colors.grey.shade500,
                                  height: height_13,
                                ).marginSymmetric(vertical: margin_10),
                                TextView(
                                    text: keyPriceSummery.tr,
                                    textStyle: textStyleBody1().copyWith(
                                      fontSize: font_14,
                                      color: appColor,
                                      fontFamily: FontFamily.publicSans,
                                    )).paddingOnly(bottom: margin_12),
                                Container(
                                  padding: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_10),
                                  decoration: BoxDecoration(
                                      color: Colors.transparent, borderRadius: BorderRadius.circular(radius_10), border: Border.all(color: colorGrey, width: width_1)),
                                  child: Column(
                                    children: [
                                      customRow(title: "${keyServiceFee.tr}", value: "${statusCurrencySymbol(currency: controller.bookingServiceDetail.value.currency) ?? ''}${controller.bookingServiceDetail.value.price ?? .0}"),
                                      SizedBox(
                                        height: height_2,
                                      ),
                                      customRow(title: "${keyBookingFee.tr}", value: "${statusCurrencySymbol(currency: controller.bookingServiceDetail.value.currency) ?? ''}${controller.bookingServiceDetail.value.commission ?? .0}"),
                                      Divider(
                                        color: Colors.grey,
                                        height: height_8,
                                      ),
                                      customRow(title: "${keyTotalPrice.tr}", value: "${statusCurrencySymbol(currency: controller.bookingServiceDetail.value.currency) ?? ''}${controller.bookingServiceDetail.value.totalPrice ?? .0}"),
                                    ],
                                  ),
                                ),
                                SizedBox(height: height_10),
                                controller.bookingServiceDetail.value.bookingServiceType == 1
                                    ? SizedBox()
                                    : Row(
                                        children: [
                                          AssetImageWidget(
                                            imageUrl: iconsIcDone,
                                            imageHeight: height_15,
                                          ).paddingOnly(right: margin_8),
                                          TextView(
                                            text: keyPaymentCompleted.tr,
                                            textStyle: textStyleBody1().copyWith(
                                              fontSize: font_15,
                                              color: colorAppColors2,
                                            ),
                                          )
                                        ],
                                      ),
                                SizedBox(height: height_20),
                                controller.bookingServiceDetail.value.stateId == STATE_COMPLETED && controller.bookingServiceDetail.value.isRating == false
                                    ? _giveReview()
                                    : controller.bookingServiceDetail.value.stateId == STATE_ACCEPTED || controller.bookingServiceDetail.value.stateId == STATE_PENDING
                                        ? _cancelBtn()
                                        : controller.bookingServiceDetail.value.stateId == STATE_COMPLETED && controller.bookingServiceDetail.value.isRating == false
                                            ? _reScheduleBooking()
                                            : SizedBox(),
                                SizedBox(
                                  height: height_10,
                                ),
                                ((controller.bookingServiceDetail.value.stateId == STATE_COMPLETED && controller.bookingServiceDetail.value.isRating == false) ||
                                        controller.bookingServiceDetail.value.stateId == STATE_CANCELLED ||
                                        controller.bookingServiceDetail.value.stateId == STATE_REJECTED ||
                                        controller.bookingServiceDetail.value.stateId == STATE_COMPLETED)
                                    ? _reScheduleBooking()
                                    : SizedBox()
                              ],
                            ),
                          );
                  }).paddingSymmetric(horizontal: margin_15),
                ),
              ],
            ),
          ),
        ));
  }

  _giveReview() => MaterialButtonWidget(
        onPressed: () {
          Get.put(BookingsViewController());

          Get.toNamed(AppRoutes.giveRating, arguments: {
            "id": controller.bookingServiceDetail.value.id,
            "name": controller.bookingServiceDetail.value.serviceName,
            "fullName": controller.bookingServiceDetail.value.fullName,
            "providerId": controller.bookingServiceDetail.value.providerId,
            "image": controller.bookingServiceDetail.value.profileFile,
          });
        },
        buttonColor: colorGreen,
        buttonRadius: radius_10,
        textColor: Colors.white,
        buttonText: keyRatingReview.tr,
        padding: height_12,
      );

  Rx<ServiceList> serviceList = ServiceList().obs;

  _reScheduleBooking() => MaterialButtonWidget(
        onPressed: () {
          print(controller.bookingServiceDetail.value.id);

          Get.toNamed(AppRoutes.selectDateTimeScreenRoute, arguments: {
            "providerId": controller.bookingServiceDetail.value.providerId,
            'reschedule': true,
            "dataModel": ServiceList(
              title: controller.bookingServiceDetail.value.serviceName,
              createdByName: controller.bookingServiceDetail.value.fullName,
              createdById: controller.bookingServiceDetail.value.providerId,
              duration: controller.bookingServiceDetail.value.duration,
              description: controller.bookingServiceDetail.value.description,
              price: controller.bookingServiceDetail.value.price,
              serviceAvgRating: controller.bookingServiceDetail.value.providerRating,
              id: int.parse(controller.bookingServiceDetail.value.serviceId ?? '0'),
            ),
          });

          // Get.toNamed(AppRoutes.giveRating, arguments: {
          //   "id": controllers.bookingServiceDetail.value.id,
          //   "name": controllers.bookingServiceDetail.value.serviceName,
          //   "fullName": controllers.bookingServiceDetail.value.fullName,
          //   "providerId": controllers.bookingServiceDetail.value.providerId,
          //   "image": controllers.bookingServiceDetail.value.profileFile,
          // });
        },
        buttonColor: colorGreen,
        buttonRadius: radius_10,
        borderColor: colorGreen,
        textColor: Colors.white,
        elevation: elvation_0,
        buttonText: keyRescheduleBooking.tr,
        padding: height_12,
      );

  _cancelBtn() => MaterialButtonWidget(
        onPressed: () {
          controller.hitCancelApi();
        },
        buttonRadius: radius_10,
        buttonColor: Colors.transparent,
        borderColor: redColor,
        textColor: redColor,
        buttonText: keyCancelBooking.tr,
        padding: height_12,
      );

  Widget customRow({title, value}) => Row(
        children: [
          TextView(
            text: "${title ?? ""}",
            textStyle: textStyleBodyMedium().copyWith(
              fontWeight: FontWeight.w500,
              fontSize: font_13,
              color: appColor,
              fontFamily: FontFamily.publicSans,
            ),
          ),
          Spacer(),
          TextView(
            text: "${value ?? ""}",
            textStyle: textStyleBodyMedium().copyWith(
              fontWeight: FontWeight.w500,
              color: appColor,
              fontSize: font_13,
              fontFamily: FontFamily.publicSans,
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: margin_5, vertical: margin_3);

  _iconTextView({IconData? icon, text, enableUnderline = false}) {
    return RichText(
        maxLines: 1,
        textAlign: TextAlign.start,
        text: TextSpan(children: [
          WidgetSpan(
              child: Icon(
            icon,
            color: colorGreen,
            size: font_18,
          ).paddingOnly(right: margin_3)),
          TextSpan(
            text: text ?? "",
            style: textStyleBodyMedium().copyWith(
              color: appColor,
              fontSize: font_13,
              fontFamily: FontFamily.publicSans,
            ),
          )
        ])).paddingOnly(bottom: margin_3);
  }

  Widget commonListTitle({
    required leadingImg,
    imgHeight,
    userName,
    serviceName,
    subtitle,
    deposit,
    textClr,
    userNameTextClr,
    Widget? trailingWidget,
  }) =>
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NetworkImageWidget(
              imageWidth: imgHeight ?? height_50,
              imageHeight: imgHeight ?? height_50,
              radiusAll: radius_10,
              imageurl: leadingImg ?? controller.bookingServiceDetail.value.profileFile ?? ""),
          SizedBox(
            width: width_15,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextView(
                        textAlign: TextAlign.start,
                        text: serviceName ?? "",
                        textStyle: textStyleTitle().copyWith(
                          fontSize: font_13,
                          fontWeight: FontWeight.w600,
                          color: textClr ?? Colors.white,
                          fontFamily: FontFamily.publicSans,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: margin_1, horizontal: margin_8),
                      margin: EdgeInsets.symmetric(horizontal: margin_8),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_5), color: statusTextColor(stateId: controller.bookingServiceDetail.value.stateId)),
                      child: TextView(
                        text: statusTxt(stateId: controller.bookingServiceDetail.value.stateId),
                        textStyle: textStyleBody1().copyWith(
                          fontSize: font_12,
                          color: Colors.white,
                          fontFamily: FontFamily.publicSans,
                        ),
                      ),
                    ),
                  ],
                ),
                TextView(
                  text: userName ?? "",
                  textStyle: textStyleTitle().copyWith(
                    fontSize: font_14,
                    fontWeight: FontWeight.w400,
                    color: userNameTextClr ?? Colors.grey,
                    fontFamily: FontFamily.publicSans,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: '${keyDeposit.tr}: ${statusCurrencySymbol(currency: controller.bookingServiceDetail.value.currency) ?? ''}$deposit',
                          textAlign: TextAlign.start,
                          textStyle: textStyleTitle().copyWith(
                            fontSize: font_13,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                            fontFamily: FontFamily.publicSans,
                          ),
                        ),
                        Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                          TextView(
                            text: "Service Price: ",
                            textAlign: TextAlign.start,
                            textStyle: textStyleTitle().copyWith(
                              fontSize: font_13,
                              color: appColor,
                              fontFamily: FontFamily.publicSans,
                            ),
                          ),
                          TextView(
                            text: subtitle ?? "",
                            textStyle: textStyleTitle().copyWith(
                              fontSize: font_13,
                              fontWeight: FontWeight.w600,
                              color: colorGreen,
                              fontFamily: FontFamily.publicSans,
                            ),
                          ),
                        ]),
                      ],
                    ),
                    controller.bookingServiceDetail.value.stateId == STATE_INPROGRESS || controller.bookingServiceDetail.value.stateId == STATE_ACCEPTED
                        ? InkWell(
                            onTap: () async {
                              Get.toNamed(AppRoutes.msgChatScreen, arguments: {
                                "toId": controller.bookingServiceDetail.value.providerId,
                                "toName": controller.bookingServiceDetail.value.providerName,
                                "toProfile": controller.bookingServiceDetail.value.providerProfile,
                                "bookingId": controller.bookingServiceDetail.value.id,
                              });
                            },
                            child: AssetImageWidget(
                              imageUrl: 'assets/icons/chat.png',
                              imageHeight: height_25,
                              imageWidth: height_25,
                            ).paddingOnly(right: margin_10),
                          )
                        : SizedBox()
                  ],
                )
              ],
            ),
          ),
        ],
      );
}
