import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:platform20/app/modules/wallet/controller/wallet_controller.dart';
import 'package:platform20/export.dart';

import '../../../core/widgets/new_app_bar.dart';
import '../../../service_provider_app/bankAccount/controller/add_bank_account_controller_provider.dart';
import '../model/wallet_details_model.dart';

class WalletScreen extends GetView<WalletController> {
  final controller = Get.put(WalletController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: _body(),
    );
  }

  _body() {
    return Container(
      width: Get.width,
      height: Get.height,
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(ic_background),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NewAppBar(
            bgColor: Colors.black,
            appBarTitleText: "Wallet",
            isBackIcon: false,
            centerTitle: true,
          ),
          Container(
            padding: EdgeInsets.all(margin_15),
            width: Get.width,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(radius_10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: "Wallet Balance",
                          textStyle: textStyleBody1().copyWith(
                            fontSize: font_16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextView(
                          text: controller.walletDetailsModel.value.detail?.balance.toString() ??' ',
                          textStyle: textStyleBody1().copyWith(
                            fontSize: font_16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    AssetImageWidget(
                      imageUrl: iconWallet,
                      imageHeight: height_30,
                      imageWidth: height_30,
                    ),
                  ],
                ),
                Obx(() => controller.isTextFieldVisible.value
                    ? TextFieldWidget(
                        courserColor: appColor,
                        textController: controller.priceController,
                        maxLength: 10,
                        inputType: TextInputType.number,
                        inputFormatter:  [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        styleColor: Colors.black,
                        hint: "\$ Enter Amount",
                        hintStyle: TextStyle(color: Colors.grey),
                      ).paddingOnly(top: margin_20)
                    : SizedBox()), // Show TextField based on visibility
                _submitButton()
              ],
            ),
          ).paddingOnly(top: margin_20, bottom: margin_20),
          // TextView(
          //   text: "Today",
          //   textStyle: textStyleBody1().copyWith(
          //     fontSize: font_18,
          //     fontWeight: FontWeight.w600,
          //   ),
          // ).paddingOnly(bottom: margin_20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              tabs(title: 'Deposit', index: 0),
              tabs(title: 'Withdrawal', index: 1),
            ],
          ).paddingOnly(bottom: 20),
          Obx(() => controller.selectedTab.value == 0
              ? Container(
            child: controller.transctionListType.length  != 0 ?_walletDetails() : widgetNoDataFound(),
          )
              : Container(
            child: controller.withDrawListType.length  != 0 ?_walletWithDrawlList():  widgetNoDataFound(),
          )),

        ],
      ).paddingOnly(left: margin_10, right: margin_10),
    );
  }

  tabs({title, index}) {
    return Expanded(
      child: Obx(
            () => GestureDetector(
          onTap: () async {
            controller.selectedTab.value = index;
            controller.page = 0;
            if(index == 1){
               controller.hitWalletWithDrawalList();
            }
            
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

  _submitButton() {
    return MaterialButtonWidget(
      padding: margin_12,
      buttonRadius: radius_10,
      buttonColor: colorGreen,
      buttonText: "Withdraw Money",
      textColor: Colors.white,
      onPressed: () {
        if(controller.isTextFieldVisible.value == true){
          //widgetOpenBankAccountSeat();
          if(controller.priceController.text.isEmpty){
            showInSnackBar(message: 'Please enter withdrawal amount.');
          } else if(double.parse(controller.priceController.text) == 0 || double.parse(controller.priceController.text) <= 0) {
              showInSnackBar(message: 'The amount of the withdrawal must be more than zero.');
            } else if(controller.walletDetailsModel.value.detail?.balance >= double.parse(controller.priceController.text) ||
                controller.walletDetailsModel.value.detail?.balance == double.parse(controller.priceController.text)){
               widgetOpenBankAccountSeat();
            } else{
              showInSnackBar(message: 'The amount of the withdrawal should not be more than the wallet balance.');
            }
        }else{
          controller.toggleTextFieldVisibility();
        }
      },
    ).paddingOnly(top: margin_20);
  }

  _walletDetails() {
    return Expanded(
      child: ListView.separated(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(margin_15),
            width: Get.width,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.grey.shade600),
              borderRadius: BorderRadius.all(Radius.circular(radius_10)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: "Order No #${controller.transctionListType[index].modelId}",
                      textStyle: textStyleBody1().copyWith(
                        fontSize: font_16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextView(
                      text: "${utcToLocalReviewsDate(controller.transctionListType[index].createdOn)??''} |  ${utcToLocalReviewsTime(controller.transctionListType[index].createdOn)??''}",
                      textStyle: textStyleBody1().copyWith(
                        fontSize: font_14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                TextView(
                  text:'+ ${controller.transctionListType[index].amount??''}',
                  textStyle: textStyleBody1().copyWith(
                    fontSize: font_16,
                    color: colorGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ).paddingOnly(bottom: margin_10);
        },
        separatorBuilder: (context, index) {
          return SizedBox();
        },
        itemCount: controller.transctionListType.length ?? 0,
      ),
    );
  }

  _walletWithDrawlList() {
    return Expanded(
      child: ListView.separated(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(margin_15),
            width: Get.width,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.grey.shade600),
              borderRadius: BorderRadius.all(Radius.circular(radius_10)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: "Order No #23456",
                      textStyle: textStyleBody1().copyWith(
                        fontSize: font_16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextView(
                      text: "${controller.withDrawListType[index].createdOn??''}",
                      textStyle: textStyleBody1().copyWith(
                        fontSize: font_14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                TextView(
                  text:'- ${controller.withDrawListType[index].amount??''}',
                  textStyle: textStyleBody1().copyWith(
                    fontSize: font_16,
                    color: colorGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ).paddingOnly(bottom: margin_10);
        },
        separatorBuilder: (context, index) {
          return SizedBox();
        },
        itemCount: controller.withDrawListType.length ?? 0,
      ),
    );
  }


   widgetOpenBankAccountSeat() {
    return Get.bottomSheet(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaY: 2.0, sigmaX: 2.0),
        child: Container(
          color: Colors.white,
          width: Get.width,
          height: Get.height * 0.7,
          child:  controller.bankServiceList?.length == 0 ? Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextView(
                text: "Please Add Bank Account",
                textStyle: textStyleBody1().copyWith(
                  fontSize: font_16,
                  fontWeight: FontWeight.w700,
                ),
              ).paddingOnly(top: 20, bottom: 20, left: 10, right: 10),

              MaterialButtonWidget(
                padding2: EdgeInsets.all(margin_13),
                elevation: 0.0,
                onPressed: () {
                  final controller = Get.put(AddBankAccountControllerProvider());
                  controller.hitTransactionAccountListApi(isFromDrawer: false);
                },
                buttonRadius: radius_5,
                textColor: Colors.white,
                buttonColor: appColor,
                borderColor: appColor,
                buttonText: 'Add Bank Account',
              ).paddingOnly(top: 20, bottom: 80, left: 10, right: 10),
            ],
          ):Column(
            children: [
              TextView(
                text: "Choose Bank Account",
                textStyle: textStyleBody1().copyWith(
                  fontSize: font_16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 30),

              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.only(
                    left: margin_15,
                    right: margin_15,
                    bottom: height_150,
                    top: margin_15,
                  ),
                  itemCount: controller.bankServiceList?.length ?? 0,
                  itemBuilder: (context, index) {
                    var bankAccount = controller.bankServiceList?[index];
                    return customWidget(bankDetails: bankAccount, index: index);
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: height_15);
                  },
                ),
              ),
              const SizedBox(height: 20),
              _addPaymentButton(
                amount: controller.priceController.text,
                  bankId: _getSelectedBankAccount()
              ).paddingOnly(left: 5, right: 5, bottom: 20, top: 20),
            ],
          ).paddingOnly(left: 5, right: 5, bottom: 20, top: 20),
        ),
      ),
    );
  }

  dynamic _getSelectedBankAccount() {
    for (int i = 0; i < controller.bankAccount.length; i++) {
      if (controller.bankAccount[i] == true) {
        return controller.bankServiceList?[i].id.toString();
      }
    }
    return null;

  }


  customWidget({required dynamic bankDetails, required int index}) {
    print("index ${index}");
    return GestureDetector(
      onTap: () {
        controller.selectBankAccount(index);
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
            NetworkImageWidget(
              imageurl: 'assets/icons/bankAccount.png' ?? '',
              imageWidth: height_60,
              radiusAll: radius_10,
              imageHeight: height_60,
            ).paddingOnly(left: margin_10, right: margin_10),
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
                      fontSize: font_12, fontWeight: FontWeight.w400,
                    ),

                  ).paddingOnly(left: margin_10, bottom: margin_10),
                ],
              ),
            ),
            Column(
              children: [
                Obx(() => Radio<bool>(
                  activeColor: colorAppColors,
                  value: true,
                  groupValue: controller.bankAccount[index] == true? true:false,
                  onChanged: (bool? value) {
                    if (value == true) {
                      controller.selectBankAccount(index);
                    }
                  },
                ),)
              ],),
          ],
        ).paddingOnly(left: margin_5, top: margin_5, bottom: margin_5),
      )
    );
  }

  _addPaymentButton({amount, bankId}) {
    print("amount$amount");
    print("bankDetails $bankId");
    return MaterialButtonWidget(
      padding: margin_12,
      buttonRadius: radius_10,
      buttonColor: colorGreen,
      buttonText: "Add Money",
      textColor: Colors.white,
      onPressed: () {
            controller.hitWithdrawMoney(amount: amount,bankAccountID: bankId);
      },
    ).paddingOnly(top: margin_20);
  }

  widgetNoDataFound(){
    return  Center(
      child: TextView(
        text: "No Data Found",
        textStyle: textStyleBody1().copyWith(
          fontSize: font_16,
          fontWeight: FontWeight.w700,
        ),
      ).paddingOnly(top: 20,bottom: 20,left: 10,right: 10),
    );
  }
}


