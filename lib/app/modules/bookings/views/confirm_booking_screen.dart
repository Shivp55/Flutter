import 'package:intl/intl.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/bookings/controller/booking_details_controller.dart';
import 'package:platform20/app/modules/bookings/controller/confirm_booking_controller.dart';

import '../../../../export.dart';
import '../controller/select_date_time_controller.dart';

class ConfirmBookingScreen extends GetView<ConfirmBookingController> {
  final bookingDetailsController = Get.find<BookingDetailsController>();
  final selectedTimeController = Get.find<SelectDateTimeController>();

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
      child: Column(
        children: [
          NewAppBar(
            centerTitle: true,
            onTap: () {
              Get.back(result: true);
            },
            appBarTitleText: "${keyConfirmBooking.tr}",
          ),
          Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: height_15,
                ),
                Container(
                  padding: EdgeInsets.all(margin_10),
                  decoration: BoxDecoration(color: Colors.transparent, border: Border.all(color: colorGrey, width: width_1), borderRadius: BorderRadius.circular(radius_8)),
                  child: commonListTitle(
                      leadingImg: controller.bookServiceController.serviceList.value.serviceImage ?? "",
                      serviceName: controller.bookServiceController.serviceList.value.title?.capitalize ?? "",
                      userName: controller.bookServiceController.serviceList.value.duration == '1'
                          ? '${formatDuration(int.parse(controller.bookServiceController.serviceList.value.duration?? ''))}'
                          : 'Duration: ${formatDuration(int.parse(controller.bookServiceController.serviceList.value.duration?? ''))}',
                      subtitle: "Service Price: " + "${statusCurrencySymbol(currency: controller.bookServiceController.serviceList.value.currency) ?? ''}${controller.bookServiceController.serviceList.value.price ?? '0.0'}",
                      deposit: controller.bookServiceController.serviceList.value.deposit ?? '0.0',
                      textClr: Colors.black,
                      imgHeight: height_70,
                      imgWidth: width_110,
                      trailingWidget: SizedBox()),
                ),
                SizedBox(
                  height: height_15,
                ),
                _iconTextView(text: controller.serviceProviderDetailResponseModel.value.list?.first.location ?? "", icon: Icons.location_on_rounded,),
                _customTitleDesc(keyServiceProvider.tr, controller.serviceProviderDetailResponseModel.value.list?.first.fullName),
                Row(
                  children: [
                    TextView(
                        text: "${keyDateAndTime.tr}: ", textStyle: textStyleBodyMedium().copyWith(fontWeight: FontWeight.w500, color: Colors.grey.shade800, fontSize: font_13)),
                    TextView(
                        text: " ${DateFormat("dd MMM yyyy").format(DateTime.parse(selectedTimeController.selectedFormattedDate.toString()))}"
                            " (${utcToLocalLatest(selectedTimeController.slotsList[int.parse(selectedTimeController.selectedTimeIndex.value)].startTime.toString(), "hh:mm a")})",
                        textStyle: textStyleBodyMedium().copyWith(fontWeight: FontWeight.w500, color: appColor)),
                  ],
                ),
                SizedBox(height: height_8),
                Divider(
                  color: Colors.grey.shade500,
                  height: height_13,
                ),
                _titleTxt(
                  title: "${keyPriceSummery.tr}",
                  txtColor: appColor,
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_10),
                  decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(radius_10), border: Border.all(color: colorGrey, width: width_1)),
                  child: Column(
                    children: [
                      customRow(title: "${keyServiceFee.tr}", value: '${statusCurrencySymbol(currency: controller.bookServiceController.serviceList.value.currency) ?? ''}${controller.bookServiceController.serviceList.value.price.toString() ?? 0.0}'),
                      SizedBox(
                        height: height_2,
                      ),
                      customRow(title: "${keyBookingFee.tr}", value: "${statusCurrencySymbol(currency: controller.bookServiceController.serviceList.value.currency) ?? ''}${0}"),
                      Divider(
                        color: Colors.grey,
                        height: height_12,
                        thickness: 1,
                      ),
                      customRow(
                        title: "${keyTotalPrice.tr}",
                        value: "${statusCurrencySymbol(currency: controller.bookServiceController.serviceList.value.currency) ?? ''}${double.parse(controller.bookServiceController.serviceList.value.price.toString())}",
                      ),
                    ],
                  ),
                ),
                SizedBox(height: height_10),
                SizedBox(height: height_25),
                _bookNowBtn(),
              ],
            ).paddingSymmetric(horizontal: margin_15),
          ),
        ],
      ),
    ));
  }

  Widget _titleTxt({required title, verticalMargin, txtColor}) => TextView(
        textAlign: TextAlign.start,
        text: "$title",
        textStyle: textStyleTitle().copyWith(
          fontFamily: FontFamily.publicSans,
          color: txtColor ?? Colors.white,
          fontSize: font_14,
        ),
      ).paddingSymmetric(vertical: verticalMargin ?? margin_10);

  _bookNowBtn() => MaterialButtonWidget(
        onPressed: () {
          Get.toNamed(AppRoutes.paymentSuccessScreenRoute, arguments: {
            'provider_id': controller.service.value.createdById,
            'service_id': controller.service.value.id,
            'start': controller.startTime,
            'end': controller.endTime,
            'reschedule': controller.reschedule,
          });
          // controllers.hitAddBookingApi();
          // // controllers.makePayment();
        },
        buttonRadius: radius_10,
        buttonColor: colorGreen,
        buttonText: keyConfirmBooking.tr,
        textColor: Colors.white,
        padding: height_12,
      );

  Widget customRow({title, value}) => Row(
        children: [
          TextView(
            text: "${title ?? ""}",
            textStyle: textStyleTitle().copyWith(
              fontFamily: FontFamily.publicSans,
              fontSize: font_13,
              color: appColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          Spacer(),
          TextView(
            text: "${value ?? ""}",
            textStyle: textStyleTitle().copyWith(
              fontFamily: FontFamily.publicSans,
              fontSize: font_13,
              color: appColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: margin_5, vertical: margin_3);

  _customTitleDesc(String key, String? value) {
    return Row(
      children: [
        TextView(
            text: "${key}: ",
            textStyle: textStyleBodyMedium().copyWith(fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500, color: Colors.grey.shade800, fontSize: font_13)),
        TextView(
            text: "${value ?? ""}", textStyle: textStyleBodyMedium().copyWith(fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500, color: appColor, fontSize: font_13)),
      ],
    );
  }

  _iconTextView({IconData? icon, text, enableUnderline = false}) {
    return RichText(
        maxLines: 2,
        textAlign: TextAlign.start,
        text: TextSpan(children: [
          WidgetSpan(
              child: Icon(
            icon,
            color: colorGreen,
            size: font_15,
          ).paddingOnly(right: margin_8)),
          TextSpan(
            text: text ?? "",
            style: textStyleBodyMedium().copyWith(fontFamily: FontFamily.publicSans, color: appColor, fontSize: font_13),
          )
        ])).paddingOnly(bottom: margin_3);
  }

  Widget commonListTitle({required leadingImg, imgWidth, imgHeight, userName, serviceName, subtitle, deposit, textClr, Widget? trailingWidget}) => Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NetworkImageWidget(
            imageurl: leadingImg,
            imageWidth: imgWidth ?? width_110,
            imageHeight: imgHeight ?? height_70,
            imageFitType: BoxFit.cover,
            radiusAll: radius_10,
          ),
          SizedBox(
            width: width_15,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextView(
                        text: serviceName ?? "",
                        textAlign: TextAlign.start,
                        maxLine: 1,
                        textStyle: textStyleTitle().copyWith(
                          fontSize: font_15,
                          fontFamily: FontFamily.publicSans,
                          fontWeight: FontWeight.w600,
                          color: textClr ?? Colors.black,
                        ),
                      ),
                    ),
                    ratingsView(rating: controller.bookServiceController.serviceList.value.serviceAvgRating ?? 0.0),
                    SizedBox(
                      width: width_2,
                    ),
                    TextView(
                      text: controller.bookServiceController.serviceList.value.serviceAvgRating.toString() ?? '0.0',
                      textStyle: textStyleTitle().copyWith(
                        fontFamily: FontFamily.publicSans,
                        fontSize: font_14,
                        fontWeight: FontWeight.w600,
                        color: appColor,
                      ),
                    ),
                  ],
                ),
                TextView(
                  textAlign: TextAlign.start,
                  text: userName ?? "",
                  textStyle: textStyleTitle().copyWith(
                    fontFamily: FontFamily.publicSans,
                    fontSize: font_13,
                    fontWeight: FontWeight.w400,
                    color: appColor,
                  ),
                ),
                TextView(
                  text: subtitle,
                  textStyle: textStyleTitle().copyWith(
                    fontFamily: FontFamily.publicSans,
                    fontSize: font_14,
                    fontWeight: FontWeight.w600,
                    color: colorGreen,
                  ),
                ),
                TextView(
                  text: '${keyDeposit.tr}: ${statusCurrencySymbol(currency: controller.bookServiceController.serviceList.value.currency ??'') ?? ''}$deposit',
                  textStyle: textStyleTitle().copyWith(
                    fontFamily: FontFamily.publicSans,
                    fontSize: font_14,
                    fontWeight: FontWeight.w600,
                    color: colorGreen,
                  ),
                ),
              ],
            ),
          ),
          trailingWidget ??
              Icon(
                Icons.navigate_next,
                color: Colors.white,
              ),
        ],
      );
}
