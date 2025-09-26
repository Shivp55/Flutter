import 'package:auto_height_grid_view/auto_height_grid_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';
import '../controllers/booking_screen_controller_provider.dart';

class BookingsScreenProvider extends GetView<BookingsScreenControllerProvider> {
  final controller = Get.put(BookingsScreenControllerProvider());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    ic_background,
                  ))),
          child: Column(
            children: [
              NewAppBar(
                centerTitle: true,
                appBarTitleText: keyMyBookings.tr,
                isBackIcon: false,
                actionWidget: GestureDetector(
                  onTap: () {
                    Get.dialog(Dialog(
                      backgroundColor: colorGrey,
                      child: filterDialog(),
                    ));
                  },
                  child: AssetImageWidget(
                    imageUrl: ic_filter,
                    imageHeight: height_30,
                  ).paddingOnly(right: margin_10),
                ),
              ),
              SizedBox(
                height: height_10,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.white, width: width_1),
                  //  borderRadius: BorderRadius.circular(radius_5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    tabs(title: 'Upcoming', index: 0),
                    tabs(title: 'Past', index: 1),
                  ],
                ),
              ).marginSymmetric(horizontal: margin_15),
              Expanded(
                child: Obx(
                  () => controller.isLoading.value
                      ? Center(
                          child: CircularProgressIndicator(
                          color: colorAppColors2,
                        ))
                      : controller.bookingList.length == 0
                          ? noDataToShow()
                          : ListView.separated(
                              controller: controller.scrollController,
                              padding: EdgeInsets.only(
                                  left: margin_12,
                                  right: margin_12,
                                  bottom: margin_30,
                                  top: margin_20),
                              itemCount: controller.bookingList.length,
                              itemBuilder: (context, index) {
                                var booking = controller.bookingList[index];
                                return GestureDetector(
                                  onTap: () async {
                                    var data = await Get.toNamed(
                                        AppRoutes.bookingDetailScreenProvider,
                                        arguments: {
                                          "booking":
                                              controller.bookingList[index].id
                                        });

                                    if (data != null) {
                                      controller.paginateItemsList();
                                      controller.hitBookingListApi(
                                          type:
                                              controller.selectedTab.value == 0
                                                  ? '2'
                                                  : '3');
                                    }
                                  },
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: margin_12,
                                        top: margin_12,
                                        bottom: margin_12),
                                    decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius:
                                            BorderRadius.circular(radius_10),
                                        border: Border.all(
                                            color: colorGrey, width: width_1)),
                                    child: commonListTitle(
                                      leadingImg: booking.profileFile,
                                      title: booking.fullName ?? "",
                                      idClr: appColor,
                                      subtitle: '#${booking.appointmentId}',
                                      shift: booking.service?.title,
                                      textClr: appColor,
                                      trailingWidget: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: margin_3,
                                                horizontal: margin_8),
                                            margin: EdgeInsets.symmetric(
                                                horizontal: margin_8),
                                            child: TextView(
                                              text:
                                                  '${statusCurrencySymbol(currency: booking.currency)}${booking.totalPrice}',
                                              textStyle: textStyleBody1()
                                                  .copyWith(
                                                      fontSize: font_12,
                                                      fontFamily:
                                                          FontFamily.publicSans,
                                                      color: colorGreen),
                                            ),
                                          ),
                                          SizedBox(
                                            height: height_10,
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: margin_3,
                                                horizontal: margin_8),
                                            margin: EdgeInsets.symmetric(
                                                horizontal: margin_8),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        radius_5),
                                                color: statusTextColor(
                                                    stateId: controller
                                                        .bookingList[index]
                                                        .stateId) // statusTextColor(stateId: booking.stateId),
                                                ),
                                            child: TextView(
                                              text: statusTxt(
                                                  stateId: booking.stateId),
                                              textStyle: textStyleBody1()
                                                  .copyWith(
                                                      fontSize: font_12,
                                                      fontFamily:
                                                          FontFamily.publicSans,
                                                      color: Colors.white),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return SizedBox(
                                  height: height_10,
                                );
                              },
                            ),
                ),
              ),
            ],
          ),
        ));
  }

  filterDialog() {
    return GetBuilder<BookingsScreenControllerProvider>(builder: (controller) {
      return Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(Get.context!).viewInsets.bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextView(
                  text: 'Filter',
                  textStyle: textStyleBody1().copyWith(
                    color: colorGreen,
                    fontSize: font_18,
                    fontFamily: FontFamily.publicSans,
                    fontWeight: FontWeight.bold,
                  ),
                ).paddingOnly(left: margin_15),
                Spacer(),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: AssetImageWidget(
                    imageUrl: close,
                    imageHeight: height_20,
                  ),
                ),
              ],
            ).marginOnly(top: margin_20, right: margin_10, bottom: margin_10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                headingWidget(text: keyCustomer.tr),
                Padding(
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(Get.context!).viewInsets.bottom),
                  child: TextFieldWidget(
                    styleColor: Colors.black,
                    color: Colors.transparent,
                    textController: controller.customerSearchController,
                    contentPadding: EdgeInsets.symmetric(horizontal: margin_15),
                    hint: keySearch.tr,
                    hintStyle: textStyleBody1().copyWith(
                      fontSize: font_14,
                      fontFamily: FontFamily.publicSans,
                      color: appColor,
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon: AssetImageWidget(
                      imageUrl: iconSearch,
                      imageHeight: height_15,
                      imageWidth: height_15,
                    ).marginAll(margin_15),
                    decoration: DecoratedInputBorder(
                      child: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(radius_5),
                          borderSide: BorderSide.none),
                      shadow: BoxShadow(
                        color: colorGreen,
                        blurRadius: 1,
                        spreadRadius: 1,
                      ),
                    ),
                  ).marginSymmetric(horizontal: margin_15),
                ),
                const SizedBox(
                  height: 20,
                ),
                headingWidget(text: keyService.tr),
                SizedBox(
                  height: controller.serviceList.length == 0
                      ? 0.0
                      : Get.height * 0.15,
                  // Keeps the container height as per the original
                  child: AutoHeightGridView(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    padding: EdgeInsets.symmetric(
                        horizontal: margin_15, vertical: margin_5),
                    itemCount: controller.serviceList.length,
                    builder: (context, index) {
                      return serviceList(
                          index: index); // Your widget for each item
                    },
                    shrinkWrap: true,
                    physics: BouncingScrollPhysics(),
                  ),
                ),
                headingWidget(text: 'Date'.tr),
                SizedBox(
                  height: height_60,
                  child: CupertinoTheme(
                    data: CupertinoThemeData(
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: TextStyle(
                          color: appColor,
                          fontSize: font_14,
                        ),
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontFamily: FontFamily.publicSans,
                          fontSize: font_14,
                        ),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      initialDateTime: controller.selectedDate,
                      dateOrder: DatePickerDateOrder.dmy,
                      onDateTimeChanged: (value) {
                        print(value);
                        controller.selectedDate = value;
                        controller.update();
                      },
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: MaterialButtonWidget(
                        buttonText: 'Reset',
                        textColor: Colors.white,
                        buttonColor: Colors.red,
                        padding: margin_13,
                        onPressed: () {
                          controller.customerSearchController.clear();
                          controller.selectServiceId = null;
                          controller.selectedIndex = null;
                          controller.selectedDate = null;
                          controller.update();
                          controller.paginateItemsList();
                          controller.hitBookingListApi(
                              type: controller.selectedTab.value == 0
                                  ? '2'
                                  : '3');
                          Get.back();
                        },
                        buttonRadius: radius_10,
                      ).marginSymmetric(
                          horizontal: margin_15, vertical: margin_20),
                    ),
                    Expanded(
                      child: MaterialButtonWidget(
                        buttonColor: colorGreen,
                        buttonText: keyApply.tr,
                        textColor: Colors.white,
                        padding: margin_13,
                        onPressed: () {
                          controller.paginateItemsList();
                          controller.hitBookingListApi(
                              type: controller.selectedTab.value == 0
                                  ? '2'
                                  : '3');
                          Get.back();
                        },
                        buttonRadius: radius_10,
                      ).marginSymmetric(
                          horizontal: margin_15, vertical: margin_20),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      );
    });
  }

  serviceList({index}) {
    return InkWell(
      onTap: () {
        controller.selectedIndex = index;
        controller.selectServiceId = controller.serviceList[index].id;
        controller.update();
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 20,
            width: 20,
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
                border: Border.all(color: colorGreen, width: 2),
                borderRadius: BorderRadius.circular(30)),
            child: controller.selectedIndex != index
                ? SizedBox()
                : Container(
                    width: 15,
                    height: 15,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: colorGreen,
                    ),
                  ),
          ),
          SizedBox(
            width: width_5,
          ),
          Flexible(
            child: TextView(
              text: controller.serviceList[index].title ?? 'Hair Style',
              textAlign: TextAlign.start,
              maxLine: 2,
              textStyle: textStyleBodyMedium().copyWith(
                fontWeight: FontWeight.normal,
                color: appColor,
                fontFamily: FontFamily.publicSans,
                fontSize: font_12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  headingWidget({text}) {
    return TextView(
        text: text,
        textStyle: textStyleBody1().copyWith(
          color: appColor,
          fontFamily: FontFamily.publicSans,
        )).marginSymmetric(vertical: margin_5, horizontal: margin_15);
  }

  tabs({title, index}) {
    print("controller.selectedTab.value ${controller.selectedTab.value}");
    return Expanded(
      child: Obx(
        () => GestureDetector(
          onTap: () {
            controller.selectedTab.value = index;
            controller.page = 0;
            controller.paginateItemsList();
            controller.hitBookingListApi(type: index == 0 ? '2' : '3');
          },
          child: Container(
            height: height_35,
            decoration: BoxDecoration(
                color: controller.selectedTab.value == index
                    ? colorGreen
                    : Colors.grey.shade700,
                border: Border.all(color: Colors.transparent)),
            child: Center(
              child: TextView(
                text: title,
                textStyle: textStyleBodyMedium().copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontFamily: FontFamily.publicSans,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
