/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:auto_height_grid_view/auto_height_grid_view.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_places_flutter/model/place_type.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:platform20/app/core/widgets/common_widget.dart';
import 'package:platform20/app/core/widgets/custom_google_places.dart';

// import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../../../export.dart';
import '../../../core/widgets/new_app_bar.dart';
import '../../chat/view/chat_screen.dart';
import '../controllers/main_controller.dart';
import '../controllers/see_all_controller.dart';

class HomeScreen extends GetView<HomeController> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      floatingActionButton: InkWell(
        onTap: () async {
          const phoneNumber = "971585421150";
          const text = "Hello";
          final whatsappUrl =
              Uri.parse("https://wa.me/$phoneNumber?text=$text");
          if (await canLaunch(whatsappUrl.toString())) {
            await launch(whatsappUrl.toString());
          } else {
            _launchStore();
          }
        },
        child: AssetImageWidget(
          imageUrl: 'assets/icons/whatsapp.png',
          imageWidth: height_40,
          imageHeight: height_40,
        ).paddingOnly(right: margin_15, bottom: margin_15),
      ),
      key: scaffoldKey,
      drawer: customDrawer(),
      body: _body(),
    );
  }

  Future<bool> _isAndroid() async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    return androidInfo.version != null;
  }

  Future<bool> _isIOS() async {
    final deviceInfo = DeviceInfoPlugin();
    final iosInfo = await deviceInfo.iosInfo;
    return iosInfo.isPhysicalDevice;
  }

  Future<void> _launchStore() async {
    String storeUrl = "";

    if (await _isAndroid()) {
      storeUrl = "https://play.google.com/store/apps/details?id=com.whatsapp";
    } else if (await _isIOS()) {
      storeUrl = "https://apps.apple.com/us/app/whatsapp-messenger/id310633997";
    }

    if (await canLaunch(storeUrl)) {
      await launch(storeUrl);
    } else {
      throw 'Could not open store.';
    }
  }

  customDrawer() {
    return Drawer(
      width: Get.width * 0.65,
      backgroundColor: colorGreyInside,
      child: Column(
        children: [
          Container(
              width: Get.width,
              decoration: BoxDecoration(
                color: colorGreen,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(radius_50),
                ),
              ),
              child: Obx(() {
                if (controller.signUpResModel.value.detail != null) {
                  return Row(
                    children: [
                      Obx(() => Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(radius_12),
                            ),
                            child: NetworkImageWidget(
                              imageurl: controller.signupResponseModel.value
                                      .detail?.profileFile ??
                                  "",
                              imageHeight: width_50,
                              imageWidth: width_50,
                              imageFitType: BoxFit.cover,
                              radiusAll: width_12,
                            ),
                          )).marginOnly(right: margin_10),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //
                            Obx(() => TextView(
                                  maxLine: 2,
                                  text: controller.signupResponseModel.value
                                          .detail?.fullName
                                          .toString()
                                          .capitalize ??
                                      "",
                                  textAlign: TextAlign.start,
                                  textStyle: textStyleBody1().copyWith(
                                      fontFamily: FontFamily.publicSans,
                                      fontSize: font_16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white),
                                )),

                            InkWell(
                              onTap: () {
                                scaffoldKey.currentState?.closeDrawer();
                               final mainController = Get.find<MainScreenController>();
                               mainController.updateBottomNavIndex(4);

                              },
                              child: PreferenceManger()
                                          .getAuthToken()
                                          .then((_) {}) !=
                                      null
                                  ? Row(
                                      children: [
                                        TextView(
                                          text: keyViewProfile.tr,
                                          textStyle: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              fontFamily: FontFamily.publicSans,
                                              color: Colors.white,
                                              fontSize: font_13),
                                        ),
                                        AssetImageWidget(
                                          imageUrl: iconNext,
                                          imageWidth: width_13,
                                          imageHeight: height_13,
                                          color: Colors.white,
                                        ).paddingOnly(left: margin_12)
                                      ],
                                    )
                                  : const SizedBox(),
                            )
                          ],
                        ),
                      ),
                    ],
                  ).paddingOnly(
                      left: margin_20, top: margin_60, bottom: margin_35);
                } else {
                  return TextView(
                    maxLine: 2,
                    text: 'Guest',
                    textAlign: TextAlign.start,
                    textStyle: textStyleBody1()
                        .copyWith(color: Colors.white, fontSize: font_25),
                  ).paddingOnly(
                      left: margin_20, top: margin_50, bottom: margin_25);
                }
              })),

          _tilesView()
        ],
      ),
    );
  }

  _tilesView() {
    return Expanded(
      child: Container(
        color: colorGreyInside,
        child: Column(
          children: [
            // customListTile(iconChat, "Messaging", () async {
            //   scaffoldKey.currentState?.closeDrawer();
            //   if (await PreferenceManger().getAuthToken() != null) {
            //     Get.toNamed(AppRoutes.chatScreen);
            //   } else {
            //     _guestAccountDialog();
            //   }
            // }),
            // customListTile(iconCash, "Subscription", () async {
            //   scaffoldKey.currentState?.closeDrawer();
            //   if (await PreferenceManger().getAuthToken() != null) {
            //     Get.toNamed(AppRoutes.subscription);
            //   } else {
            //     _guestAccountDialog();
            //   }
            // }),
            // customListTile(iconChat, 'Chat & Support', () {
            //   scaffoldKey.currentState?.closeDrawer();
            //   Get.toNamed(AppRoutes.chatScreen);
            // }),
            // customListTile(iconCall, keyContactUs.tr, () async {
            //   scaffoldKey.currentState?.closeDrawer();
            //   if (await PreferenceManger().getAuthToken() != null) {
            //     Get.toNamed(AppRoutes.contactScreen);
            //   } else {
            //     _guestAccountDialog();
            //   }
            // }),
            customListTile(iconSettings, keySettings.tr, () async {
              scaffoldKey.currentState?.closeDrawer();
              if (await PreferenceManger().getAuthToken() != null) {
                Get.toNamed(AppRoutes.settingScreen);
              } else {
                _guestAccountDialog();
              }
            }),
            customListTile(iconAboutUs, 'About App', () {
              scaffoldKey.currentState?.closeDrawer();

              Get.to(AboutUsScreen());
            }),
            // customListTile(iconCopyWriting, 'Platform you FZC ©️', () {
            //   scaffoldKey.currentState?.closeDrawer();
            //   launchURL();
            // }),
            customListTile(iconLogout, keyLogout.tr, () async {
              scaffoldKey.currentState?.closeDrawer();
              if (await PreferenceManger().getAuthToken() != null) {
                _logoutAccountDialog();
              } else {
                _guestAccountDialog();
              }
            }),
            Spacer(),
            // customListTile(iconCopyWriting, 'Platform you FZC ©️', () {
            //   scaffoldKey.currentState?.closeDrawer();
            //   launchURL();
            // }),
            launchCopyRightsUrl()
          ],
        ),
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

  _guestAccountDialog() {
    return Get.dialog(AlertDialogWidget(
      title: 'Login Needed!'.tr,
      descrption: "You have to login for further process.".tr,
      voidCallback: (data) {},
      recordId: 0,
      action: 'Guest',
    ));
  }

  void onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000), () {
      controller.hitServiceTypeListApi();
    });

    controller.refreshController.refreshCompleted();
  }

  Widget _body() {
    return Container(
        width: Get.width,
        height: Get.height,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(
                  ic_background,
                ))),
        child: RefreshIndicator(
          onRefresh: () async {
            controller.hitServiceTypeListApi();
            controller.refreshController.refreshCompleted();
          },
          // controllers: controllers.refreshController,
          child: Column(
            children: [
              NewAppBar(
                actionWidget: Obx(() {
                  if (controller.signUpResModel.value.detail != null) {
                    return InkWell(
                      splashColor: Colors.transparent,
                      onTap: () async {
                        var data = await Get.toNamed(
                            AppRoutes.notificationScreenRoute);
                        if (data != null) {
                          controller.hitUserCheck();
                        }
                      },
                      child: Obx(
                        () => Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.topRight,
                          children: [
                            AssetImageWidget(
                              imageUrl: iconNotify,
                              imageHeight: height_35,
                            ).paddingOnly(right: margin_10),
                            controller.signUpResModel.value.detail
                                            ?.unreadNotificationCount ==
                                        null ||
                                    controller.signUpResModel.value.detail
                                            ?.unreadNotificationCount
                                            .toString() ==
                                        '0'
                                ? const SizedBox()
                                : Positioned(
                                    top: -12,
                                    right: 5,
                                    child: Container(
                                      padding: EdgeInsets.all(margin_5),
                                      decoration: const BoxDecoration(
                                          color: colorAppColors,
                                          shape: BoxShape.circle),
                                      child: TextView(
                                          text: controller
                                                  .signUpResModel
                                                  .value
                                                  .detail
                                                  ?.unreadNotificationCount
                                                  .toString() ??
                                              '',
                                          textStyle: TextStyle(
                                              fontFamily: FontFamily.publicSans,
                                              color: Colors.white,
                                              fontSize: font_13)),
                                    ),
                                  )
                          ],
                        ),
                      ),
                    );
                  } else {
                    return const SizedBox();
                  }
                }),
                appBarTitleWidget: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => TextView(
                          text: controller.signUpResModel.value.detail?.fullName
                                  .toString() ??
                              'Guest',
                          textStyle: textStyleBodySmall().copyWith(
                            fontFamily: FontFamily.publicSans,
                            color: appColor,
                            fontSize: font_13,
                            fontWeight: FontWeight.w500,
                          ),
                        ).paddingOnly(left: margin_2)),
                    GestureDetector(
                      onTap: null,
                      child: IntrinsicWidth(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.location_on_rounded,
                                color: colorAppColors, size: height_16),
                            Obx(
                              () => Flexible(
                                child: TextView(
                                    textAlign: TextAlign.start,
                                    maxLine: 1,
                                    text: controller.location.value ?? '',
                                    textStyle: textStyleBody1().copyWith(
                                        fontFamily: FontFamily.publicSans,
                                        color: appColor,
                                        fontSize: font_12)),
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_down_sharp,
                              color: appColor,
                              size: height_20,
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                isDrawerIcon: true,
                onTap: () {
                  scaffoldKey.currentState?.openDrawer();
                },
              ),
              Obx(
                () => Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: margin_10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _searchField(),
                        SizedBox(height: height_10),
                        Obx(
                          () => controller.topRatedServices.isNotEmpty
                              ? _seeAllRow(
                                  showSeeAll:
                                      controller.topRatedServices.length > 4
                                          ? true
                                          : false,
                                  text: keyTopRatedServices.tr,
                                  onTap: () {
                                    Get.toNamed(AppRoutes.seeAll,
                                        arguments: {'fromScreen': 'topRated'});
                                  })
                              : const SizedBox(),
                        ),
                        Obx(
                          () => controller.topRatedServices.isNotEmpty
                              ? SizedBox(
                                  height: height_140,
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    itemCount:
                                        controller.topRatedServices.length ?? 0,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return CommonGridWidget(
                                        itemIndex: index,
                                        controller: controller,
                                        services: controller.topRatedServices,
                                      );
                                    },
                                    separatorBuilder:
                                        (BuildContext context, int index) {
                                      return SizedBox(
                                        width: width_10,
                                      );
                                    },
                                  ),
                                )
                              : const SizedBox(),
                        ),
                        Divider(
                          color: Colors.grey.shade500,
                        ),

                        Obx(() => _seeAllRow(
                            showSeeAll: controller.categoryList.length > 3
                                ? true
                                : false,
                            text: keyCategories.tr,
                            onTap: () {
                              Get.toNamed(
                                AppRoutes.allCategoriesScreen,
                              );
                            })).paddingOnly(bottom: 10),
                        SizedBox(
                          height: 100,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                           // physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (BuildContext context, int index) {
                              return InkWell(
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  print('check new one ---');
                                  if (Get.isRegistered<SeeAllController>() ==
                                      true) {
                                    Get.delete<SeeAllController>();
                                    Get.toNamed(AppRoutes.seeAll, arguments: {
                                      'fromScreen': '',
                                      'categoryId': controller.categoryList[index].id.toString(),
                                      'isDetail': false,
                                      'isBackButton': true,
                                    });
                                  } else {
                                    Get.toNamed(AppRoutes.seeAll, arguments: {
                                      'fromScreen': '',
                                      'categoryId': controller.categoryList[index].id.toString(),
                                      'isDetail': false,
                                      'isBackButton': true,
                                    });
                                  }
                                },
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        border: Border.all(
                                            color: Colors.grey.shade500,
                                            width: width_2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: NetworkImageWidget(
                                        imageurl: controller
                                            .categoryList[index].serviceImage,
                                        imageHeight: height_30,
                                        radiusAll: height_30,
                                        imageWidth: height_30,
                                        imageFitType: BoxFit.cover,
                                      ).marginAll(margin_10),
                                    ).paddingOnly(bottom: margin_3),
                                    TextView(
                                      text: (controller
                                          .categoryList[index].title ??
                                          ''),
                                      maxLine: 2,
                                      textStyle: textStyleBodySmall()
                                          .copyWith(
                                          fontFamily:
                                          FontFamily.publicSans,
                                          color: appColor,
                                          fontSize: font_11,
                                          fontWeight: FontWeight.w500),
                                      textAlign: TextAlign.center,
                                    )
                                  ],
                                ),
                              );}, separatorBuilder:
                              (BuildContext context,
                              int index) {
                            return SizedBox(
                              width: width_10,
                            );
                          },itemCount: controller.categoryList.length ?? 0,),
                        ),

                        if(controller.categoryList.isEmpty)...[
                          Center(
                            child: TextView(
                              text: ('No Categories Found'),
                              maxLine: 2,
                              textStyle: textStyleBodySmall()
                                  .copyWith(
                                  fontFamily:
                                  FontFamily.publicSans,
                                  color: appColor,
                                  fontSize: font_16,
                                  fontWeight: FontWeight.w700),
                              textAlign: TextAlign.center,
                            ),
                          )
                        ],


                        ListView.separated(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (BuildContext context, int index) {
                            return controller.categoryList[index].service?.length ==
                                    0
                                ? const SizedBox(
                                    height: 0,
                                  )
                                : Obx(
                                    () => Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        _seeAllRow(
                                            showSeeAll:
                                            controller
                                                .categoryList[index]
                                                .service
                                                !.length > 10
                                                    ? true
                                                    : false,
                                            text: controller.categoryList[index]
                                                    .title ??
                                                '',
                                            onTap: () {
                                              if (Get.isRegistered<
                                                      SeeAllController>() ==
                                                  true) {
                                                Get.delete<SeeAllController>();
                                                Get.toNamed(AppRoutes.seeAll,
                                                    arguments: {
                                                      'fromScreen': '',
                                                      'isBackButton': true,
                                                      'categoryId': controller
                                                          .categoryList[index]
                                                          .id
                                                          .toString()
                                                    });
                                              } else {
                                                Get.toNamed(AppRoutes.seeAll,
                                                    arguments: {
                                                      'fromScreen': '',
                                                      'isBackButton': true,
                                                      'categoryId': controller
                                                          .categoryList[index]
                                                          .id
                                                          .toString()
                                                    });
                                              }
                                              // TextView(
                                              //   text:
                                              //       controller.categoryList[index].title ?? '',
                                              //   textStyle: TextStyle(
                                              //       fontSize: font_15,
                                              //       color: appColor,
                                              //       fontWeight: FontWeight.w500,
                                              //       fontFamily: FontFamily.publicSans),
                                              // ),
                                            }),

                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: Get.height / 5,
                                              child: ListView.separated(
                                                shrinkWrap: true,
                                                itemCount: controller.categoryList[index].service?.length ??
                                                    0,
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index1) {
                                                  return CommonGridWidget(
                                                    itemIndex: index1,
                                                    services: controller
                                                            .categoryList[index]
                                                            .service ??
                                                        [],
                                                    controller: controller,
                                                  );
                                                },
                                                separatorBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  return SizedBox(
                                                    width: width_10,
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return controller
                                        .categoryList[index].service?.length ==
                                    0
                                ? const SizedBox(
                                    height: 0,
                                  )
                                : SizedBox(height: height_5);
                          },
                          itemCount: controller.categoryList.length ?? 0,
                        ),
                        SizedBox(height: height_50)
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ));
  }

  _searchField() {
    return Row(
      children: [
        Expanded(
          child: TextFieldWidget(
            styleColor: appColor,
            courserColor: appColor,
            textController: controller.searchTextController,
            prefixIconConstraints: const BoxConstraints(maxHeight: 25),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(right: 15),
              child: AssetImageWidget(
                imageUrl: iconSearch,
                imageHeight: height_10,
                imageWidth: width_10,
                color: appColor,
              ).paddingOnly(left: margin_10),
            ),
            decoration: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius_10),
                borderSide: BorderSide(color: Colors.grey.shade500)),
            onTap: () {},
            onChange: (value) {
                controller.hitServiceTypeListApi();
            },
            contentPadding: EdgeInsets.symmetric(
              vertical: margin_12,
              horizontal: margin_10,
            ),
            hint: keySearch.tr,
            hintStyle: TextStyle(
              color: appColor,
              fontSize: font_14,
              fontFamily: FontFamily.publicSans,
              fontWeight: FontWeight.w400,
            ),
            hideBorder: false,
            radius: radius_3,
          ),
        ),
        GestureDetector(
          onTap: () {
            controller.hitServiceListingForIdApi();
            Get.dialog(filterDialog());
          },
          child: AssetImageWidget(
            imageUrl: iconFilter,
            imageHeight: height_33,
            imageWidth: height_33,
          ).paddingOnly(left: margin_10),
        )
      ],
    ).paddingOnly(top: margin_8);
  }

  customListTile(imageUrl, text, VoidCallback? onTap) {
    return ListTile(
      onTap: onTap,
      leading: AssetImageWidget(
        imageUrl: imageUrl,
        imageHeight: height_18,
        color: colorGreen,
      ),
      title: TextView(
        text: text,
        textStyle: textStyleBodyMedium().copyWith(
            fontWeight: FontWeight.w600,
            fontSize: font_13,
            color: appColor,
            fontFamily: FontFamily.publicSans),
        textAlign: TextAlign.start,
      ),
    ).paddingOnly(top: margin_5);
  }

  _seeAllRow(
      {required String text,
      required void Function()? onTap,
      bool showSeeAll = true}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      // crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextView(
          text: text,
          textStyle: TextStyle(
              fontSize: font_17,
              color: appColor,
              fontWeight: FontWeight.w800,
              fontFamily: FontFamily.publicSans),
        ),
        if (showSeeAll)
          GestureDetector(
            onTap: onTap,
            child: TextView(
              text: keySeeAll.tr,
              textStyle: TextStyle(
                decoration: TextDecoration.underline,
                color: colorAppColors2,
                decorationColor: colorAppColors,
                fontSize: font_14,
                fontFamily: FontFamily.publicSans,
                fontWeight: FontWeight.w400,
              ),
            ),
          )
      ],
    ).marginOnly(bottom: margin_0, top: margin_5);
  }

  filterDialog() {
    return GetBuilder<HomeController>(builder: (controller) {
      return Dialog(
          backgroundColor: const Color(0xff3E3E3E),
          child: Container(
              decoration: BoxDecoration(
                color: colorGreyInside,
                borderRadius: BorderRadius.circular(radius_30),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                            child: TextView(
                                text: 'Filter',
                                textStyle: textStyleHeadlineSmall().copyWith(
                                  fontFamily: FontFamily.publicSans,
                                  color: colorGreen,
                                  fontSize: font_22,
                                  fontWeight: FontWeight.w600,
                                )).marginOnly(left: margin_10)),
                        Container(
                          margin: EdgeInsets.only(right: margin_10),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: AssetImageWidget(
                              imageUrl: close,
                              imageHeight: height_18,
                            ),
                          ),
                        ),
                      ],
                    ).marginOnly(
                        top: margin_20, right: margin_10, bottom: margin_10),
                    headingWidget(text: keyRating.tr),
                    Container(
                      height: Get.height * 0.08,
                      child: AutoHeightGridView(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        padding: EdgeInsets.symmetric(
                            horizontal: margin_15, vertical: margin_5),
                        shrinkWrap: true,
                        // This allows GridView to take only the height needed
                        physics: const BouncingScrollPhysics(),
                        // Disables scrolling inside GridView
                        itemCount: controller.ratingList?.length ?? 0,
                        builder: (context, index) {
                          return ratingList(
                              index: index); // Use your widget for each item
                        },
                      ),
                    ),
                    controller.servicesIIID.isEmpty
                        ? emptySizeBox()
                        : headingWidget(text: keyServiceType.tr),
                    Container(
                      height: Get.height * 0.15,
                      // Keeps the container height as per the original
                      child: AutoHeightGridView(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        padding: EdgeInsets.symmetric(
                            horizontal: margin_15, vertical: margin_5),
                        itemCount: controller.servicesIIID.length,
                        builder: (context, index) {
                          return serviceList(
                              index: index); // Your widget for each item
                        },
                        shrinkWrap: true,

                        physics:
                            const BouncingScrollPhysics(),
                      ),
                    ),
                    headingWidget(text: keyLocation.tr),
                    placesMapText().paddingOnly(
                        left: margin_15,
                        top: margin_5,
                        bottom: margin_15,
                        right: margin_15),
                    Container(
                        height: height_130,
                        padding: EdgeInsets.symmetric(horizontal: width_20),
                        child: Stack(
                          alignment: Alignment.topRight,
                          children: [
                            Obx(
                              () => GoogleMap(
                                onMapCreated: controller.onMapCreated,
                                initialCameraPosition: CameraPosition(
                                  target: controller.centerLatLng,
                                  zoom: 11.0,
                                ),
                                markers: controller.markers.toSet(),
                                onCameraMove: controller.onCameraMove,
                                onTap: (LatLng tappedPoint) {
                                  controller.markers.clear();
                                  controller.markers.add(Marker(
                                    markerId: MarkerId(tappedPoint.toString()),
                                    position: tappedPoint,
                                    infoWindow: InfoWindow(
                                      title: 'Marker Location',
                                      snippet:
                                          '(${tappedPoint.latitude}, ${tappedPoint.longitude})',
                                    ),
                                  ));
                                },
                              ),
                            ),
                            Positioned(
                              child: GestureDetector(
                                onTap: controller.onAddMarkerButtonPressed,
                                child: const Icon(Icons.add_location,color: colorAppColors3,),
                              ),
                            )
                          ],
                        )),
                    Row(
                      children: [
                        Expanded(
                          child: MaterialButtonWidget(
                            buttonText: 'Reset',
                            textColor: Colors.white,
                            buttonColor: Colors.red,
                            onPressed: () {
                              Get.back();
                              controller.selectRatingId = null;
                              controller.latitude = null;
                              controller.longitude = null;
                              controller.selectedIndexService = null;
                              controller.selectedIndexRating = null;
                              controller.searchTextController.clear();
                              controller.addressTextController.clear();
                              controller.selectServiceId = null;
                              controller.selectServiceTitle = '';
                              controller.markers.clear();
                              //   controller.hitServiceListingApi();
                              // controller.hitTopServiceListingApi();
                            },
                            buttonRadius: radius_10,
                          ).marginSymmetric(
                              horizontal: margin_10, vertical: margin_15),
                        ),
                        Expanded(
                          child: MaterialButtonWidget(
                            buttonText: keyApply.tr,
                            textColor: Colors.white,
                            buttonColor: colorAppColors,
                            onPressed: () async {
                              Get.back();
                              var data = await Get.toNamed(
                                  AppRoutes.freelancersList,
                                  arguments: {
                                    'title': controller.selectServiceTitle ??"",
                                    'rating': controller.selectedIndexRating == 0 ? RATING_EXCELLENT.toString() :  controller.selectedIndexRating == 1 ? RATING_VEER_GOOD  : controller.selectedIndexRating == 2 ? RATING_GOOD :controller.selectedIndexRating == 3 ? RATING_SATISFACTORY : "",
                                    'latitude':controller.latitude ??"",
                                    'longitude':controller.longitude??"",

                                  });
                              if (data != null) {
                                controller.selectRatingId = null;
                                controller.latitude = null;
                                controller.longitude = null;
                                controller.selectedIndexService = null;
                                controller.selectedIndexRating = null;
                                controller.searchTextController.clear();
                                controller.addressTextController.clear();
                                controller.selectServiceId = null;
                                controller.selectServiceTitle = '';
                                controller.markers.clear();
                              }
                            },
                            buttonRadius: radius_10,
                          ).marginSymmetric(
                              horizontal: margin_10, vertical: margin_15),
                        ),
                      ],
                    ),
                  ],
                ),
              )));
    });
  }

  ratingList({index}) {
    return InkWell(
      onTap: () {
        controller.selectedIndexRating = index;

        if (index == 0) {
          controller.selectRatingId = RATING_EXCELLENT;
        } else if (index == 1) {
          controller.selectRatingId = RATING_VEER_GOOD;
        } else if (index == 2) {
          controller.selectRatingId = RATING_GOOD;
        } else if (index == 3) {
          controller.selectRatingId = RATING_SATISFACTORY;
        }

        controller.update();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 20,
            width: 20,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
                border: Border.all(color: colorGreen, width: 2),
                borderRadius: BorderRadius.circular(30)),
            child: controller.selectedIndexRating != index
                ? const SizedBox()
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
              text: controller.ratingList?[index] ?? '',
              maxLine: 1,
              textStyle: textStyleBodyMedium().copyWith(
                  fontWeight: FontWeight.w400,
                  fontFamily: FontFamily.publicSans,
                  fontSize: font_12,
                  color: appColor),
            ),
          )
        ],
      ).paddingOnly(right: Get.width * 0.08),
    );
  }

  Widget placesMapText() {
    return GooglePlaceAutoCompleteTextFieldd(
      focusNode: controller.addressFocusNode,
      textEditingController: controller.addressTextController,
      inputDecoration: InputDecoration(
          enabledBorder: DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius_15),
                borderSide: BorderSide(
                    color: Colors.grey.shade400,
                    style: BorderStyle.solid,
                    width: width_1)),
            shadow: const BoxShadow(
              color: Colors.transparent,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
          border: DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius_8),
                borderSide: BorderSide(
                    color: Colors.grey.shade400,
                    style: BorderStyle.solid,
                    width: width_1)),
            shadow: const BoxShadow(
              color: Colors.transparent,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
          disabledBorder: DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius_8),
                borderSide: BorderSide(
                    color: Colors.grey.shade400,
                    style: BorderStyle.solid,
                    width: width_1)),
            shadow: const BoxShadow(
              color: Colors.transparent,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
          errorBorder: DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius_8),
                borderSide: BorderSide(
                    color: Colors.grey.shade400,
                    style: BorderStyle.solid,
                    width: width_1)),
            shadow: const BoxShadow(
              color: Colors.transparent,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
          focusedBorder: DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius_8),
                borderSide: BorderSide(
                    color: Colors.grey.shade400,
                    style: BorderStyle.solid,
                    width: width_1)),
            shadow: const BoxShadow(
              color: Colors.transparent,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
          focusedErrorBorder: DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius_8),
                borderSide: BorderSide(
                    color: Colors.grey.shade400,
                    style: BorderStyle.solid,
                    width: width_1)),
            shadow: const BoxShadow(
              color: Colors.transparent,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
          hintStyle: textStyleBodyMedium()
              .copyWith(fontWeight: FontWeight.bold, color: appColor),
          hintText: keyAddress.tr,
          contentPadding: EdgeInsets.symmetric(horizontal: margin_15)),
      textStyle: textStyleBodyMedium()
          .copyWith(fontWeight: FontWeight.bold, color: appColor),
      debounceTime: 200,
      boxDecoration: BoxDecoration(
          border: const Border(), borderRadius: BorderRadius.circular(radius_10)),
      googleAPIKey: 'AIzaSyBOq7xrsLQuvtndQotLJi3_Rv-ku7162_I',
      isLatLngRequired: true,
      getPlaceDetailWithLatLng: (Prediction prediction) {
        controller.latitude = prediction.lat;
        controller.longitude = prediction.lng;
        SystemChannels.textInput.invokeMethod('TextInput.hide');
        controller.animateCameraToLatLong(
            lat: prediction.lat, long: prediction.lng);
      },
      itemClick: (Prediction prediction) {
        controller.addressTextController.text = prediction.description ?? "";
        controller.addressTextController.selection = TextSelection.fromPosition(
            TextPosition(offset: prediction.description!.length));
        controller.update();
      },
      itemBuilder: (context, index, Prediction prediction) {
        return Container(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              const Icon(
                Icons.location_on,
                color: colorAppColors3,
              ),
              const SizedBox(width: 7),
              Expanded(child: Text("${prediction.description ?? ""}"))
            ],
          ),
        );
      },
      isCrossBtnShown: true,
      placeType: PlaceType.geocode,
    );
  }

  serviceList({index}) {
    return InkWell(
      onTap: () {
        controller.selectedIndexService = index;
        controller.selectServiceId = controller.servicesIIID[index].id;
        controller.selectServiceTitle = controller.servicesIIID[index].title;
        controller.update();
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 20,
            width: 20,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
                border: Border.all(color: colorGreen, width: 2),
                borderRadius: BorderRadius.circular(30)),
            child: controller.selectedIndexService != index
                ? const SizedBox()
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
              text: controller.servicesIIID[index].title ?? '',
              textAlign: TextAlign.start,
              textStyle: textStyleBodyMedium().copyWith(
                  fontWeight: FontWeight.w400,
                  fontFamily: FontFamily.publicSans,
                  fontSize: font_12,
                  color: appColor),
            ),
          )
        ],
      ),
    );
  }

  headingWidget({text}) {
    return TextView(
            text: text,
            textStyle: textStyleBody1().copyWith(
                fontSize: font_15,
                fontFamily: FontFamily.publicSans,
                fontWeight: FontWeight.w500,
                color: appColor))
        .marginSymmetric(vertical: margin_4, horizontal: margin_15);
  }
}
