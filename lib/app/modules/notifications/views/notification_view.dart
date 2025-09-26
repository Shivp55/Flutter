import 'package:platform20/app/core/utils/time_ago.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/notifications/controller/notifications_controller.dart';
import 'package:platform20/export.dart';

class NotificationScreen extends GetView<NotificationController> {
  final controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        if (roleType == 2) {
          Get.offAllNamed(AppRoutes.mainScreen);
        } else {
          Get.offAllNamed(AppRoutes.mainScreenProvider,
              arguments: {'fromLogin': false});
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
        child: _bodyView(),
      )),
    );
  }

  _bodyView() {
    return Column(
      children: [
        NewAppBar(
            onTap: () {
              if (roleType == 2) {
                Get.offAllNamed(AppRoutes.mainScreen);
              } else {
                Get.offAllNamed(AppRoutes.mainScreenProvider,
                    arguments: {'fromLogin': false});
              }
            },
            appBarTitleText: keyNotifications.tr,
            actionWidget: Obx(() => controller.notificationsList.length == 0
                ? emptySizeBox()
                : GestureDetector(
                    onTap: () {
                      clearNotificationDialog(onTap: () {
                        Get.back();
                        controller.clearAllNotifications();
                      });
                    },
                    child: TextView(
                      text: keyClearAll.tr,
                      textStyle: textStyleBodySmall().copyWith(
                        decoration: TextDecoration.underline,
                        color: colorAppColors,
                        fontFamily: FontFamily.publicSans,
                        decorationColor: colorAppColors,
                        // shadows: [Shadow(color: colorAppColor, offset: Offset(0, -3))],
                        fontWeight: FontWeight.normal,
                        fontSize: font_12,
                      ),
                    ),
                  ).paddingOnly(right: margin_10, top: 0))),
        Expanded(
            child: Obx(
          () => controller.notificationsList.length == 0
              ? noDataToShow(color: appColor)
              : Obx(
                  () => ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: margin_10),
                    controller: controller.scrollController,
                    itemCount: controller.notificationsList.length,
                    itemBuilder: (context, index) {
                      return _notificationView(index);
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(
                        height: height_10,
                      );
                    },
                  ).paddingSymmetric(horizontal: margin_15),
                ),
        )),
      ],
    );
  }

  _notificationView(int index) {
    return GestureDetector(
      onTap: () async {
        controller.notificationsDetail(
            id: controller.notificationsList[index].id);

        // switch (controllers.notificationsList[index].id) {
        //   case 'add':
        //     Get.toNamed(AppRoutes.bookingDetailScreenProvider,
        //         arguments: {"booking": data['model_id']});
        //   case 'send-message':
        //     Get.toNamed(AppRoutes.msgChatScreen, arguments: {
        //       "toId": data['from_id'],
        //       "toName": data['from_full_name'],
        //       "bookingId": data['booking_id'],
        //     });

        if (controller.notificationsList[index].title == "Profile Approved") {
          Get.back(result: true);
        } else {
          try {
            if (roleType == 2) {
              var data = await Get.toNamed(AppRoutes.serviceDetail, arguments: {
                "id": controller.notificationsList[index].modelId
              });
              if (data != null) {
                controller.hitNotificationListingApi();
              }
            } else {
              var data = await Get.toNamed(
                  AppRoutes.bookingDetailScreenProvider,
                  arguments: {
                    "booking": controller.notificationsList[index].modelId
                  });
              if (data != null) {
                controller.hitNotificationListingApi();
              }
            }
          } catch (e) {
            print("Error during navigation: $e");
          }
        }

        //Get.toNamed(AppRoutes.revenueManagement);
      },
      child: Container(
        padding: EdgeInsets.all(margin_10),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: Colors.grey.shade600, width: width_1),
          borderRadius: BorderRadius.circular(radius_10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AssetImageWidget(
              imageUrl: ic_notify,
              imageHeight: height_40,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: TextView(
                              textAlign: TextAlign.start,
                              text: controller.notificationsList[index].title ??
                                  "",
                              textStyle: textStyleBodyMedium().copyWith(
                                color: appColor,
                                fontFamily: FontFamily.publicSans,
                              ))),
                      controller.notificationsList[index].isRead == "1"
                          ? Container()
                          : Icon(
                              Icons.circle,
                              // You can also use other icons like Icons.fiber_manual_record
                              size: 10, // Adjust the size as needed
                              color:
                                  Colors.black, // Change the color if necessary
                            ),
                    ],
                  ),
                  SizedBox(
                    height: margin_5,
                  ),
                  TextView(
                      textAlign: TextAlign.start,
                      text:
                          controller.notificationsList[index].description ?? "",
                      textStyle: textStyleBodySmall().copyWith(
                        color: Colors.grey.shade600,
                        fontFamily: FontFamily.publicSans,
                        fontSize: font_12,
                        fontWeight: FontWeight.w500,
                      )).paddingOnly(bottom: margin_10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextView(
                        text: utcToLocalLatest(
                          controller.notificationsList[index].createdOn ?? '',
                          "dd-MM-yyyy",
                        ),
                        textStyle: textStyleBodySmall().copyWith(
                          fontSize: font_10,
                          color: Colors.grey.shade600,
                          fontFamily: FontFamily.publicSans,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(
                        width: width_5,
                      ),
                      TextView(
                        text: utcToLocalLatest(
                          controller.notificationsList[index].createdOn ?? '',
                          TimeAgo().hourMinuteForMatter,
                        ),
                        textStyle: textStyleBodySmall().copyWith(
                          color: Colors.grey.shade600,
                          fontFamily: FontFamily.publicSans,
                          fontWeight: FontWeight.normal,
                          fontSize: font_10,
                        ),
                      ),
                      SizedBox(
                        width: width_5,
                      ),
                    ],
                  )
                ],
              ).paddingOnly(left: margin_8),
            ),
          ],
        ),
      ).paddingOnly(top: margin_8),
    ).marginSymmetric(horizontal: margin_2);
  }
}
