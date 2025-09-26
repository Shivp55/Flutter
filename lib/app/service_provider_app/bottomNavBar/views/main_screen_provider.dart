/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import '../../../../export.dart';
import '../../../core/widgets/drawer_widget.dart';
import '../../../core/widgets/new_app_bar.dart';
import '../../Home/views/home_screen_provider.dart';
import '../controllers/main_screen_controller_provider.dart';

class MainScreenProvider extends GetView<MainScreenControllerProvider> {
  final GlobalKey<ScaffoldState>? scaffoldKey = GlobalKey<ScaffoldState>();
  final controller = Get.put(MainScreenControllerProvider());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: _customNavigationBar(controller),
      drawer: customDrawer(),
      body: Column(
        children: [
          Obx(() => controller.bottomNavIndex.value == 0 ?    NewAppBar(
            isDrawerIcon: true,
            onTap: () {
              scaffoldKey?.currentState?.openDrawer();
            },
            appBarTitleWidget: Obx(
                  () => TextView(
                text: "${controller.userDetailDataModel.value.firstName.toString() ?? ""} ${controller.userDetailDataModel.value.lastName.toString() ?? ""}",
                textAlign: TextAlign.start,
                textStyle: textStyleTitle().copyWith(
                  color: appColor,
                  fontFamily: FontFamily.publicSans,
                ),
              ),
            ),
            actionWidget: Row(
              children: [
                IconButton(
                    onPressed: () {
                      controller.hitPatientRequestApi();
                      controller.hitBookingListApi();
                    },
                    icon: Icon(Icons.refresh)),
                GestureDetector(
                  onTap: () async {
                    var data = await Get.toNamed(AppRoutes.notificationScreenRoute);

                    if (data != null) {
                      controller.hitUserCheck();
                    }
                  },

                  child: Obx(
                        () => Stack(
                      clipBehavior: Clip.none,
                      children: [
                        AssetImageWidget(
                          imageUrl: iconNotification2,
                          imageWidth: width_35,
                          imageHeight: width_35,
                        ),
                        controller.signUpResModel.value.detail?.unreadNotificationCount == null || controller.signUpResModel.value.detail?.unreadNotificationCount.toString() == '0'
                            ? SizedBox()
                            : Positioned(
                          top: -12,
                          right: -5,
                          child: Container(
                            padding: EdgeInsets.all(margin_5),
                            decoration: const BoxDecoration(color: colorAppColors, shape: BoxShape.circle),
                            child: TextView(
                                text: controller.signUpResModel.value.detail?.unreadNotificationCount.toString() ?? '',
                                textStyle: TextStyle(fontSize: font_12, color: Colors.white)),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ).marginOnly(right: width_8),
          ): SizedBox()),
          Obx(
            () => Expanded(
              child: Container(
                child: controller.screens[controller.bottomNavIndex.value],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _customNavigationBar(MainScreenControllerProvider controller) {

    return Obx(
      () => ClipRRect(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(radius_15), topRight: Radius.circular(radius_15)),
        child: BottomNavigationBar(
            backgroundColor: Colors.black,
            elevation: elvation_0,
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: TextStyle(fontSize: font_12, fontWeight: FontWeight.w600),
            unselectedLabelStyle: TextStyle(fontSize: font_12, fontWeight: FontWeight.w600, color: colorGreen),
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            showUnselectedLabels: true,
            showSelectedLabels: true,
            onTap: (index) {
              controller.updateBottomNavIndex(index);
            },
            currentIndex: controller.bottomNavIndex.value,
            items: [
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl:  iconHome,
                    color: controller.bottomNavIndex.value == 0 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: keyHome.tr),
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl: iconBooking,
                    color: controller.bottomNavIndex.value == 1 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: "Booking"),
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl:  iconWallets,
                    color: controller.bottomNavIndex.value == 2 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: "Wallet"),
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl:iconChat,
                    color: controller.bottomNavIndex.value == 3 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: "Messaging"),
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl:  iconBottomIcon,
                    color: controller.bottomNavIndex.value == 4 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: "Profile")
            ]).paddingSymmetric(horizontal: margin_0),
      ),
    );
  }
}
