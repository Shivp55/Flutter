import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/service_provider_app/Home/models/booking_provider_res_model.dart';
import 'package:platform20/app/service_provider_app/Home/views/see_all_patient_request.dart';
import 'package:platform20/app/service_provider_app/bookings/views/bookings_screen_provider.dart';

import '../../../../export.dart';
import '../../../core/widgets/drawer_widget.dart';
import '../controllers/home_controller_provider.dart';

class HomeScreenProvider extends GetView<HomeControllerProvider> {
  HomeScreenProvider({super.key});

  final controller = Get.put(HomeControllerProvider());

  @override
  Widget build(BuildContext context) {
    return DoubleBackButtonWidget(
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          backgroundColor: Colors.green,
          onPressed: () async {
            // Set the flag to prevent multiple API calls at the same time
            if (controller.isHitUserCheck.value) return;

            // Call the user check API
            await controller.hitUserCheck();

            print('Active Plan: ${Get.find<HomeControllerProvider>().userDetailDataModel.value.activePlan}');
            print('Get.find<HomeControllerProvider>().userDetailDataModel.value.activePlan===${controller.signUpResModel.value.detail?.activePlan}');

            if (controller.signUpResModel.value.detail?.activePlan == false) {
              Get.dialog(SubscriptionPlanDialog(), barrierDismissible: false);
            } else {
              Get.toNamed(AppRoutes.addServiceScreenProvider);
            }
          },
        ),
        key: controller.scaffoldKey,
        drawer: customDrawer(),
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    ic_background,
                  ))),
          child: _body(),
        ),
      ),
    );
  }

  _body() {
    return Column(
      children: [
        // NewAppBar(
        //   isDrawerIcon: true,
        //   onTap: () {
        //     controller.scaffoldKey.currentState?.openDrawer();
        //   },
        //   appBarTitleWidget: Obx(
        //     () => TextView(
        //       text: "${controller.userDetailDataModel.value.firstName.toString() ?? ""} ${controller.userDetailDataModel.value.lastName.toString() ?? ""}",
        //       textAlign: TextAlign.start,
        //       textStyle: textStyleTitle().copyWith(
        //         color: appColor,
        //         fontFamily: FontFamily.publicSans,
        //       ),
        //     ),
        //   ),
        //   actionWidget: Row(
        //     children: [
        //       IconButton(
        //           onPressed: () {
        //             controller.hitPatientRequestApi();
        //             controller.hitBookingListApi();
        //           },
        //           icon: Icon(Icons.refresh)),
        //       GestureDetector(
        //         onTap: () async {
        //           var data = await Get.toNamed(AppRoutes.notificationScreenRoute);
        //
        //           if (data != null) {
        //             controller.hitUserCheck();
        //           }
        //         },
        //         child: Obx(
        //           () => Stack(
        //             clipBehavior: Clip.none,
        //             children: [
        //               AssetImageWidget(
        //                 imageUrl: iconNotification2,
        //                 imageWidth: width_35,
        //                 imageHeight: width_35,
        //               ),
        //               controller.signUpResModel.value.detail?.unreadNotificationCount == null || controller.signUpResModel.value.detail?.unreadNotificationCount.toString() == '0'
        //                   ? SizedBox()
        //                   : Positioned(
        //                       top: -12,
        //                       right: -5,
        //                       child: Container(
        //                         padding: EdgeInsets.all(margin_5),
        //                         decoration: BoxDecoration(color: colorAppColors, shape: BoxShape.circle),
        //                         child: TextView(
        //                             text: controller.signUpResModel.value.detail?.unreadNotificationCount.toString() ?? '',
        //                             textStyle: TextStyle(fontSize: font_12, color: Colors.white)),
        //                       ),
        //                     )
        //             ],
        //           ),
        //         ),
        //       )
        //     ],
        //   ).marginOnly(right: width_8),
        // ),
        Expanded(
          child: Obx(
            () => RefreshIndicator(
              onRefresh: () async {
                controller.onReady();
              },
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: margin_15),
                children: [
                  _search(),
                  _patientReqList(),
                  _myBookingList(),
                  SizedBox(
                    height: height_20,
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  _search() {
    return TextFieldWidget(
      radius: radius_5,
      color: Colors.transparent,
      maxLength: 50,
      styleColor: appColor,
      contentPadding:
          EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
      hint: keySearch.tr,
      hintStyle: TextStyle(color: appColor),
      prefixIcon: Icon(
        Icons.search,
        color: Colors.black,
        size: 25,
      ),
      textController: controller.searchController,
      courserColor: colorAppColor,
    ).marginOnly(top: margin_15);
  }

  Widget _myBookingList() => controller.bookingList.length == 0
      ? SizedBox()
      : Column(
          children: [
            controller.bookingList.length == 0
                ? SizedBox()
                : titleAndSeeAllWidget(
                    showSeeAll:
                        controller.bookingList.length > 3 ? true : false,
                    title: "${keyMyBookings.tr}",
                    seeAllOnTap: () {
                      controller.hitBookingListApi();
                      Get.to(() => BookingsScreenProvider());
                    }),
            ListView.separated(
              itemCount: min(controller.bookingList.length, 3),
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                var service = controller.bookingList[index];
                return GestureDetector(
                  onTap: () async {
                    var data = await Get.toNamed(
                        AppRoutes.bookingDetailScreenProvider,
                        arguments: {"booking": service.id});

                    if (data != null) {
                      controller.hitBookingListApi();
                      controller.hitPatientRequestApi();
                    }
                  },
                  child: customWidget(controller.bookingList[index]),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(
                  height: height_10,
                );
              },
            ),
          ],
        );

  customWidget(BookingListProvider? service) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: colorGrey, width: width_1),
        borderRadius: BorderRadius.circular(radius_10),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            NetworkImageWidget(
              imageurl: service?.profileFile,
              imageWidth: height_60,
              radiusAll: radius_10,
              imageHeight: height_60,
            ).paddingOnly(left: margin_10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: service?.fullName ?? "",
                    maxLine: 1,
                    textAlign: TextAlign.start,
                    textStyle: textStyleBody1().copyWith(
                        color: appColor,
                        fontSize: font_14,
                        fontWeight: FontWeight.w600),
                  ),
                  TextView(
                    maxLine: 1,
                    textAlign: TextAlign.start,
                    text: 'Duration : ${formatDuration(int.parse(service?.service?.duration))}' ,

                    textStyle: textStyleBody1().copyWith(
                        fontSize: font_13,
                        fontWeight: FontWeight.w400,
                        color: appColor),
                  ).paddingSymmetric(vertical: margin_3),
                  TextView(
                    maxLine: 1,
                    textAlign: TextAlign.start,
                    text:
                        '${statusCurrencySymbol(currency: service?.service?.currency.toString() )} ${service?.service?.price.toString()}',
                       // "${service?.service?.currency == 0 ? CURRENCY_SYMBOL_AED : service?.service?.currency == 1 ? CURRENCY_SYMBOL_USD : service?.service?.currency == 2 ? CURRENCY_SYMBOL_EUR : CURRENCY_SYMBOL_POUND}${service?.service?.price.toString()}",
                    textStyle: textStyleBody1().copyWith(
                      fontSize: font_13,
                      color: colorGreen,
                    ),
                  )
                ],
              ).paddingOnly(left: margin_10, top: margin_10, bottom: margin_10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _patientReqList() => Obx(
        () => controller.pendingList.length == 0 &&
                controller.bookingList.length == 0
            ? noDataToShow().paddingOnly(top: Get.height * .3)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  controller.pendingList.length == 0
                      ? SizedBox()
                      : titleAndSeeAllWidget(
                          showSeeAll:
                              controller.pendingList.length > 2 ? true : false,
                          title: "${keyCustomerRequest.tr}",
                          seeAllOnTap: () {
                            controller.paginateItemsList();
                            controller.hitPatientRequestApi();
                            Get.to(() => SeeAllPatientRequest());
                          }),
                  Obx(
                    () => controller.pendingList.isEmpty
                        ? emptySizeBox()
                        : SizedBox(
                            height: height_170,
                            child: ListView.separated(
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.horizontal,
                              itemCount: min(controller.pendingList.length, 2),
                              physics: ScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                var booking = controller.pendingList[index];
                                return InkWell(
                                  onTap: () async {
                                    var data = await Get.toNamed(
                                        AppRoutes.bookingDetailScreenProvider,
                                        arguments: {"booking": booking.id});
                                    if (data != null) {
                                      controller.hitBookingListApi();
                                      controller.hitPatientRequestApi();
                                    }
                                  },
                                  child: commonListTitle2(
                                    leadingImg: booking.profileFile,
                                    title: booking.fullName ?? "",
                                    subtitle:
                                    'Duration : ${formatDuration(int.parse(booking.service?.duration))}' ,
                                    shift:
                                        '${booking.service?.currency == 0 ? CURRENCY_SYMBOL_AED : booking.service?.currency == 1 ? CURRENCY_SYMBOL_USD : booking.service?.currency == 2 ? CURRENCY_SYMBOL_AED : CURRENCY_SYMBOL_POUND}${booking.totalPrice}',
                                    trailingWidget: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        customButton(
                                          title: keyAccept.tr,
                                          color: colorGreen,
                                          txtColor: appColor,
                                          onTap: () {
                                            controller.hitAcceptRejectApi(
                                                bookingId: booking.id,
                                                stateId: STATE_ACCEPTED);
                                          },
                                        ),
                                        customButton(
                                              title: 'Decline',
                                              onTap: () {
                                                controller.hitAcceptRejectApi(
                                                    bookingId: booking.id,
                                                    stateId: STATE_REJECTED);
                                              },
                                              txtColor: colorWhite,
                                              color: appColor,
                                            ) ??
                                            GestureDetector(
                                              onTap: () {
                                                // var utcTime = booking.createdOn!.add(Duration(minutes: 5));
                                                // var localTime = DateTime.now();
                                                //
                                                // var diff = DateTime.parse(utcToLocalLatest(utcTime, "yyyy-MM-dd HH:mm:ss").toString()).difference(localTime);
                                                //
                                                // if (diff.inSeconds < 1) {
                                                //   controller.hitAcceptRejectApi(bookingId: booking.id, stateId: STATE_REJECTED, autoReject: true);
                                                // } else {
                                                //   orderDialog(controller: controller, time: diff.inSeconds, booking: booking);
                                                // }
                                              },
                                              child: AssetImageWidget(
                                                imageUrl: iconEye,
                                                imageWidth: height_35,
                                                imageHeight: height_35,
                                              ),
                                            ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return SizedBox(
                                  width: width_10,
                                );
                              },
                            )),
                  ),
                ],
              ),
      );

  customButton({title, color, txtColor, onTap}) {
    return MaterialButtonWidget(
      onPressed: onTap,
      buttonText: title,
      minWidth: width_45,
      padding: 0,
      buttonColor: color,
      textColor: txtColor ?? Colors.white,
      elevation: elvation_0,
      padding2: EdgeInsets.symmetric(horizontal: margin_10),
      buttonRadius: radius_10,
    );
  }

  Widget _trailingWidget() => Column(
        children: [
          InkWell(
            onTap: () {},
            child: Icon(CupertinoIcons.checkmark_alt_circle_fill),
          ),
          SizedBox(
            height: height_5,
          ),
          InkWell(
            onTap: () {},
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(margin_2),
              decoration:
                  BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: Icon(
                CupertinoIcons.multiply,
                size: height_20,
                color: Colors.white,
              ),
            ),
          )
        ],
      );
}

Widget msgWithIndicator({showIndicator = false}) => Stack(
      children: [
        AssetImageWidget(
          imageUrl: iconChat,
          imageWidth: height_35,
          imageHeight: height_35,
        ).marginAll(margin_5),
        if (showIndicator)
          Positioned(
              top: 0,
              right: 0,
              child: Icon(
                Icons.circle,
                color: Colors.green,
                size: height_15,
              )),
      ],
    );
