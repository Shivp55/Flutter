/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';

class ChooseRoleScreen extends GetView<ChooseRoleController> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (value) {
        onWillPop();
      },
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: _continueButton(),
        backgroundColor: Colors.black,
        body: _bodyWidget(),
      ),
    );
  }

  Widget _bodyWidget() => Stack(
        children: [
          AssetImageWidget(
            imageUrl: 'assets/icons/backImagee.png',
            imageWidth: Get.height,
            imageFitType: BoxFit.fill,
            imageHeight: Get.height,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _chooseLanguage(),
              TextView(
                      text: 'Which role would you like me to\ntake?',
                      textStyle:
                      textStyleBody1().copyWith(
                          fontFamily: FontFamily.publicSans,
                          color: Colors.white,
                          fontSize: font_14,
                          fontWeight: FontWeight.w400))
                  .paddingOnly(top: margin_10),
              _selectLangSection(),
            ],
          ).marginOnly(top: margin_20),
        ],
      );

  _chooseLanguage() {
    return Center(
      child: TextView(
        text: keyChooseRole.tr,
        textStyle: textStyleBodyLarge().copyWith(
          fontWeight: FontWeight.w600,
          fontSize: font_24,
        fontFamily: FontFamily.publicSans,
          color: Colors.white,
        ),
      ),
    ).marginOnly(top: margin_40);
  }

  _selectLangSection() => ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(horizontal: margin_50),
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index) {
          ChooseRoleModel role = controller.roleList[index];
          return InkWell(
            splashColor: Colors.transparent,
            onTap: () {
              controller.selectedIndex.value = index;
            },
            child: Obx(() => Container(
                  padding: EdgeInsets.all(margin_15),
                  margin: EdgeInsets.symmetric(
                      vertical: margin_8, horizontal: margin_5),
                  width: Get.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius_10),
                    color: controller.selectedIndex.value == index
                        ? colorAppColors
                        : Color(0xff333333),
                    border: Border.all(
                      color: controller.selectedIndex.value == index
                          ? colorAppColors
                          : Colors.grey.shade400,
                      width: width_1,
                    ),
                  ),
                  child:Center(
                        child: TextView(
                          text: role.roleTitle,
                          textStyle: textStyleBodyMedium().copyWith(
                            fontWeight: FontWeight.w600,
                            fontFamily: 'PublicSans',
                            fontSize: font_18,
                            color: Colors.white
                               ,
                          ),

                      )),
                )),
          );
        },
        itemCount: controller.roleList.length,
      ).marginOnly(top: Get.height * 0.17);

  _continueButton() {
    return MaterialButtonWidget(
      buttonRadius: radius_10,
      buttonColor: colorAppColors,
      buttonText: keyContinue.tr,
      padding: 15,
      textColor: Colors.white,
      onPressed: () {
        controller.applyRole();
      },
    ).paddingSymmetric(vertical: margin_10, horizontal: margin_30);
  }
}
