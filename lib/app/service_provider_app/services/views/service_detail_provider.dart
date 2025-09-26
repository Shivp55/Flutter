import 'package:carousel_slider/carousel_slider.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/service_provider_app/services/controllers/service_details_controller_provider.dart';
import 'package:platform20/export.dart';

class ServiceDetailsProvider extends GetView<ServiceDetailControllerProvider> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            appBarTitleWidget: TextView(
              text: keyServiceDetail.tr,
              textStyle: TextStyle(fontSize: font_17, fontWeight: FontWeight.w500, color: appColor),
            ).marginOnly(top: margin_10),
            actionWidget: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    _serviceDeleteDialog();
                   //
                  },
                  child: AssetImageWidget(
                    imageUrl: iconTrash,
                    imageHeight: height_25,
                    imageWidth: height_25,
                  ),
                ).marginOnly(top: margin_10, right: margin_10),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoutes.addServiceScreenProvider, arguments: {
                      'isEdit': true,
                      'serviceDetail': controller.serviceDetail,
                    });
                  },
                  child: AssetImageWidget(
                    imageUrl: iconEdits,
                    imageHeight: height_25,
                    imageWidth: height_25,
                  ),
                ).marginOnly(top: margin_10, right: margin_10),
              ],
            )
          ),
          slider(),
          Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  controller.serviceDetail.images?.length ?? 0,
                  (index) => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    height: 8,
                    width: controller.carousalIndex.value == index ? 20 : 8,
                    decoration: BoxDecoration(
                      color: controller.carousalIndex.value == index
                          ? appColor // Active dot color
                          : Colors.grey, // Inactive dot color
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              )),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: margin_16),
              children: [
                TextView(
                  text: "${controller.serviceDetail.title ?? ""}",
                  textAlign: TextAlign.start,
                  textStyle: textStyleTitle().copyWith(fontSize: font_20, fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w600, color: appColor),
                ),
                Row(
                  children: [
                    TextView(
                      text: "${keyDuration.tr} : ",
                      textAlign: TextAlign.start,
                      textStyle: textStyleTitle().copyWith(fontSize: font_15, fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w500, color: appColor),
                    ),
                    TextView(
                      text: "${formatDuration(int.parse(controller.serviceDetail.duration ?? ''))}",
                      textAlign: TextAlign.start,
                      textStyle: textStyleTitle().copyWith(fontSize: font_14, fontFamily: FontFamily.publicSans, color: Colors.grey.shade800),
                    ),
                  ],
                ),
                Row(
                  children: [
                    TextView(
                      text: keyPrice.tr + " : ",
                      textAlign: TextAlign.start,
                      textStyle: textStyleTitle().copyWith(fontWeight: FontWeight.w600, fontSize: font_14, fontFamily: FontFamily.publicSans, color: appColor),
                    ),
                    TextView(
                      text: "${statusCurrencySymbol(currency: controller.serviceDetail.currency)}${controller.serviceDetail.price ?? 0.0}",
                      textStyle: textStyleTitle().copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorAppColors,
                        fontFamily: FontFamily.publicSans,
                        fontSize: font_18,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    TextView(
                      text: keyDeposit.tr + " : ",
                      textAlign: TextAlign.start,
                      textStyle: textStyleTitle().copyWith(fontSize: font_14, fontFamily: FontFamily.publicSans, color: appColor),
                    ),
                    TextView(
                      text: "${statusCurrencySymbol(currency: controller.serviceDetail.currency)}${controller.serviceDetail.deposit ?? 0.0}",
                      textStyle: textStyleTitle().copyWith(color: colorAppColors, fontFamily: FontFamily.publicSans, fontSize: font_18),
                    ),
                  ],
                ),
                Divider(height: height_15, color: Colors.grey.shade800),
                TextView(
                  textAlign: TextAlign.start,
                  text: controller.serviceDetail.description ?? "",
                  textStyle: textStyleTitle().copyWith(fontSize: font_12, fontFamily: FontFamily.publicSans, color: appColor),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }

  _serviceDeleteDialog() {
    return Get.dialog(AlertDialogWidget(
      title: 'Service Delete'.tr,
      descrption: "Are you sure you want to Delete this service.".tr,
      voidCallback: (data) {},
      recordId: 0,
      action: 'Service Delete',
    ));
  }


  slider() {
    return CarouselSlider.builder(
        carouselController: controller.buttonCarouselController,
        itemCount: controller.serviceDetail.images?.length ?? 0,
        itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
          return ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(radius_20),
              bottomRight: Radius.circular(radius_20),
            ),
            child: InkWell(
              child: NetworkImageWidget(
                imageurl: controller.serviceDetail.images?[itemIndex].url ?? "",
                imageWidth: Get.width,
                imageFitType: BoxFit.fitWidth,
                imageHeight: height_180,
                radiusAll: radius_20,
              ).marginAll(margin_15),
            ),
          );
        },
        options: CarouselOptions(
            viewportFraction: 1,
            autoPlay: true,
            enableInfiniteScroll: true,
            onPageChanged: (value, r) {
              controller.carousalIndex.value = value;
              controller.carousalIndex.refresh();
            }));
  }
}
