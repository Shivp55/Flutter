import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';
import '../controller/setting_screen_controller.dart';

class SettingScreen extends GetView<SettingScreenController> {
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
      child: _bodyWidget(),
    ));
  }

  Widget _settingNotification() => Row(
        children: [
          AssetImageWidget(
            imageUrl: iconNotification,
            imageHeight: height_18,
            color: colorGreen,
          ).marginOnly(right: margin_20),
          TextView(
            text: keyNotification.tr,
            textStyle: TextStyle(fontSize: font_15, color: appColor, fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500),
            textAlign: TextAlign.start,
          ),
          Spacer(),
          Container(
            height: height_50,
            width: height_50,
            child: Obx(
              () => Transform.scale(
                scale: 0.8,
                child: Switch(
                  inactiveTrackColor: colorGrey,
                  activeTrackColor: colorGreen,
                  trackOutlineColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                    if (states.contains(MaterialState.disabled)) {
                      return greyColor;
                    }
                    return Colors.transparent; // Use the default color.
                  }),
                  thumbColor: MaterialStatePropertyAll(appColor),
                  value: controller.isNotify.value == 1 ? true : false,
                  onChanged: (val) {
                    controller.hitNotificationOnOff();
                  },
                ),
              ),
            ),
          )
        ],
      );

  Widget _faceIdSetting() => ListTile(
      contentPadding: EdgeInsets.only(left: margin_3),
      leading: AssetImageWidget(
        imageUrl: 'assets/icons/face_id.png',
        imageHeight: height_18,
        color: colorAppColors2,
      ),
      title: TextView(
        text: keyFaceId.tr,
        textStyle: TextStyle(fontSize: font_15, color: appColor, fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500),
        textAlign: TextAlign.start,
      ),
      trailing: Container(
        height: height_50,
        width: height_50,
        child: Obx(
          () => Transform.scale(
            scale: 0.8,
            child: Switch(
              inactiveTrackColor: colorGrey,
              activeTrackColor: colorGreen,
              trackOutlineColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                if (states.contains(MaterialState.disabled)) {
                  return greyColor;
                }
                return Colors.transparent; // Use the default color.
              }),
              thumbColor: MaterialStatePropertyAll(Colors.black),
              value: controller.isFaceEnable.value,
              onChanged: (val) {
                controller.isFaceEnable.value = !controller.isFaceEnable.value;
                if (controller.isFaceEnable.value == true) {
                  PreferenceManger().setFaceEnable(true);
                } else {
                  PreferenceManger().setFaceEnable(false);
                }
                controller.isFaceEnable.refresh();
                // controllers.hitNotificationOnOff();
              },
            ),
          ),
        ),
      ));

  _bodyWidget() {
    return Column(
      children: [
        NewAppBar(
          appBarTitleText: keySettings.tr,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _settingNotification(),
            Divider(color: Colors.grey.shade300, thickness: 0.5),
            _faceIdSetting(), //akash
            Divider(color: Colors.grey.shade300, thickness: 0.5),
            _settingView(
                img: iconKey,
                text: keyChangePassword.tr,
                onTap: () async {
                  Get.toNamed(AppRoutes.changePassword, arguments: {
                    "id": await PreferenceManger().getAuthToken(),
                  });
                }),
            Divider(color: Colors.grey.shade300, thickness: 0.5),
            _settingView(
                img: iconAboutUs,
                text: keyAboutUs.tr,
                onTap: () {
                  Get.toNamed(AppRoutes.staticPagesScreen, arguments: {argStaticPageType: pageTypeAboutUs});
                }),
            Divider(color: Colors.grey.shade300, thickness: 0.5),
            _settingView(
                img: iconCall,
                text: keyContactUs.tr,
                onTap: () {
                  Get.toNamed(AppRoutes.contactScreen);
                }),
            Divider(color: Colors.grey.shade300, thickness: 0.5),
            _settingView(
                img: iconPrivacy,
                text: keyPrivacyPolicy.tr,
                onTap: () {
                  Get.toNamed(AppRoutes.staticPagesScreen, arguments: {argStaticPageType: pageTypePrivacyPolicy});
                }),
            Divider(color: Colors.grey.shade300, thickness: 0.5),
            _settingView(
                img: iconBooking1,
                text: keyTermsAndConditions.tr,
                onTap: () {
                  Get.toNamed(AppRoutes.staticPagesScreen, arguments: {argStaticPageType: pageTypeTerms});
                }),
            Divider(color: Colors.grey.shade300, thickness: 0.5),
            _settingView(
                img: iconDeleteAccount,
                text: keyDeleteAccount.tr,
                onTap: () {
                  _deleteAccountDialog();
                }),
          ],
        ).paddingSymmetric(horizontal: margin_10, vertical: margin_10),
      ],
    );
  }
}

_deleteAccountDialog() {
  return Get.dialog(AlertDialogAccDeleteWidget(
    title: keyDeleteAccount.tr,
    descrption: keyAreYouSure.tr,
    voidCallback: (data) {
      print(data);
    },
    recordId: 0,
    action: keyDeleteAccount.tr,
  ));
}

_settingView({img, text, VoidCallback? onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Row(
      children: [
        AssetImageWidget(
          imageUrl: img,
          imageHeight: height_18,
          color: colorGreen,
        ).marginOnly(right: margin_20),
        TextView(
          text: text,
          textStyle: TextStyle(fontSize: font_15, color: appColor, fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500),
          textAlign: TextAlign.start,
        ),
        Spacer(),
        Icon(
          Icons.arrow_forward_ios,
          size: font_15,
          color: colorGreen,
        )
      ],
    ).marginOnly(bottom: margin_10, top: margin_10),
  );
}

_settingViews({img, text, VoidCallback? onTap}) => ListTile(
      splashColor: Colors.transparent,
      contentPadding: EdgeInsets.only(left: margin_3),
      leading: AssetImageWidget(
        imageUrl: img,
        imageHeight: height_18,
        color: colorAppColors2,
      ),
      onTap: onTap,
      title: TextView(
        text: text,
        textStyle: TextStyle(fontSize: font_15, color: Colors.white, fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500),
        textAlign: TextAlign.start,
      ),
      trailing: IconButton(
        icon: Icon(
          Icons.arrow_forward_ios,
          size: font_15,
          color: colorAppColors2,
        ),
        onPressed: null,
      ),
    );
