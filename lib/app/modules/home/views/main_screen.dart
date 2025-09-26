/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import '../../../../../export.dart';
import '../controllers/main_controller.dart';

class MainScreen extends GetView<MainScreenController> {
  final GlobalKey<ScaffoldState>? scaffoldKey = GlobalKey<ScaffoldState>();
  final controller = Get.put(MainScreenController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Future.value(true);
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: _customNavigationBar(controller),
        body: Column(
          children: [
            Obx(
              () => Expanded(
                child: Container(
                  child: controller.screens[controller.bottomNavIndex.value],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _customNavigationBar(MainScreenController controller) {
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
                    imageUrl: iconHome,
                    color: controller.bottomNavIndex.value == 0 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: keyHome.tr),
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl:iconBooking,
                    color: controller.bottomNavIndex.value == 1 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: "Booking"),
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl: iconServices,
                    color: controller.bottomNavIndex.value == 2 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: "Services"),

              BottomNavigationBarItem(
                icon: AssetImageWidget(
                  imageUrl: iconChat,
                  color: controller.bottomNavIndex.value == 3 ? colorAppColor : colorAppColors3,
                  imageHeight: height_20,
                ).paddingOnly(bottom: margin_3),
                label: "Messaging",
              ),
              BottomNavigationBarItem(
                  icon: AssetImageWidget(
                    imageUrl:iconBottomIcon,
                    color: controller.bottomNavIndex.value == 4 ? colorAppColor : colorAppColors3,
                    imageHeight: height_20,
                  ).paddingOnly(bottom: margin_3),
                  label: "Profile")
            ]).paddingSymmetric(horizontal: margin_0),
      ),
    );
  }
}
