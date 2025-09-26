import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/authentication/controllers/provider_profile_view_controller.dart';
import 'package:platform20/export.dart';

import '../../../core/widgets/custom_web_view.dart';
import '../../../service_provider_app/bankAccount/controller/add_bank_account_controller_provider.dart';
import '../../web-view/web_view_widget.dart';

class ProviderProfileViewScreen extends GetView<ProviderProfileViewController> {
  final controller = Get.put(ProviderProfileViewController());

  @override
  Widget build(BuildContext context) {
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
      child: _bodyView(),
    ));
  }

  _bodyView() {
    return Column(

      children: [
        NewAppBar(
          isBackIcon: false,
          centerTitle: true,
          appBarTitleText: keyProfile.tr,
          // onTap: () {
          //   Get.back();
          // }
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: margin_15),
          padding: EdgeInsets.symmetric(
              horizontal: margin_15, vertical: margin_12),
          width: Get.width,
          decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(radius_10)),
          child: Row(
            children: [
              NetworkImageWidget(
                imageWidth: height_55,
                imageHeight: height_55,
                radiusAll: radius_50,
                imageurl: controller.createdByProfileImage.value ?? '',
              ).paddingOnly(right: margin_15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: controller.createdByName.value ??
                          'Mrs Marria Jade Dummy',
                      textStyle: textStyleBodyMedium()
                          .copyWith(color: appColor, fontSize: font_15),
                    ).paddingOnly(bottom: margin_2),
                    TextView(
                      text: controller.createdByEmail.value ?? 'Dummy',
                      textStyle: textStyleBodyMedium()
                          .copyWith(color: appColor, fontSize: font_15),
                    ).paddingOnly(bottom: margin_2),
                  ],
                ),
              ),
              //if (Get.isRegistered<SeeAllController>() == true) {
              //         Get.find<SeeAllController>().onReady();
              //       }
              GestureDetector(
                onTap: () {
                  if (Get.isRegistered<ProfileController>() == true) {
                    Get.find<ProfileController>().onReady();
                    Get.toNamed(AppRoutes.profileSetupProvider,
                        arguments: {'argFromProfileSetup': true});
                  } else {
                    Get.toNamed(AppRoutes.profileSetupProvider,
                        arguments: {'argFromProfileSetup': true});
                  }
                },
                child: AssetImageWidget(
                  imageUrl: iconEditss,
                  imageHeight: height_30,
                  imageWidth: height_30,
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(color: Colors.transparent, width: width_1),
            borderRadius: BorderRadius.circular(radius_5),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  tabs(title: 'About', index: 0),
                  tabs(title: 'Bank Details', index: 1),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              Obx(() => controller.selectedTab.value == 0
                  ? Container(
                child: _firstIndex(),
              )
                  : Container(
                child: _secondIndex(),
              )),



            ],
          ),
        ).marginSymmetric(horizontal: margin_15),
        Spacer(),
        Obx((){
          return Column(
            children: [

              if(controller.selectedTab.value == 1 &&  controller.accountHolderName.value.isEmpty)...[
                MaterialButtonWidget(
                  padding2: EdgeInsets.all(margin_13),
                  elevation: 0.0,
                  onPressed: () {
                    Get.to(() => const CustomWebViewWidget(
                      launchUrl:
                      'https://connect.stripe.com/oauth/authorize?response_type=code&client_id=ca_S1ExvK3yQFk9qdbk6bi8Htn7HyBueDt3&scope=read_write',
                      appBarTitle: 'Add Bank Account',
                    ));
                  },
                  buttonRadius: radius_5,
                  textColor: Colors.white,
                  buttonColor: appColor,
                  borderColor: appColor,
                  buttonText: 'Add Bank Account',
                ).paddingSymmetric(horizontal: 75,vertical: 10),
              ],

              MaterialButtonWidget(
                padding2: EdgeInsets.all(margin_13),
                elevation: 0.0,
                onPressed: () {
                  Get.dialog(AlertDialogWidget(
                    title: keyLogout.tr,
                    descrption: keyLogoutDesc.tr,
                    voidCallback: (data) {},
                    recordId: 0,
                    action: keyLogout.tr,
                  ));
                },
                buttonRadius: radius_5,
                textColor: Colors.white,
                buttonColor: appColor,
                borderColor: appColor,
                buttonText: 'Logout',
              ).paddingSymmetric(horizontal: 75,vertical: 10),
            ],
          );
        })



      ],
    );
  }


  tabs({title, index}) {
    return Expanded(
      child: Obx(
        () => GestureDetector(
          onTap: () {
            controller.selectedTab.value = index;
            controller.page = 0;
            if (index == 1) {
              controller.hitTransactionAccountListApi();
            } else if (index == 0) {
              controller.getProfileData();
            }
            // controllers.paginateItemsList();
            // controllers.hitBookingListApi(type: index == 0 ? '2' : '3');
          },
          child: Container(
            height: height_35,
            decoration: BoxDecoration(
              color:
                  controller.selectedTab.value == index ? colorGreen : appColor,
              border: Border.all(color: Colors.transparent),
            ),
            child: Center(
              child: TextView(
                text: title,
                textStyle: textStyleBodyMedium().copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: font_14,
                  fontFamily: FontFamily.publicSans,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


  _firstIndex() {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          textAlign: TextAlign.start,

          text:
          controller.bio.value,  textStyle: textStyleBody1().copyWith(fontSize: font_14),
        ),
        const Divider(
          color: Colors.white60,
        ).paddingOnly(bottom: margin_10),
        TextView(
          textAlign: TextAlign.start,
          text: "Contact Information",
          textStyle: textStyleBody1()
              .copyWith(fontSize: font_16, fontWeight: FontWeight.w600),
        ),
        Obx(
          () => _tileView(
              title: "Email address",
              description: controller.createdByEmail.value,
              imageUrl: 'assets/icons/email.png'),
        ),
        Obx(
          () => _tileView(
              title: "Phone Number",
              description: controller.createdByContact.value,
              imageUrl: 'assets/icons/phone.png'),
        ),
        Obx(
          () => _tileView(
              title: "Address",
              description: controller.createAddress.value,
              imageUrl: 'assets/icons/ic_location@3x.png'),
        ),
        (controller.createdByWebLink.value == "" &&
                controller.createdByWebLink.value.isNotEmpty &&
                controller.createdByFreshaLink.value == "" &&
                controller.createdByFreshaLink.value.isNotEmpty &&
                controller.createdByGoogleLink.value == "" &&
                controller.createdByGoogleLink.value.isNotEmpty &&
                controller.createdByInstaLink.value == "" &&
                controller.createdByInstaLink.value.isNotEmpty &&
                controller.createdByFacebookLink.value == "" &&
                controller.createdByFacebookLink.value.isNotEmpty &&
                controller.createdByLinkedIn.value == "" &&
                controller.createdByLinkedIn.value.isNotEmpty)
            ? TextView(
                textAlign: TextAlign.start,
                text: "Social Media Links",
                textStyle: textStyleBody1()
                    .copyWith(fontSize: font_16, fontWeight: FontWeight.w600),
              ).paddingOnly(top: margin_10, bottom: margin_15)
            : const SizedBox(),


        Obx(() => controller.createdByWebLink.value == "" &&
                controller.createdByWebLink.value.isNotEmpty
            ? _mediaLinks(
                title: "Website",
                description: controller.createdByWebLink.value)
            : SizedBox()),
        Obx(() => controller.createdByFreshaLink.value == "" &&
                controller.createdByFreshaLink.value.isNotEmpty
            ? _mediaLinks(
                title: "Online Booking",
                description: controller.createdByFreshaLink.value)
            : SizedBox()),
        Obx(() => controller.createdByGoogleLink.value == "" &&
                controller.createdByGoogleLink.value.isNotEmpty
            ? _mediaLinks(
                title: "GMB", description: controller.createdByGoogleLink.value)
            : SizedBox()),
        Obx(() => controller.createdByInstaLink.value == "" &&
                controller.createdByInstaLink.value.isNotEmpty
            ? _mediaLinks(
                title: "Instagram",
                description: controller.createdByInstaLink.value)
            : SizedBox()),
        Obx(() => controller.createdByFacebookLink.value == "" &&
                controller.createdByFacebookLink.value.isNotEmpty
            ? _mediaLinks(
                title: "Facebook",
                description: controller.createdByFacebookLink.value)
            : SizedBox()),
        Obx(() => controller.createdByLinkedIn.value == "" &&
                controller.createdByLinkedIn.value.isNotEmpty
            ? _mediaLinks(
                title: "Linkedin",
                description: controller.createdByLinkedIn.value)
            : SizedBox()),
        SizedBox(
          height: 50,
        ),

        Obx(() => controller.createdByWebLink.value == "" && controller.createdByWebLink.value.isNotEmpty ? _mediaLinks(title: "Website", description:controller.createdByWebLink.value):SizedBox()),
        Obx(() =>  controller.createdByFreshaLink.value == "" && controller.createdByFreshaLink.value.isNotEmpty ?_mediaLinks(title: "Online Booking", description: controller.createdByFreshaLink.value):SizedBox()),
        Obx(() => controller.createdByGoogleLink.value == "" && controller.createdByGoogleLink.value.isNotEmpty ?_mediaLinks(title: "GMB", description: controller.createdByGoogleLink.value):SizedBox()),
        Obx(() =>  controller.createdByInstaLink.value == "" && controller.createdByInstaLink.value.isNotEmpty ?_mediaLinks(title: "Instagram", description: controller.createdByInstaLink.value):SizedBox()),
        Obx(() => controller.createdByFacebookLink.value == "" && controller.createdByFacebookLink.value.isNotEmpty ?_mediaLinks(title: "Facebook", description: controller.createdByFacebookLink.value):SizedBox()),
        Obx(() => controller.createdByLinkedIn.value == "" && controller.createdByLinkedIn.value.isNotEmpty ?_mediaLinks(title: "Linkedin", description:controller.createdByLinkedIn.value):SizedBox()),
        SizedBox(height: 50,),
      ],
    );
  }

  _secondIndex() {
    return
      controller.accountHolderName.value.isNotEmpty
          ?
      Column(
        children: [
          Obx(
                () => _bankDetails(
              title: "Account Holder Name",
              description: controller.accountHolderName.value,
              imageUrl: 'assets/icons/bankAccount.png',
            ),
          ),
          Obx(
                () => _bankDetails(
              title: "Account Number",
              description: controller.accountNumber.value,
              imageUrl: 'assets/icons/transactions.png',
            ),
          ),
          Obx(
                () => _bankDetails(
              title: "IBAN Number",
              description: controller.ibanNumber.value,
              imageUrl: 'assets/icons/document.png',
            ),
          ),
        ],
      ):Column(children: [
        Text("No Bank Account Found")
      ],);
  }

  _tileView({title, description, disableDivider = false, imageUrl}) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 5,
              child: Row(
                children: [
                  AssetImageWidget(
                    imageUrl: imageUrl ?? "",
                    imageHeight: height_20,
                    imageWidth: height_20,
                    color: colorAppColors,
                  ).paddingOnly(right: margin_10),
                  TextView(
                    textAlign: TextAlign.start,
                    text: title.toString() ?? '',
                    textStyle: textStyleBodyMedium().copyWith(
                      color: appColor,
                      fontSize: font_14,
                    ),
                  ),
                ],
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
              child: TextView(
                maxLine: 1,
                textAlign: TextAlign.start,
                text: description.toString() ?? 'N/A',
                textStyle: textStyleBodyMedium().copyWith(
                  color: description.toString().contains('http')
                      ? Colors.blueAccent
                      : appColor,
                  fontSize: font_14,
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
    );
  }

  _mediaLinks({title, description, disableDivider = false, imageUrl}) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 5,
              child: TextView(
                textAlign: TextAlign.start,
                text: title.toString() ?? '',
                textStyle: textStyleBodyMedium().copyWith(
                  color: appColor,
                  fontSize: font_14,
                ),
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
                  maxLine: 1,
                  textAlign: TextAlign.start,
                  text: description.toString() ?? 'N/A',
                  textStyle: textStyleBodyMedium().copyWith(
                    color: description.toString().contains('http')
                        ? Colors.blueAccent
                        : appColor,
                    fontSize: font_14,
                  ),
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
    );
  }

  _bankDetails({title, description, disableDivider = false, imageUrl}) {
    return Column(
      children: [
        Row(
          children: [
            AssetImageWidget(
              imageUrl: imageUrl ?? "",
              imageHeight: height_20,
              imageWidth: height_20,
              color:colorAppColors ,
            ).paddingOnly(right: margin_10),
            Expanded(
              flex: 5,
              child: TextView(
                textAlign: TextAlign.start,
                text: title.toString() ?? '',
                textStyle: textStyleBodyMedium().copyWith(
                  color: appColor,
                  fontSize: font_14,
                ),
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
              child: TextView(
                maxLine: 2,
                textAlign: TextAlign.end,
                text: description.toString() ?? 'N/A',
                textStyle: textStyleBodyMedium().copyWith(
                  color: description.toString().contains('http')
                      ? Colors.blueAccent
                      : appColor,
                  fontSize: font_14,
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
    );
  }

  void launchURL(url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      print('Could not launch $url');
    }
  }

  _views() {
    return GetBuilder<ProviderProfileViewController>(
        init: controller,
        builder: (controller) {
          return Column(
            children: [
              SizedBox(
                height: height_10,
              ),
              _tileView(
                title: keyEmailAddress.tr,
                description: controller.createdByEmail ?? "",
              ),
              _tileView(
                title: keyPhoneNumber.tr,
                description: controller.createdByContact == ''
                    ? 'N/A'
                    : "${controller.createdByCountryCode.toString()} " +
                        (controller.createdByContact.toString() ?? '') +
                        " ",
              ),
              controller.createdByAddress == ''
                  ? emptySizeBox()
                  : _tileView(
                      title: keyAddress.tr,
                      description: controller.createdByAddress ?? "",
                    ),
              _tileView(
                  title: keyBio.tr,
                  description: controller.createdByBio == ''
                      ? 'N/A'
                      : controller.createdByBio.toString() ?? ''),
              _tileView(
                  title: keyFreshaLink.tr,
                  description: controller.createdByFreshaLink == ''
                      ? 'N/A'
                      : controller.createdByFreshaLink.toString() ?? ''),
              _tileView(
                  title: keyWebLink.tr,
                  description: controller.createdByWebLink == ''
                      ? 'N/A'
                      : controller.createdByWebLink.toString() ?? ''),
              _tileView(
                  title: keyGoogleLink.tr,
                  description: controller.createdByGoogleLink == ''
                      ? 'N/A'
                      : controller.createdByGoogleLink.toString() ?? ''),
              _tileView(
                  title: keyInstagram.tr,
                  description: controller.createdByInstaLink == ''
                      ? 'N/A'
                      : controller.createdByInstaLink.toString() ?? ''),
              _tileView(
                  title: keyFacebook.tr,
                  description: controller.createdByFacebookLink == ''
                      ? 'N/A'
                      : controller.createdByFacebookLink.toString() ?? ''),
              _tileView(
                  title: keyLinkedIn.tr,
                  description: controller.createdByLinkedIn == ''
                      ? 'N/A'
                      : controller.createdByLinkedIn.toString() ?? '',
                  disableDivider: true),
            ],
          ).paddingOnly(bottom: margin_15);
        });
  }
}
