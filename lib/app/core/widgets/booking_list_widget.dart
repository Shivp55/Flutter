import '../../../export.dart';
import '../../modules/bookings/controller/bookings_view_list_controller.dart';

class BookingListWidget extends StatelessWidget {
  final bool? iconWidget;
  final actionWidget;
  final itemIndex;

  const BookingListWidget({
    Key? key,
    this.iconWidget,
    this.actionWidget,
    this.itemIndex,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BookingsViewController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(color: colorGrey, width: width_1),
            borderRadius: BorderRadius.circular(radius_10),
          ),
          child: Row(
            children: [
              NetworkImageWidget(
                imageurl:
                    controller.servicesProviderList[itemIndex].providerProfile,
                imageWidth: height_80,
                radiusAll: radius_10,
                imageHeight: height_80,
                imageFitType: BoxFit.cover,
              ).paddingAll(margin_8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      textAlign: TextAlign.start,
                      text: controller
                              .servicesProviderList[itemIndex].service?.title
                              .toString()
                              .capitalizeFirst ??
                          "",
                      textStyle: textStyleBody1().copyWith(
                          color: appColor,
                          fontSize: font_14,
                          fontFamily: FontFamily.publicSans,
                          fontWeight: FontWeight.w600),
                    ),
                    TextView(
                      maxLine: 1,
                      textAlign: TextAlign.start,
                      text:
                      'Duration: ${formatDuration(int.parse(controller.servicesProviderList[itemIndex].service?.duration ?? ''))}',
                      textStyle: textStyleBody1().copyWith(
                          color: Colors.grey.shade800,
                          fontSize: font_13,
                          fontFamily: FontFamily.publicSans,
                          fontWeight: FontWeight.w400),
                    ),
                    Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                      TextView(
                          text: "Price: ",
                          textStyle: textStyleBody1().copyWith(
                            color: Colors.grey.shade800,
                            fontSize: font_15,
                            fontFamily: FontFamily.publicSans,
                          )),
                      TextView(
                          text: "${statusCurrencySymbol(currency: controller.servicesProviderList[itemIndex].service?.currency.toString())} ${controller.servicesProviderList[itemIndex].totalPrice.toString()}",
                          textStyle: textStyleBody1().copyWith(
                            color: colorGreen,
                            fontSize: font_15,
                            fontFamily: FontFamily.publicSans,
                          )),
                    ])
                  ],
                ).paddingOnly(left: margin_8, bottom: margin_8),
              ),
              actionWidget,
            ],
          ),
        ).paddingOnly(top: margin_10),
      ],
    ).paddingOnly(bottom: margin_10);
  }
}
