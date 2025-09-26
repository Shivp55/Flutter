import 'package:dotted_border/dotted_border.dart';
import 'package:intl/intl.dart';
import 'package:platform20/app/modules/bookings/controller/booking_details_controller.dart';
import 'package:platform20/app/modules/bookings/controller/select_date_time_controller.dart';
import 'package:platform20/export.dart';

import '../../../core/widgets/new_app_bar.dart';

class SelectDateTimeScreen extends GetView<SelectDateTimeController> {
  int? selectedMonth, selectedYear;
  String formattedDate = DateFormat('MMM yyyy').format(DateTime.now());
  final controller = Get.put(SelectDateTimeController());
  final bookingController = Get.find<BookingDetailsController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: SelectDateTimeController(),
        builder: (controller) {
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
            child: _bodyView(context),
          ));
        });
  }

  _bodyView(BuildContext context) {
    return Column(
      children: [
        NewAppBar(
          appBarTitleText: keyBookService.tr,
          centerTitle: true,
          onTap: () {
            Get.back(result: true);
          },
        ),
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              textWidget(text: keySelectDate.tr),
              _monthsListing(),
              textWidget(text: keySelectReminder.tr),
              SizedBox(
                height: margin_12,
              ),
              _gridView(),
              controller.slotsList.length == 0 ? SizedBox() : _continueButton()
            ],
          ).paddingSymmetric(horizontal: margin_15, vertical: margin_10),
        ),
      ],
    );
  }

  textWidget({text}) {
    return TextView(text: text, textStyle: textStyleBody1().copyWith(fontWeight: FontWeight.w500, fontSize: font_16, fontFamily: FontFamily.publicSans, color: appColor))
        .paddingOnly(top: margin_12, bottom: 0);
  }

  _upload(list) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
                onTap: () {
                  controller.selectImg();
                },
                child: SizedBox(
                  height: height_80,
                  width: height_80,
                  child: DottedBorder(
                    color: Colors.grey.shade400,
                    dashPattern: [5, 5],
                    borderType: BorderType.RRect,
                    radius: Radius.circular(radius_10),
                    strokeWidth: 1,
                    padding: EdgeInsets.all(margin_25),
                    child: AssetImageWidget(imageUrl: iconUploadDocuments),
                  ),
                )),
            SizedBox(width: margin_15),
            Expanded(
              child: Container(
                height: height_95,
                child: Obx(() => list == null
                    ? SizedBox()
                    : ListView.separated(
                        physics: AlwaysScrollableScrollPhysics(),
                        itemCount: list.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Stack(
                            children: [
                              SizedBox(
                                height: height_80,
                                child: DottedBorder(
                                  color: Colors.grey.shade400,
                                  dashPattern: [5, 5],
                                  borderType: BorderType.RRect,
                                  radius: Radius.circular(radius_10),
                                  strokeWidth: 1,
                                  child: list[index].contains("http")
                                      ? NetworkImageWidget(
                                          imageWidth: height_90,
                                          imageHeight: height_90,
                                          radiusAll: radius_10,
                                          imageurl: list[index],
                                        )
                                      : ClipRRect(
                                          borderRadius: BorderRadius.circular(radius_10),
                                          child: Image.file(
                                            File(list[index]),
                                            fit: BoxFit.fill,
                                            height: height_90,
                                            width: height_78,
                                          ),
                                        ),
                                ),
                              ).paddingOnly(top: margin_8),
                              Positioned(
                                  top: margin_2,
                                  right: margin_2,
                                  child: GestureDetector(
                                    onTap: () {
                                      list.removeAt(index);
                                    },
                                    child: AssetImageWidget(
                                      imageUrl: iconCrossed,
                                      imageWidth: width_20,
                                      imageHeight: width_20,
                                    ),
                                  )),
                            ],
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return SizedBox(width: width_10);
                        },
                      )),
              ),
            )
          ],
        ),
      ],
    );
  }

  _monthsListing() {
    int daysInMonth = DateUtils.getDaysInMonth(
      controller.selectedYear?.value ?? DateTime.now().year,
      controller.selectedMonth?.value ?? DateTime.now().month,
    );

    return SizedBox(
      height: height_95,
      child: ListView.builder(
        controller: controller.scrollController,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemCount: daysInMonth,
        itemBuilder: (context, index) {
          int day = index + 1;
          DateTime date = DateTime(selectedYear ?? DateTime.now().year, selectedMonth ?? DateTime.now().month, day);
          String weekdayName = DateFormat('EEE').format(date);
          int dayOfWeek = date.weekday;
          return Obx(
            () => GestureDetector(
              onTap: () {
                controller.selectedDay.value = day;
                controller.selectedFormattedWeekDay = dayOfWeek;
                controller.selectedTimeIndex.value = '';
                controller.selectedFormattedDate = DateFormat("yyyy-MM-dd").format(date);
                controller.serviceSlotsListing();
              },
              child: Container(
                alignment: Alignment.center,
                width: width_60,
                height: height_95,
                decoration: BoxDecoration(
                  color: controller.selectedDay.value != day ? Colors.transparent : colorGreen,
                  border: Border.all(
                    color: colorGreen,
                  ),
                  borderRadius: BorderRadius.circular(radius_10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextView(
                      textAlign: TextAlign.start,
                      text: weekdayName,
                      textStyle: textStyleBodyMedium().copyWith(
                          color: controller.selectedDay.value != day ? colorGreen : Colors.white,
                          fontSize: font_12,
                          fontWeight: FontWeight.w500,
                          fontFamily: FontFamily.publicSans),
                    ),
                    SizedBox(height: margin_5),
                    TextView(
                      textAlign: TextAlign.start,
                      text: day.toString(),
                      textStyle: textStyleTitle().copyWith(
                        color: controller.selectedDay.value != day ? colorGreen : Colors.white,
                        fontSize: font_16,
                        fontFamily: FontFamily.publicSans,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ).paddingSymmetric(horizontal: margin_5, vertical: margin_15),
            ),
          );
        },
      ),
    );
  }

  _gridView() {
    return controller.slotsList.length == 0
        ? noDataToShow(
            inputText: keyNoAvailabilityAddedByProvider.tr,
            color: Colors.black,
          ).paddingSymmetric(vertical: margin_40, horizontal: margin_15)
        : GridView.builder(
            padding: EdgeInsets.zero,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 2 / 1,
            ),
            itemCount: controller.slotsList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, int index) {
              var slot = controller.slotsList[index];
              return InkWell(
                splashColor: Colors.transparent,
                onTap: () {
                  if (slot.typeId == true) {
                    controller.selectedTimeIndex.value = index.toString();
                    print(controller.selectedTimeIndex.value);
                    controller.startTime = slot.startTime!.toString();
                    controller.endTime = slot.endTime!.toString();
                    print(controller.startTime);
                    print(controller.endTime);
                    controller.update();
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radius_5),
                      border: Border.all(color: controller.selectedTimeIndex.value == index.toString() ? colorGreen : appColor),
                      color: slot.typeId == false
                          ? colorGrey
                          : controller.selectedTimeIndex.value == index.toString()
                              ? colorGreen
                              : Colors.transparent),
                  child: TextView(
                    text: utcToLocalLatest(slot.startTime!.toString(), "hh:mm a"),
                    textStyle: textStyleBodyMedium().copyWith(
                      fontSize: font_12,
                      fontWeight: FontWeight.w400,
                      fontFamily: FontFamily.publicSans,
                      color: slot.typeId == false
                          ? appColor
                          : controller.selectedTimeIndex.value == index.toString()
                              ? Colors.white
                              : appColor,
                    ),
                  ),
                ).paddingAll(margin_5),
              );
            });
  }

  _continueButton() {
    return MaterialButtonWidget(
      padding: margin_14,
      buttonRadius: radius_10,
      buttonText: keyBookNow.tr,
      textColor: Colors.white,
      buttonColor: colorGreen,
      onPressed: () {
        if (controller.selectedTimeIndex.value == "") {
          toast(keySelectDateAndTime.tr);
        } else {
          Get.toNamed(AppRoutes.confirmBookingScreenRoute,
              arguments: {'dataModel': controller.service.value, 'reschedule': controller.reschedule, 'end': controller.endTime, 'start': controller.startTime});
        }
      },
    ).marginSymmetric(
      vertical: margin_30,
    );
  }
}
