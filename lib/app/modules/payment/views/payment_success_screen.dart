import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final controller = Get.put(PaymentSuccessController());
  final GlobalKey<FormState> addCardGlobalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PaymentSuccessController>(builder: (controller) {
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
        child: _columnWidget(),
      ));
    });
  }

  _columnWidget() => Column(
        children: [
          NewAppBar(
            centerTitle: true,
            appBarTitleText: keyPayment.tr,
            onTap: () {
              Get.back(result: true);
            },
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    controller.selectedIndex = null;
                    controller.selectedCardId = null;
                    controller.inStore = true;
                    controller.update();
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: height_10),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_10), color: Colors.transparent, border: Border.all(color: colorGrey, width: width_1)),
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 0.6,
                          child: AssetImageWidget(
                            imageUrl: 'assets/icons/store.png',
                            imageHeight: height_40,
                            color: appColor,
                            imageWidth: height_40,
                          ).marginSymmetric(horizontal: margin_20),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextView(
                                text: 'Cash',
                                textStyle: textStyleBodyMedium().copyWith(fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w600, color: appColor),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 25,
                          width: 25,
                          margin: EdgeInsets.only(right: margin_25),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(border: Border.all(color: Colors.white, width: 2), borderRadius: BorderRadius.circular(30)),
                          child: controller.inStore != true
                              ? SizedBox()
                              : Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: colorGreen,
                                  ),
                                ),
                        )
                      ],
                    ).marginSymmetric(vertical: margin_10),
                  ).marginSymmetric(horizontal: margin_15),
                ),
                controller.cardList.length == 0
                    ? Expanded(child: noDataToShow(color: Colors.black))
                    : Expanded(
                        child: ListView.separated(
                          itemCount: controller.cardList.length ?? 0,
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemBuilder: ((context, index) {
                            return GestureDetector(
                              onTap: () {
                                controller.selectedIndex = index;
                                controller.inStore = false;
                                controller.selectedCardId = controller.cardList[index].id;
                                controller.update();
                              },
                              onLongPress: () {
                                Get.defaultDialog(
                                    backgroundColor: colorGrey,
                                    contentPadding: EdgeInsets.zero,
                                    titlePadding: EdgeInsets.only(bottom: 5, top: 10),
                                    title: 'Delete',
                                    content: Column(
                                      children: [
                                        Text(
                                          'Are You Sure You Want remove the Card?',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15,
                                          ),
                                        ).paddingOnly(
                                          top: 20,
                                          bottom: 30,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: colorAppColor,
                                                  foregroundColor: Colors.white,
                                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(8),
                                                  ),
                                                ),
                                                onPressed: () {
                                                  controller.hitDeleteCardApi(controller.cardList[index].id);
                                                },
                                                child: SizedBox(
                                                  width: double.infinity,
                                                  child: Center(
                                                      child: controller.isDeleteLoaded == true
                                                          ? CircularProgressIndicator(
                                                              color: Colors.white,
                                                            )
                                                          : Text(
                                                              'Yes',
                                                              style: TextStyle(
                                                                fontSize: 16.sp,
                                                                fontWeight: FontWeight.bold,
                                                              ),
                                                            )),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 20,
                                            ),
                                            Expanded(
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.red,
                                                  foregroundColor: Colors.white,
                                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(8),
                                                  ),
                                                ),
                                                onPressed: () {
                                                  Get.back();
                                                },
                                                child: SizedBox(
                                                  width: double.infinity,
                                                  child: Center(
                                                      child: Text(
                                                    'No',
                                                    style: TextStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  )),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ).paddingSymmetric(horizontal: margin_15));
                              },
                              child: Container(
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_10), color: Colors.transparent, border: Border.all(color: colorGrey, width: width_1)),
                                child: Row(
                                  children: [
                                    AssetImageWidget(
                                      imageUrl: ic_stripe,
                                      imageHeight: height_40,
                                      imageWidth: height_40,
                                    ).marginSymmetric(horizontal: margin_20),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          TextView(
                                            text: '**** **** **** ${controller.cardList[index].last4}',
                                            textStyle: textStyleBodyMedium().copyWith(color: appColor, fontWeight: FontWeight.w600),
                                          ),
                                          TextView(
                                            text: keyExpires.tr + ' ${controller.cardList[index].expMonth}/${controller.cardList[index].expYear}',
                                            textStyle: textStyleBodyMedium().copyWith(color: appColor, fontWeight: FontWeight.normal),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 25,
                                      width: 25,
                                      margin: EdgeInsets.only(right: margin_25),
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(border: Border.all(color: Colors.white, width: 2), borderRadius: BorderRadius.circular(30)),
                                      child: controller.selectedIndex != index
                                          ? SizedBox()
                                          : Container(
                                              width: 20,
                                              height: 20,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(5),
                                                color: colorGreen,
                                              ),
                                            ),
                                    )
                                  ],
                                ).marginSymmetric(vertical: margin_10),
                              ).marginSymmetric(horizontal: margin_15),
                            );
                          }),
                          separatorBuilder: (BuildContext context, int index) {
                            return SizedBox(
                              height: height_10,
                            );
                          },
                        ),
                      ),
                controller.inStore == true
                    ? MaterialButtonWidget(
                        onPressed: () {
                          controller.hitAddBookingApi();
                        },
                        buttonRadius: radius_10,
                        buttonText: keyBookNow.tr,
                        buttonColor: colorAppColors,
                      ).marginSymmetric(horizontal: margin_15)
                    : controller.cardList.length == 0
                        ? SizedBox()
                        : controller.selectedCardId == null
                            ? SizedBox()
                            : MaterialButtonWidget(
                                onPressed: () {
                                  if (controller.selectedCardId == null) {
                                    showInSnackBar(message: 'Please Select Card');
                                  } else {
                                   // controller.paymentApi();
                                    controller.hitAddBookingApi();
                                  }
                                },
                                buttonRadius: radius_10,
                                buttonText: keyPayNow.tr,
                                buttonColor: colorAppColors,
                              ).marginSymmetric(horizontal: margin_15),
                SizedBox(height: height_10),
                MaterialButtonWidget(
                  onPressed: () async {
                    var data = await Get.toNamed(AppRoutes.addCardDetailsScreenRoute);
                    if (data != null) {
                      controller.getCardListApiCall();
                    }
                  },
                  buttonRadius: radius_10,
                  buttonColor: colorAppColors,
                  buttonText: keyAddCard.tr,
                ).marginSymmetric(horizontal: margin_15),
              ],
            ).marginSymmetric(vertical: margin_15),
          ),
        ],
      );
}
