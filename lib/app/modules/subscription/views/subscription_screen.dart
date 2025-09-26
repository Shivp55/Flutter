/*
 * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:intl/intl.dart';

import '../../../../../export.dart';

import '../../../core/widgets/new_app_bar.dart';
import '../controllers/iap_controller.dart';
import '../controllers/subscription_controller.dart';

class SubscriptionScreen extends GetView<SubscriptionController> {
  final iapcontroller = Get.put(InAppPurchaseController());
  final controller = Get.put(SubscriptionController());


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
          child: _body()),
    );
  }

  _body() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NewAppBar(
            centerTitle: true,
            onTap: () {
              Get.back(result: true);
            },
            appBarTitleText: "Subscription",
          ),
          SizedBox(height: height_10),
          TextView(
              textAlign: TextAlign.start,
              text: "Enjoy your free trial safely!",
              textStyle: textStyleBody1().copyWith(
                fontSize: font_17,
                fontWeight: FontWeight.w600,
              )).paddingOnly(left: margin_5),
          _trial(
              icon: iconUnLock,
              title: "60-Day Free Trial",
              subtitle:
                  "Start your free trial today with full access to all features."),
          SizedBox(height: height_10),
          _trial(
              icon: iconUnLock,
              title: "60 Days of Continuous Access",
              subtitle: " Enjoy unlimited use for 60 days at no cost."),
          SizedBox(height: height_10),
          _trial(
              icon: iconLock,
              title: "60-Day",
              subtitle:
                  "Receive a reminder before your trial ends.Monthly Subscription"),
          const Divider(
            color: Colors.white38,
          ).paddingOnly(top: margin_20, bottom: margin_20),
          Obx(() => iapcontroller.isUserCheckLoading.value ?
            Center(child: CircularProgressIndicator(color: appColor)):

              iapcontroller.isActive.value ? MaterialButtonWidget(
                onPressed: () {},
                buttonRadius: radius_10,
                buttonColor: colorGreen,
                buttonText: "Already Subscribed",
                textColor: Colors.white,
                padding: height_12,
              ).paddingOnly(bottom: margin_30)
           : Column(
                children: [
                  TextView(
                    textAlign: TextAlign.center,
                    text:
                        "After the trial, continue enjoying all features for £10 per month",
                    textStyle: textStyleBody1().copyWith(
                        fontSize: font_14, fontWeight: FontWeight.w600),
                    maxLine: 3,
                  ).paddingOnly(left: margin_30, right: margin_30),
                  Container(
                    padding: EdgeInsets.all(margin_15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radius_10),
                      color: Colors.white38,
                    ),
                    width: Get.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Join the Platform You App – Free for Clients!",
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Finding the right service provider has never been easier! As a client, you can connect with skilled professionals across 18 industries—anytime, anywhere.",
                          style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "What You Get for Free:",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        _FeatureItem(
                            "Global Access – Search for freelancers locally or in different countries."),
                        _FeatureItem(
                            "Browse & Search – Explore a wide range of professionals, from hairdressers to handymen."),
                        _FeatureItem(
                            "Direct Booking – Schedule appointments instantly with no hidden fees."),
                        _FeatureItem(
                            "Ratings & Reviews – See real feedback from other clients to make informed choices."),
                        _FeatureItem(
                            "No commission - You only have to pay the monthly subscription fee to the platform."),
                      ],
                    ),
                  ).paddingOnly(top: margin_30, bottom: margin_20),
                  MaterialButtonWidget(
                    onPressed: () async {
                      showSubscriptionDialog();
                      await iapcontroller.loadProducts();
                    },
                    buttonRadius: radius_10,
                    buttonColor: colorGreen,
                    buttonText: "Start My Free Trial Now",
                    textColor: Colors.white,
                    padding: height_12,
                  ).paddingOnly(bottom: margin_10),
                  MaterialButtonWidget(
                    onPressed: ()  {
                      print(
                          "is Active user : iapcontroller ${iapcontroller.signUpResModel.value.detail?.activePlan}");
                      iapcontroller.listenToPurchaseStream(isRestore: true);
                    },
                    buttonRadius: radius_10,
                    buttonColor: colorGreen,
                    buttonText: "Restore Subscription",
                    textColor: Colors.white,
                    padding: height_12,
                  ).paddingOnly(bottom: margin_30)
                ],
              )

          )
        ],
      ).paddingOnly(left: margin_10, right: margin_10),
    );
  }

  void showSubscriptionDialog() {
    Get.dialog(
      newDialog(),
      barrierDismissible: false,
    ).then((e) {
      iapcontroller.isLoading.value = false;
    });
  }

  newDialog() {
    return Column(
      children: [
        SizedBox(height: height_100),
        Center(
          child: Stack(
            clipBehavior: Clip.none, // Allow overflow
            children: [
              AlertDialog(
                backgroundColor: colorGreyInside,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: Get.width,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white54,
                        borderRadius: BorderRadius.circular(radius_10),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            '60 Days Free Trial',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Starting Today',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                content: Container(
                  decoration: BoxDecoration(
                    color: Colors.white54,
                    borderRadius: BorderRadius.circular(radius_10),
                  ),
                  padding: EdgeInsets.all(margin_10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '£10 per month',
                        style: TextStyle(
                          fontSize: font_20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Starting On ${DateFormat('dd MMM yyyy').format(DateTime.now().add(Duration(days: 60)))}',
                        style: TextStyle(
                          fontSize: font_14,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      Divider(color: Colors.grey),
                      _FeatureItem(
                          "Global Access – Search for freelancers locally or in different countries."),
                      _FeatureItem(
                          "Browse & Search – Explore a wide range of professionals, from hairdressers to handymen."),
                      _FeatureItem(
                          "Direct Booking – Schedule appointments instantly with no hidden fees."),
                      _FeatureItem(
                          "Ratings & Reviews – See real feedback from other clients to make informed choices."),
                      _FeatureItem(
                          "No commission - You only have to pay the monthly subscription fee to the platform."),
                      Divider(color: Colors.grey),
                      Text(
                        'Account :  ${iapcontroller.signUpResModel.value.detail?.email}',
                        style: TextStyle(
                          fontSize: font_12,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      Obx(() {
                        return iapcontroller.isLoading.value
                            ? const CircularProgressIndicator(color: appColor)
                            : MaterialButtonWidget(
                                onPressed: () {
                                  if (/*iapcontroller.signUpResModel.value.detail
                                              ?.activePlan ==
                                          true ||*/
                                      iapcontroller.isActive.value) {
                                    Get.back();
                                    toast("Already Subscribed");
                                  } else {
                                    if (Platform.isIOS) {
                                      print('check ios subscription');
                                      if (iapcontroller.products.isNotEmpty) {
                                        print('product not empty');
                                        iapcontroller.isLoading.value = true;
                                        iapcontroller.buyProduct(
                                            iapcontroller.products.first);
                                      } else {
                                        Get.snackbar("Error",
                                            "Product not available. Please try again later.");
                                      }
                                    }
                                  }
                                },
                                buttonRadius: radius_10,
                                buttonColor: colorGreen,
                                buttonText: "Purchase Plan!",
                                textColor: Colors.white,
                                padding: height_12,
                              ).paddingOnly(top: margin_30);
                      }),
                    ],
                  ),
                ),
              ),

              // ❌ Cross icon ABOVE the top-right corner
              Obx(() => iapcontroller.isLoading.value
                  ? emptySizeBox()
                  : Positioned(
                      top: 0,
                      right: 15,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(Icons.close, color: Colors.grey.shade700),
                          onPressed: () {
                            Get.offAllNamed(AppRoutes.mainScreenProvider,
                                arguments: {'fromLogin': false});
                          },
                        ),
                      ),
                    )),
            ],
          ),
        ),
      ],
    );
  }

  _trial({title, subtitle, icon}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AssetImageWidget(
          imageUrl: icon,
          imageHeight: height_20,
          imageWidth: height_20,
          color: colorAppColors2,
        ),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                      text: title,
                      textAlign: TextAlign.start,
                      textStyle: textStyleBody1().copyWith(
                          fontSize: font_14, fontWeight: FontWeight.w600))
                  .paddingOnly(bottom: margin_5),
              TextView(
                  maxLine: 3,
                  text: subtitle,
                  textAlign: TextAlign.start,
                  textStyle: textStyleBody1().copyWith(fontSize: font_12)),
            ],
          ).paddingOnly(left: margin_15),
        )
      ],
    ).paddingOnly(top: margin_20);
  }

  Widget _FeatureItem(String featureText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("✅ "),
        Flexible(
            child: Text(
          featureText,
          maxLines: 3,
          style: TextStyle(fontSize: 10),
        )),
      ],
    );
  }
}
