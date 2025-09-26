import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/services/controller/service_details_controller.dart';
import 'package:platform20/app/modules/services/models/response_model/provider_details_response_model.dart';
import 'package:platform20/export.dart';

class ServiceDetailsView extends GetView<ServiceDetailsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: MaterialButtonWidget(
        onPressed: () async {
          if (await PreferenceManger().getAuthToken() != null) {
            Get.toNamed(AppRoutes.selectDateTimeScreenRoute, arguments: {
              'dataModel': controller.service.value,
            });
          } else {
            _guestAccountDialog();
          }
        },
        buttonRadius: radius_10,
        buttonText: keyContinue.tr,
        buttonColor: colorGreen,
        fontWeight: FontWeight.w400,
        textColor: Colors.white,
      ).marginSymmetric(horizontal: margin_15),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Container(
          width: Get.width,
          height: Get.height,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    ic_background,
                  ))),
          child: _bodyView()),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NewAppBar(),
            _sliderView(),
            _detailsView(),
            _ratingsAndReviews(),
            SizedBox(
              height: height_50,
            )
          ],
        ),
      ),
    );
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

  _ratingsAndReviews() {
    return controller.ratings.length == 0
        ? SizedBox()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(
                color: Colors.white60,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextView(text: keyRatingReview.tr, textStyle: textStyleBodyMedium().copyWith(fontSize: font_18, color: appColor)).paddingOnly(top: margin_10),
                  InkWell(
                    splashColor: Colors.transparent,
                    onTap: () {
                      Get.toNamed(AppRoutes.ratingsReviewsScreenRoute, arguments: {'dataModel': controller.service.value});
                    },
                    child: TextView(text: "See All", textStyle: textStyleBodyMedium().copyWith(color: colorGreen, fontSize: font_18)).paddingOnly(top: margin_10),
                  ),
                ],
              ),
              Obx(
                () => ConstrainedBox(
                  constraints: BoxConstraints(minHeight: Get.height * .1, maxHeight: Get.height),
                  child: ListView.separated(
                    itemCount: controller.ratings.length,
                    padding: EdgeInsets.only(bottom: margin_20),
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          NetworkImageWidget(
                            imageurl: controller.ratings[index].createdByImage ?? '',
                            imageHeight: height_60,
                            imageWidth: width_60,
                          ),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextView(
                                  text: controller.ratings[index].createdByName ?? '',
                                  textStyle: textStyleBodyMedium().copyWith(fontSize: font_13, color: appColor),
                                ),
                                _ratings(controller.ratings[index].rating),
                                TextView(
                                  text: controller.ratings[index].comment ?? '',
                                  textAlign: TextAlign.start,
                                  textStyle: textStyleBodyMedium().copyWith(
                                    fontSize: font_12,
                                    color: appColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ).paddingOnly(left: margin_10),
                          )
                        ],
                      ).paddingOnly(top: margin_15);
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return Divider(
                        color: Colors.white60,
                      ).marginOnly(top: margin_20);
                    },
                  ),
                ),
              ),
              SizedBox(
                height: height_20,
              ),
            ],
          ).paddingSymmetric(horizontal: margin_15);
  }


  _sliderView() {
    return Obx(() => controller.service.value.serviceImage == null
        ? SizedBox()
        : Stack(
            children: [
              CarouselSlider.builder(
                  carouselController: controller.carouselSliderController,
                  itemCount: controller.service.value.images?.length ?? 0,
                  itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
                    return ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(radius_20),
                        bottomRight: Radius.circular(radius_20),
                      ),
                      child: NetworkImageWidget(
                        imageurl: controller.service.value.images?[itemIndex].url ?? "",
                        imageWidth: Get.width,
                        imageFitType: BoxFit.contain,
                        imageHeight: height_180,
                        radiusAll: radius_20,
                      ).marginAll(margin_15),
                    );
                  },
                  options: CarouselOptions(
                      viewportFraction: 1,
                      autoPlay: true,
                      enableInfiniteScroll: true,
                      onPageChanged: (value, r) {
                        controller.currentIndex.value = value;
                        controller.currentIndex.refresh();
                      })),
              Obx(() => Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.service.value.images?.length ?? 0,
                        (index) => AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          height: 7,
                          width: controller.currentIndex.value == index ? 22 : 9,
                          decoration: BoxDecoration(
                            color: controller.currentIndex.value == index
                                ? Colors.black // Active dot color
                                : Colors.grey, // Inactive dot color
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  )),
            ],
          ));
  }

  _detailsView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(() => TextView(
                text: controller.service.value.title ?? "",
                textStyle: textStyleBodyMedium().copyWith(
                  fontSize: font_20,
                  fontWeight: FontWeight.w600,
                  color: appColor,
                  fontFamily: FontFamily.publicSans,
                ))),
            Obx(() => controller.service.value.price == ''
                ? emptySizeBox()
                : TextView(
                    text: "${statusCurrencySymbol(currency: controller.service.value.currency) ??''}${controller.service.value.price ?? '0.0'}",
                    textStyle: textStyleBodyMedium().copyWith(
                      color: colorGreen,
                      fontSize: font_18,
                      fontFamily: FontFamily.publicSans,
                    ))),
          ],
        ),
        Obx(() => controller.service.value.duration == null
            ? emptySizeBox()
            : TextView(
                text: controller.service.value.duration == '1'
                    ? '${keyDuration.tr}: ${formatDuration(int.parse(controller.service.value.duration ?? ''))}'
                    : '${keyDuration.tr}: ${formatDuration(int.parse(controller.service.value.duration ?? ''))}' ?? "",
                textStyle: textStyleBodyMedium().copyWith(
                  fontSize: font_16,
                  color: appColor,
                  fontFamily: FontFamily.publicSans,
                ))),
        Obx(() => controller.service.value.deposit == null
            ? emptySizeBox()
            : TextView(
                text: '${keyDeposit.tr}: ${statusCurrencySymbol(currency: controller.service.value.currency) ??''}${controller.service.value.deposit ?? ''}',
                textStyle: textStyleBodyMedium().copyWith(
                  fontSize: font_16,
                  color: appColor,
                  fontFamily: FontFamily.publicSans,
                ))),
        Obx(() => RichText(
            text: TextSpan(children: [
              TextSpan(
                text: keyServiceProvider.tr + ' : ',
                style: textStyleBodyMedium().copyWith(
                  fontSize: font_16,
                  color: appColor,
                  fontFamily: FontFamily.publicSans,
                ),
              ),
              TextSpan(
                recognizer: new TapGestureRecognizer()
                  ..onTap = () {
                    Get.toNamed(AppRoutes.providerProfileViewScreenRoute, arguments: {
                      'createdByName': controller.service.value.createdByName ?? '',
                      'createdByProfileImage': controller.service.value.createdByProfileImage ?? '',
                      'createdByEmail': controller.service.value.createdByEmail ?? '',
                      'createdByContact': controller.service.value.createdByContact ?? '',
                      'createdByAddress': controller.service.value.createdByAddress ?? '',
                      'createdByCountryCode': controller.service.value.createdByCountryCode ?? '',
                      'createdByBio': controller.service.value.createdByBio ?? '',
                      'createdByWebLink': controller.service.value.createdByWebsiteLink ?? '',
                      'createdByFreshaLink': controller.service.value.createdByFreshaLink ?? '',
                      'createdByInstaLink': controller.service.value.createdByInstagramLink ?? '',
                      'createdByGoogleLink': controller.service.value.createdByGoogleLink ?? '',
                      'createdByFacebookLink': controller.service.value.createdByFacebookLink ?? '',
                      'createdByLinkedIn': controller.service.value.createdByLinkedinLink ?? '',
                    });
                  },
                text: "${controller.service.value.createdByName ?? ''}",
                style: textStyleBodyMedium().copyWith(
                  fontSize: font_16,
                  color: colorGreen,
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.publicSans,
                ),
              )
            ]),
            textAlign: TextAlign.start)),
        Divider(
          color: Colors.white60,
        ).marginSymmetric(vertical: margin_10),
        Obx(() => TextView(
            text: controller.service.value.description ?? '',
            textAlign: TextAlign.start,
            textStyle: textStyleBodyMedium().copyWith(
              fontSize: font_14,
              color: appColor,
              fontFamily: FontFamily.publicSans,
            ))),
      ],
    ).paddingSymmetric(vertical: margin_20, horizontal: margin_15);
  }

  Widget _ratings(rating) {
    return RatingBar.builder(
      initialRating: rating,
      direction: Axis.horizontal,
      itemSize: margin_16,
      ignoreGestures: true,
      allowHalfRating: true,
      unratedColor: unRate,
      itemCount: 5,
      itemBuilder: (context, _) => AssetImageWidget(
        imageUrl: iconsIcStar1,
        imageHeight: margin_5,
        color: starColor,
      ).paddingSymmetric(horizontal: margin_1, vertical: margin_0),
      onRatingUpdate: (double value) {},
    ).paddingOnly(top: margin_3, bottom: margin_4);
  }
}
