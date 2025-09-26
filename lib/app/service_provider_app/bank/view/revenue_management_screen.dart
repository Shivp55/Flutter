import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/service_provider_app/bank/controller/revenue_management_controller.dart';

import '../../../../export.dart';

class RevenueManagementScreen extends GetView<RevenueManagementController> {
  const RevenueManagementScreen({super.key});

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
            appBarTitleText: 'Payment & Transactions',
            isBackIcon: true,
            centerTitle: true,
            actionWidget: InkWell(
              onTap: () {
                Get.toNamed(AppRoutes.reportsScreen, arguments: {'totalRevenue': controller.revenueResModel.value.totalRevenue,'currencySymbol':CURRENCY_SYMBOL_AED});
              },
              child: Image.asset(
                'assets/icons/increase.png',
                height: height_20,
                width: height_20,
                color: colorGreen,
              ).marginOnly(right: margin_10),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: height_20,
                ),
                totalRevenue(),
                _tabWidget(),
                SizedBox(height: height_10),
                revenueList(),
              ],
            ).paddingSymmetric(horizontal: margin_12),
          ),
        ],
      ),
    ));
  }

  totalRevenue() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: margin_35, horizontal: margin_20),
      margin: EdgeInsets.only(bottom: margin_20),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_8), color: colorAppColors3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(text: keyTotalRevenue.tr, textStyle: textStyle(fontSize: font_16, color: Colors.white)),
          TextView(text: "${controller.revenueResModel.value.totalRevenue ?? "0.0"}", textStyle: textStyle(fontSize: font_28, color: Colors.white,fontWeight: FontWeight.w500,)),
        ],
      ),
    );
  }

  textStyle({fontSize, color, fontWeight}) {
    return textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: fontSize ?? font_15, color: color ?? colorAppColor, fontWeight: fontWeight ?? null);
  }

  revenueList() => Expanded(
        child: Obx(
          () => controller.isLoading.value
              ? const Center(child: CircularProgressIndicator(color: colorAppColors))
              : controller.revenueList.length == 0
                  ? noDataToShow()
                  : ListView.builder(
                      itemCount: controller.revenueList.length,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        var revenue = controller.revenueList[index];
                        return Container(
                          padding: EdgeInsets.symmetric(vertical: margin_10, horizontal: margin_8),
                          margin: EdgeInsets.symmetric(vertical: margin_10, horizontal: margin_2),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_8), color: Colors.transparent, border: Border.all(color: colorGrey, width: width_1)),
                          child: Row(
                            children: [
                              NetworkImageWidget(
                                imageurl: revenue.createdByImage,
                                imageHeight: height_50,
                                imageWidth: width_50,
                                radiusAll: radius_10,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextView(
                                        text: revenue.createdByName ?? "",
                                        maxLine: 2,
                                        textAlign: TextAlign.start,
                                        textStyle: textStyle(fontSize: font_13, color: appColor, fontWeight: FontWeight.w500)),
                                    TextView(text: keyCredit.tr, textStyle: textStyle(fontSize: font_14, color: Colors.green, fontWeight: FontWeight.w500))
                                        .paddingOnly(top: margin_3),
                                  ],
                                ).paddingOnly(left: margin_15),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  TextView(
                                    text: '${statusCurrencySymbol(currency: revenue.currency)}${revenue.finalAmount.toString()}',
                                    textStyle: textStyle(
                                      fontSize: font_15,
                                      color: colorGreen,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  TextView(
                                    text: utcToLocalLatest(revenue.createdOn, "dd MMM yyyy | hh:mm a"),
                                    textStyle: textStyle(
                                      fontSize: font_10,
                                      color: Colors.grey.shade700,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ).paddingOnly(
                                left: margin_15,
                              )
                            ],
                          ),
                        );
                      }),
        ),
      );

  _tabWidget() => SizedBox(
        height: height_30,
        child: IntrinsicHeight(
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              itemBuilder: (context, index) {
                return Obx(() => GestureDetector(
                      onTap: () {
                        controller.selectTab.value = index;
                        controller.hitApi();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: margin_15),
                        margin: EdgeInsets.only(right: margin_10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(radius_6),
                          border: Border.all(color: colorGreen),
                          color: controller.selectTab.value == index ? colorGreen : Colors.transparent,
                        ),
                        child: TextView(
                            text: [keyWeekly.tr, keyMonthly.tr, keyYearly.tr][index],
                            textStyle: textStyleBodyMedium().copyWith(
                              fontFamily: FontFamily.publicSans,
                              fontSize: font_13,
                              fontWeight: FontWeight.w500,
                              color: controller.selectTab.value == index ? Colors.white : appColor,
                            )),
                      ),
                    ));
              }),
        ),
      );
}
