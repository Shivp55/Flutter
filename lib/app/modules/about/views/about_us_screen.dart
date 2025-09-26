/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../export.dart';

class AboutUsScreen extends StatelessWidget {
  final controller = Get.put(AboutUsController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AboutUsController>(
      builder: (controller) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: Container(
            width: Get.width,
            height: Get.height,
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(
                      ic_background,
                    ))),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NewAppBar(
                    appBarTitleText: 'About App',
                  ),
                  tileList(context)
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  tileList(context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _listTileIconView(
              label: "Version",
              // leadingIcon: iconsDelete,
              description: "${controller.versionNumber}"),
          _listTileIconView(
            label: "Rate App",
            onSeeAllTap: () => _rateApp(context),
            description: "If you like us, Rate us",
          ),
          // _listTileIconView(
          //     label: "Share App",
          //     // leadingIcon: iconsDelete,
          //     onSeeAllTap: () async {
          //       final String appLink = 'https://play.google.com/store/apps/details?id=${controller.packageName}';
          //       final String message = 'Check out this app: $appLink';
          //       //await FlutterShare.share(title: 'Share App', linkUrl: appLink, text: message);
          //     },
          //     description: "If you like us, let other'splash-module know"),
          // _listTileIconView(
          //     label: "More Apps",
          //     onSeeAllTap: () async {
          //       await launchUrl(Uri.parse("https://play.google.com/store/apps/details?id=${controller.packageName}"));
          //     },
          //     description: "Check other'splash-module apps we have"),
          _listTileIconView(
            label: "Copyrights",
            description: "© 2016-2025 Platform you",
          ),
          _listTileIconView(
            label: "Server URL",
            description: baseUrl,
            onSeeAllTap: () async {
              final Uri url = Uri.parse(baseUrl);
              if (await canLaunchUrl(url)) {
                await launchUrl(url, mode: LaunchMode.externalApplication);
              } else {
                // Optional: handle error if URL can't be launched
                Get.snackbar('Error', 'Could not launch URL');
              }
            },
          ),
          _listTileIconView(
              label: "Logger",
              description: "Click to generate crash",
              onSeeAllTap: () {
                try {
                  throw Exception('Intentional crash triggered');
                } catch (e, str) {
                  crashReport(e, str);
                }
              }),
        ],
      ).marginOnly(top: margin_20);

  Widget _listTileIconView({label, leadingIcon, onSeeAllTap, icon, description}) => InkWell(
        onTap: onSeeAllTap ?? () {},
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    (leadingIcon != null)
                        ? AssetImageWidget(
                            imageUrl: leadingIcon,
                            imageFitType: BoxFit.cover,
                            imageHeight: height_25,
                          ).marginOnly(right: margin_12)
                        : SizedBox(),
                    (icon != null)
                        ? Icon(
                            icon,
                            color: Colors.yellow,
                            size: height_25,
                          ).marginOnly(right: margin_12)
                        : emptySizeBox(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: label ?? "",
                          textStyle: textStyleDisplayMedium().copyWith(
                            fontSize: font_15,
                            color: appColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextView(
                          text: description ?? "",
                          textStyle: textStyleDisplayMedium().copyWith(
                            fontSize: font_15,
                            color: appColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ).paddingSymmetric(vertical: margin_16, horizontal: margin_15),
            Divider(
              color: Colors.grey,
            ),
          ],
        ),
      );

  void _rateApp(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final hasRated = prefs.getBool('hasRated') ?? false;

    if (hasRated) {
      // Show alert if already rated
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Thank you!'),
          content: Text('You have already submitted a review.'),
          actions: [
            TextButton(
              child: Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            )
          ],
        ),
      );
    } else {
      final InAppReview inAppReview = InAppReview.instance;
      if (await inAppReview.isAvailable()) {
        await inAppReview.requestReview();
        // Assume review submitted (cannot confirm) and save flag
        await prefs.setBool('hasRated', true);
      }
    }
  }

}
