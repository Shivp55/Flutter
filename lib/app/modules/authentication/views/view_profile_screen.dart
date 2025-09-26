import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/export.dart';

class ProfileViewScreen extends GetView<ProfileViewController> {
  final bool? showBackIcon;

  ProfileViewScreen({this.showBackIcon = true, super.key});

  final controller = Get.put(ProfileViewController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewController>(builder: (controller) {
      return PopScope(
        canPop: false,
        onPopInvoked: (value) {
          if (controller.signupResponseModel.value.detail?.roleId == 2) {
            Get.offAllNamed(AppRoutes.mainScreen);
          } else{
            Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':false});
          }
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
    });
  }

  _bodyView()  {
    return Column(
      children: [
        NewAppBar(
            isBackIcon: false,
            centerTitle: true,
            appBarTitleText: keyProfile.tr,
            actionWidget: InkWell(
              onTap: () {
                if (controller.signupResponseModel.value.detail?.roleId == 2) {
                  Get.toNamed(AppRoutes.profile, arguments: {"argFromProfileSetup": true, "social": controller.signupResponseModel.value.detail?.isSocial == true ? true : false});
                } else {
                  Get.toNamed(AppRoutes.profileSetupProvider,
                      arguments: {"argFromProfileSetup": true, "social": controller.signupResponseModel.value.detail?.isSocial == true ? true : false});
                }
              },
              child:   Obx(() => controller.isDisplayEditButton.value == true ?AssetImageWidget(
                imageUrl: 'assets/icons/editProfile.png',
                imageWidth: height_28,
                imageHeight: height_28,
                radiusAll: height_28,
              ).paddingOnly(right: margin_8): SizedBox()),
            ),
            onTap: () {
              if (controller.signupResponseModel.value.detail?.roleId == 2) {
                Get.offAllNamed(AppRoutes.mainScreen);
              } else {
                Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':false});
              }
            }),
        NetworkImageWidget(
          imageWidth: height_100,
          imageHeight: height_100,
          radiusAll: height_100,
          imageurl: controller.signupResponseModel.value.detail?.profileFile ?? '',
        ).paddingOnly(right: margin_15, top: margin_15),

        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _views(),
            ],
          ).paddingOnly(top: margin_5),
        ),
        MaterialButtonWidget(
          padding2: EdgeInsets.all(margin_13),
          elevation: 0.0,
          onPressed: () {
            _logoutAccountDialog();
          },
          buttonRadius: radius_5,
          textColor: Colors.white,
          buttonColor: appColor,
          borderColor: appColor,
          buttonText: 'Logout',
        ).paddingSymmetric(horizontal: 75,vertical: 10)
      ],
    );
  }

  _views() {
    return GetBuilder<ProfileViewController>(
        init: controller,
        builder: (controller) {
          return Container(
            decoration: BoxDecoration(border: Border.all(color: colorGrey), borderRadius: BorderRadius.circular(radius_10), color: Colors.transparent),
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                SizedBox(
                  height: height_10,
                ),
                _tileView(
                  title: keyName.tr,
                  description: controller.signupResponseModel.value.detail?.fullName.toString().capitalize ?? 'Guest',
                ),
                _tileView(
                  title: keyEmailAddress.tr,
                  description: controller.signupResponseModel.value.detail?.email ?? "N/A",
                ),
                _tileView(
                  title: keyPhoneNumber.tr,
                  description: controller.signupResponseModel.value.detail?.contactNo == null || controller.signupResponseModel.value.detail?.contactNo == ''
                      ? 'N/A'
                      : "${controller.signupResponseModel.value.detail?.countryCode.toString()} " + (controller.signupResponseModel.value.detail?.contactNo.toString() ?? '') + " ",
                ),
                Obx(
                  () => controller.signupResponseModel.value.detail?.roleId == 2
                      ? controller.signupResponseModel.value.detail?.address == null || controller.signupResponseModel.value.detail?.address == ''
                          ? emptySizeBox()
                          : _tileView(
                              title: keyAddress.tr,
                              description: controller.signupResponseModel.value.detail?.address ?? "N/A",
                              disableDivider: true,
                            )
                      : controller.signupResponseModel.value.detail?.location == null
                          ? emptySizeBox()
                          : _tileView(
                              title: keyAddress.tr,
                              description: controller.signupResponseModel.value.detail?.location ?? "N/A",
                              disableDivider: false,
                            ),
                ),
                Obx(
                  () => controller.signupResponseModel.value.detail?.roleId == 2
                      ? SizedBox()
                      : Column(
                          children: [
                            controller.signupResponseModel.value.detail?.bio == null || controller.signupResponseModel.value.detail?.bio == ''
                                ? emptySizeBox()
                                : _tileView(
                                    title: keyBio.tr,
                                    description: controller.signupResponseModel.value.detail?.bio ?? "N/A",
                                  ),
                            controller.signupResponseModel.value.detail?.websiteLink == null || controller.signupResponseModel.value.detail?.websiteLink == ''
                                ? emptySizeBox()
                                : _tileView(
                                    title: keyWebLink.tr,
                                    description: controller.signupResponseModel.value.detail?.websiteLink ?? "N/A",
                                  ),
                            controller.signupResponseModel.value.detail?.freshaLink == null || controller.signupResponseModel.value.detail?.freshaLink == ''
                                ? emptySizeBox()
                                : _tileView(
                                    title: keyFreshaLink.tr,
                                    description: controller.signupResponseModel.value.detail?.freshaLink ?? "N/A",
                                  ),
                            controller.signupResponseModel.value.detail?.googleLink == null || controller.signupResponseModel.value.detail?.googleLink == ''
                                ? emptySizeBox()
                                : _tileView(
                                    title: keyGoogleLink.tr,
                                    description: controller.signupResponseModel.value.detail?.googleLink ?? "N/A",
                                  ),
                            controller.signupResponseModel.value.detail?.instagramLink == null || controller.signupResponseModel.value.detail?.instagramLink == ''
                                ? emptySizeBox()
                                : _tileView(
                                    title: keyInstagram.tr,
                                    description: controller.signupResponseModel.value.detail?.instagramLink ?? "N/A",
                                  ),
                            controller.signupResponseModel.value.detail?.facebookLink == null || controller.signupResponseModel.value.detail?.facebookLink == ''
                                ? emptySizeBox()
                                : _tileView(
                                    title: keyFacebook.tr,
                                    description: controller.signupResponseModel.value.detail?.facebookLink ?? "N/A",
                                  ),
                            controller.signupResponseModel.value.detail?.linkedinLink == null || controller.signupResponseModel.value.detail?.linkedinLink == ''
                                ? emptySizeBox()
                                : _tileView(title: keyLinkedIn.tr, description: controller.signupResponseModel.value.detail?.linkedinLink ?? "N/A", disableDivider: true),
                            SizedBox(
                              height: height_50,
                            )
                          ],
                        ),
                )
              ],
            ),
          ).paddingAll(margin_15);
        });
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

  _tileView({title, description, disableDivider = false}) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 5,
              child: TextView(
                textAlign: TextAlign.start,
                text: title.toString() ?? '',
                textStyle: textStyleBodyMedium().copyWith(color: appColor),
              ),
            ),
            Expanded(
              flex: 1,
              child: TextView(
                text: ":",
                textStyle: textStyleBodyMedium().copyWith(color: appColor),
              ),
            ),
            Expanded(
              flex: 5,
              child: InkWell(
                splashColor: Colors.transparent,
                onTap: () {
                  if (description.toString().contains('http')) {
                    launchURL(description.toString());
                  }
                },
                child: TextView(
                  textAlign: TextAlign.end,
                  text: description.toString() ?? 'N/A',
                  textStyle: textStyleBodyMedium().copyWith(color: description.toString().contains('http') ? Colors.blueAccent : appColor),
                ),
              ),
            ),
          ],
        ).paddingSymmetric(vertical: margin_5),
        disableDivider == true
            ? SizedBox()
            : SizedBox(
                height: height_10,
                child: Divider(
                  color: Colors.grey.shade400,
                ),
              )
      ],
    ).paddingSymmetric(horizontal: margin_15, vertical: margin_0).marginOnly(bottom: margin_2);
  }

  void launchURL(url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      print('Could not launch $url');
    }
  }
}
