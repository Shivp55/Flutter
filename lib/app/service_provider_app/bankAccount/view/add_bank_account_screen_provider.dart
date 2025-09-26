import '../../../../export.dart';
import '../../../core/widgets/new_app_bar.dart';
import '../../../modules/web-view/web_view_widget.dart';
import '../controller/add_bank_account_controller_provider.dart';

class AddBankAccountScreenProvider extends GetView<AddBankAccountControllerProvider> {
  final controller = Get.put(AddBankAccountControllerProvider());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: Get.width,
        height: Get.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(ic_background),
          ),
        ),
        child: Column(
          children: [
            Obx(
              () => controller.bankServiceList.length!=0
                  ? NewAppBar(
                      centerTitle: true,
                      appBarTitleWidget: TextView(
                        text: 'Manage Bank Account'.tr,
                        textAlign: TextAlign.center,
                        textStyle: TextStyle(
                          fontSize: font_17,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'PublicSans',
                          color: appColor,
                        ),
                      ).marginOnly(top: margin_10),
                      isBackIcon: true,
                      actionWidget: GestureDetector(
                        onTap: () {
                          Get.to(() => const CustomWebViewWidget(
                                launchUrl:
                                    'https://connect.stripe.com/oauth/authorize?response_type=code&client_id=ca_S1ExvK3yQFk9qdbk6bi8Htn7HyBueDt3&scope=read_write',
                                appBarTitle: 'Add Bank Account',
                                //'https://connect.stripe.com/oauth/authorize?response_type=code&client_id=ca_RlTE2zwopzsif5UlecxTTPKPpvSUf9U1&scope=read_write'
                              ));
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: appColor,
                          ),
                          child: Icon(
                            Icons.add,
                            color: Colors.white,
                            size: font_24,
                          ),
                        ).marginOnly(right: margin_10, top: margin_10),
                      ),
                    )
                  : const SizedBox(),
            ),
            Expanded(
              child: Obx(
                () => controller.bankServiceList.length==0
                    ?const CustomWebViewWidget(
                  launchUrl:
                  'https://connect.stripe.com/oauth/authorize?response_type=code&client_id=ca_S1ExvK3yQFk9qdbk6bi8Htn7HyBueDt3&scope=read_write',
                  appBarTitle: 'Add Bank Account',
                  //'https://connect.stripe.com/oauth/authorize?response_type=code&client_id=ca_RlTE2zwopzsif5UlecxTTPKPpvSUf9U1&scope=read_write'
                )
                    : ListView.separated(
                        padding: EdgeInsets.only(
                          left: margin_15,
                          right: margin_15,
                          bottom: height_150,
                          top: margin_15,
                        ),
                        itemCount: controller.bankServiceList.length??0,
                        itemBuilder: (context, index) {
                          var bankAccount = controller.bankServiceList[index];
                          return customWidget(bankDetails: bankAccount, index: index);
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return SizedBox(height: height_15);
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  customWidget({required dynamic bankDetails, required int index}) {
    return GestureDetector(
      onTap: () {
        controller.hitSetAccount(bankDetails.accountNo);
        controller.update();
      },
      child: Container(
        width: Get.width,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: colorGrey),
          borderRadius: BorderRadius.circular(radius_10),
        ),
        child: Row(
          children: [
            // Image
            NetworkImageWidget(
              imageurl: 'assets/icons/bankAccount.png' ?? '',
              // Handle null case
              imageWidth: height_60,
              radiusAll: radius_10,
              imageHeight: height_60,
            ).paddingOnly(left: margin_10, right: margin_10),

            // Column for account details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: bankDetails.accHolderName ?? '',
                    maxLine: 1,
                    textAlign: TextAlign.start,
                    textStyle: textStyleBody1().copyWith(
                      color: appColor,
                      fontSize: font_14,
                      fontWeight: FontWeight.w600,
                    ),
                  ).paddingOnly(left: margin_10, top: margin_10),

                  TextView(
                    text: bankDetails.accountNo ?? '',
                    maxLine: 1,
                    textAlign: TextAlign.start,
                    textStyle: textStyleBody1().copyWith(
                      color: appColor.withOpacity(0.6),
                      fontSize: font_12,
                      fontWeight: FontWeight.w400,
                    ),
                  ).paddingOnly(left: margin_10, bottom: margin_10),
                  if( bankDetails.typeId == 1)...[
                    TextView(
                      text: 'Default',
                      maxLine: 1,
                      textAlign: TextAlign.start,
                      textStyle: textStyleBody1().copyWith(
                        color: colorAppColors,
                        fontSize: font_14,
                        fontWeight: FontWeight.w400,
                      ),
                    ).paddingOnly(left: margin_10, bottom: margin_10)
                  ]
                ],
              ),
            ),

            Column(
              children: [
                Radio<bool>(
                  activeColor:colorAppColors,
                  value: bankDetails.typeId == 1 ? false : true,
                  groupValue:  controller.selectedBankAccount[index] ?? false,
                  onChanged: (bool? value) {
                    controller.hitSetAccount(bankDetails.accountNo);
                    controller.update();
                  },
                ),
                GestureDetector(
                  onTap: () {
                    Get.defaultDialog(
                      backgroundColor:colorGrey,
                      title: '',
                      content: Column(
                        children: [
                          Text(
                            'Delete Bank Account'.tr,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          Text(
                            'Are you sure you want to delete this bank account?'.tr,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ).paddingOnly(left: 10, bottom: 10, top: 0, right: 10),
                      actions: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment
                              .spaceEvenly, // Distribute space evenly
                          children: [
                            MaterialButtonWidget(
                              padding2: EdgeInsets.all(margin_13),
                              elevation: 0.0,
                              onPressed: () {
                                Get.back();
                                controller.hitAccountDeleteApi(bankDetails.accountNo);
                                controller.update();
                              },
                              buttonRadius: radius_5,
                              textColor: Colors.white,
                              buttonColor: appColor,
                              borderColor: appColor,
                              buttonText: keyYes.tr,
                            ),
                            SizedBox(height: margin_15),
                            MaterialButtonWidget(
                              padding2: EdgeInsets.all(margin_13),
                              elevation: 0.0,
                              onPressed: () {
                                Get.back();
                              },
                              buttonRadius: radius_5,
                              textColor: Colors.white,
                              buttonColor: appColor,
                              borderColor: appColor,
                              buttonText: keyNo.tr,
                            ),
                          ],
                        ).paddingOnly(left: 10, right: 10, top: 10, bottom: 20),
                      ],
                    );
                  },
                  child: const Icon(Icons.delete),
                ),
              ],
            ),
          ],
        ).paddingOnly(left: margin_10, top: margin_10, bottom: margin_10),
      ),
    );
  }
}
