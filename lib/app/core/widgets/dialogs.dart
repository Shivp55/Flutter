import 'package:intl/intl.dart';
import 'package:platform20/app/service_provider_app/Home/controllers/home_controller_provider.dart';
import 'package:platform20/app/service_provider_app/Home/views/home_screen_provider.dart';
import 'package:platform20/app/service_provider_app/bottomNavBar/controllers/main_screen_controller_provider.dart';
import 'package:platform20/export.dart';

Widget _yesBtn({onTap, label}) {
  return MaterialButtonWidget(
    onPressed: onTap ?? () {},
    buttonText: label ?? '',
    buttonRadius: radius_10,
    textColor: Colors.white,
  );
}

Widget _noBtn() {
  return MaterialButtonWidget(
    onPressed: () {
      Get.back();
    },
    buttonRadius: radius_10,
    buttonText: stringCancel,
    textColor: Colors.white,
  );
}

appExpirationDialog() {
  return Get.dialog(
    AlertDialog(
      title: Container(
          height: height_150,
          width: Get.width,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(radius_10),
                topRight: Radius.circular(radius_10),
              )),
          child: AssetImageWidget(imageUrl: iconAlertGif, imageFitType: BoxFit.cover)),
      titlePadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      content: Container(
        padding: EdgeInsets.symmetric(
          horizontal: margin_10,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextView(
              text: stringDemoExpired,
              maxLine: 5,
              textAlign: TextAlign.center,
              textStyle: textStyleTitle(),
            ).marginOnly(
              bottom: height_10,
            ),
            TextView(
              text: stringAppDemoExpiredDesc,
              maxLine: 5,
              textAlign: TextAlign.center,
              textStyle: textStyleSubTitle(),
            ).marginOnly(bottom: height_10),
          ],
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius_10)),
    ),
    barrierColor: Colors.grey.shade300,
    barrierDismissible: false,
  );
}

underReviewDialog() {
  Future.delayed(Duration(seconds: 3)).then(
    (value) async {
      HomeController().hitLogoutApiCall(isShow: false);
    },
  );
  return Get.dialog(
    DoubleBackButtonWidget(
      child: AlertDialog(
        title: Container(
          height: height_150,
          width: Get.width,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(radius_10),
                topRight: Radius.circular(radius_10),
              )),
          child: AssetImageWidget(imageUrl: iconUnderReview, imageFitType: BoxFit.cover),
        ),
        titlePadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        content: TextView(
          text: keyYourProfileUnderReview.tr,
          maxLine: 5,
          textAlign: TextAlign.center,
          textStyle: textStyleTitle().copyWith(
            fontSize: font_18,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius_10)),
      ),
    ),
    barrierColor: Colors.grey.shade300,
    barrierDismissible: false,
  );
}

clearNotificationDialog({onTap}) {
  return Get.dialog(
    Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        height: Get.height,
        width: Get.width,
        color: Colors.white10,
        alignment: Alignment.center,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: margin_40),
          decoration: BoxDecoration(
              color: colorGrey,
              boxShadow: [BoxShadow(color: colorGrey, blurRadius: 4)],
              border: Border.all(color: colorGrey, width: width_4),
              borderRadius: BorderRadius.circular(margin_10)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              getInkWell(
                onTap: () {
                  Get.back();
                },
                child: Align(
                    alignment: Alignment.topRight,
                    child: Icon(
                      Icons.close,
                      size: 20,
                      color: Colors.black,
                    )),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: margin_40),
                decoration: BoxDecoration(
                    color: colorGrey,
                    boxShadow: [BoxShadow(color: colorGrey, blurRadius: 4)],
                    border: Border.all(color: colorGrey, width: width_4),
                    borderRadius: BorderRadius.circular(margin_10)),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    TextView(
                      text: keyClearNotifications.tr,
                      textStyle: textStyleTitle().copyWith(fontFamily: FontFamily.publicSans, color: appColor),
                      maxLine: 5,
                      textAlign: TextAlign.center,
                    ).marginOnly(bottom: height_10),
                    Row(
                      children: [
                        Expanded(child: _yesBtn(onTap: onTap ?? () {}, label: keyClear.tr).marginOnly(right: width_10)),
                        Expanded(child: _noBtn().marginOnly(left: width_10)),
                      ],
                    ).marginOnly(bottom: margin_15),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
    barrierDismissible: false,
  );
}

SubscriptionPlanDialog() {
  return AlertDialog(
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
          const SizedBox(height: 5),
          Text(
            'Starting On ${DateFormat('dd MMM yyyy').format(DateTime.now().add(Duration(days: 60)))}',
            style: TextStyle(
              fontSize: font_14,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
          const Divider(color: Colors.grey),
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
          const Divider(color: Colors.grey),

          Text(
            'Account : ${Get.find<MainScreenControllerProvider>().userDetailDataModel.value.email ??""}',
            style: TextStyle(
              fontSize: font_12,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.start,
          ),
          MaterialButtonWidget(
            onPressed: () {
              Get.back();
              Get.toNamed(AppRoutes.subscription);
            },
            buttonRadius: radius_10,
            buttonColor: colorGreen,
            buttonText: "Subscribe",
            textColor: Colors.white,
            padding: height_12,
          ).paddingOnly(top: margin_15),
          MaterialButtonWidget(
            onPressed: () {
              Get.back();
            },
            buttonRadius: radius_10,
            buttonColor: colorGreen,
            buttonText: "Remind me later",
            textColor: Colors.white,
            padding: height_12,
          ).paddingOnly(top: margin_10),
        ],
      ),
    ),
  );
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

