import 'package:platform20/app/modules/authentication/controllers/provider_profile_view_controller.dart';
import 'package:platform20/app/modules/chat/view/chat_screen.dart';
import 'package:platform20/app/service_provider_app/bottomNavBar/controllers/main_screen_controller_provider.dart';

import '../../../export.dart';
import '../../service_provider_app/Home/controllers/home_controller_provider.dart';
import '../../service_provider_app/bankAccount/controller/add_bank_account_controller_provider.dart';
import '../../service_provider_app/bookings/views/bookings_screen_provider.dart';
import 'custom_web_view.dart';

customDrawer() {
  final controller = Get.find<HomeControllerProvider>();

  return Drawer(
    width: Get.width * .65,
    backgroundColor: colorGrey,
    child: Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: colorGreen,
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(radius_50),
            ),
          ),
          child: Obx(
            () => Row(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: margin_10),
                  decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                      ),
                      borderRadius:
                          BorderRadius.all(Radius.circular(width_12))),
                  child: NetworkImageWidget(
                    imageurl:
                        controller.userDetailDataModel.value.profileFile ??
                            iconProfile,
                    imageHeight: height_50,
                    imageWidth: width_60,
                    imageFitType: BoxFit.cover,
                    radiusAll: width_12,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: "${controller.userDetailDataModel.value.fullName}",
                      textStyle: TextStyle(
                          fontFamily: 'PublicSans',
                          color: appColor,
                          fontSize: font_14,
                          fontWeight: FontWeight.w600),
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                            Get.find<MainScreenControllerProvider>()
                                .bottomNavIndex
                                .value = 4;
                            Get.find<MainScreenControllerProvider>().update();
                          },
                          child: TextView(
                            text: keyViewProfile.tr,
                            textStyle: TextStyle(
                                fontFamily: 'PublicSans',
                                color: appColor,
                                fontSize: font_12),
                          ),
                        ),
                        SizedBox(width: width_3),
                        AssetImageWidget(
                          color: Colors.transparent,
                          imageUrl: iconNext,
                          imageWidth: width_13,
                          imageHeight: height_13,
                        )
                      ],
                    )
                  ],
                ),
              ],
            ).paddingOnly(left: margin_10, top: margin_60, bottom: margin_45),
          ),
        ),
        Expanded(child: _tilesView())
      ],
    ),
  );
}

Widget _tilesView() {
  return Container(
    color: colorGrey,
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          height: height_10,
        ),
        // customListTile(iconHome, keyHome.tr, () {
        //   Get.back();
        // }),
        customListTile('assets/icons/subscriber.png', 'Subscription Plan'.tr,
            () {
          Get.back();
          Get.toNamed(AppRoutes.subscription)!.then((value){
            if(Get.isRegistered<HomeControllerProvider>()==true){
              Get.find<HomeControllerProvider>().hitUserCheck();
            }else{
              Get.put(HomeControllerProvider()).hitUserCheck();
            }

          });
        }),
        customListTile('assets/icons/bankAccount.png', 'Manage Bank Account'.tr,
            () {
              if(Get.find<HomeControllerProvider>().userDetailDataModel.value.activePlan == false){
                Get.back();
                Get.dialog(
                  SubscriptionPlanDialog(),
                  barrierDismissible: false,
                );
              }else{
                manageBankAccountFunction();
              }

        }),
        customListTile('assets/icons/availibility.png', keyAvailability.tr, () {



          Get.back();
          Get.toNamed(AppRoutes.addAvailabilityProvider);
        }),
        customListTile(iconServices, keyServices.tr, () {
          Get.back();
          Get.toNamed(AppRoutes.serviceScreenProvider);
        }),
        customListTile('assets/icons/transactions.png', 'Transactions'.tr, () {
          Get.back();
          Get.toNamed(AppRoutes.revenueManagement);
        }),
        customListTile(iconRatingReview, keyRatingReview.tr, () {
          Get.back();
          Get.toNamed(AppRoutes.ratingsReviewsScreenRoute, arguments: {
            'serviceProviderId':
                Get.find<HomeControllerProvider>().userDetailDataModel.value.id
          });
        }),
        customListTile(iconSettings, keySettings.tr, () {
          Get.back();
          Get.toNamed(AppRoutes.settingScreen);
        }),

        customListTile(iconLogout, keyLogout.tr, () {
          Get.back();
          _logoutAccountDialog();
        }),
        SizedBox(height: 20,),
        launchCopyRightsUrl()

      ],
    ),
  );
}

_logoutAccountDialog() {
  return Get.dialog(AlertDialogWidget(
    title: keyLogout.tr,
    descrption: keyLogoutDesc.tr,
    voidCallback: (data) {},
    recordId: 0,
    action: keyLogout.tr,
  ));
}

customListTile(imageUrl, text, VoidCallback? onTap) {
  return ListTile(
    onTap: onTap,
    visualDensity: VisualDensity.comfortable,
    leading: AssetImageWidget(
      imageUrl: imageUrl,
      imageHeight: height_20,
      color: colorGreen,
    ),
    title: TextView(
      text: text,
      textStyle: textStyleBodyMedium().copyWith(
          fontWeight: FontWeight.w500, fontSize: font_14, color: appColor),
      textAlign: TextAlign.start,
    ),
  );
}

manageBankAccountFunction() {
  final controller = Get.put(AddBankAccountControllerProvider());
  controller.hitTransactionAccountListApi(isFromDrawer: true);
}
