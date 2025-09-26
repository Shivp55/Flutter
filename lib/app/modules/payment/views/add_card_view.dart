import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';

class AddCardDetailsScreen extends StatelessWidget {
  final controller = Get.put(AddCardDetailController());

  @override
  Widget build(BuildContext context) {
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
          child: Column(
            children: [
              NewAppBar(centerTitle: true, appBarTitleText: keyAddNewCard.tr),
              Expanded(
                child: Column(
                  children: [
                    SizedBox(
                      height: height_20,
                    ),
                    formWidget(),
                    MaterialButtonWidget(
                      buttonRadius: radius_10,
                      padding: margin_15,
                      buttonColor: colorGreen,
                      fontWeight: FontWeight.w600,
                      buttonText: keyAddCard.tr,
                      textColor: Colors.white,
                      onPressed: () {
                        if (controller.formGlobalKey.currentState!.validate()) {
                          controller.createToken();
                        }
                      },
                    ).marginSymmetric(horizontal: width_15, vertical: height_30)
                  ],
                ),
              ),
            ],
          ),
        ));
  }

  formWidget() {
    return Form(
        key: controller.formGlobalKey,
        child: Column(
          children: [
            cardNumberWidget(),
            cardExpiryAndCvvWidget(),
            _holderNameWidget(),
          ],
        ));
  }

  cardExpiryAndCvvWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextFieldWidget(
            headingColors: appColor,
            styleColor: appColor,
            contentPadding: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_15),
            tvHeading: keyCardExpiryDate.tr,
            decoration: DecoratedInputBorder(
              child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_8), borderSide: BorderSide(color: colorGrey, width: 0.5)),
              shadow: BoxShadow(
                blurRadius: 0,
                spreadRadius: 0,
              ),
            ),
            textController: controller.cardExpiryController,
            maxLength: 5,
            inputAction: TextInputAction.next,
            inputType: TextInputType.number,
            inputFormatter: [
              FilteringTextInputFormatter.digitsOnly,
              CardMonthInputFormatter(),
            ],
            validate: (val) {
              if (val == '') {
                return keyExpiryDateNotEmpty.tr;
              }
              return CardUtils.validateDate(val);
            },
          ),
        ),
        SizedBox(width: width_20),
        Expanded(
            child: TextFieldWidget(
          styleColor: appColor,
          headingColors: appColor,
          contentPadding: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_15),
          tvHeading: keyCVV.tr,
          decoration: DecoratedInputBorder(
            child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_8), borderSide: BorderSide(color: colorGrey, width: 0.5)),
            shadow: BoxShadow(
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ),
          inputFormatter: [
            LengthLimitingTextInputFormatter(3),
            FilteringTextInputFormatter.digitsOnly,
            CardNumberFormatter(),
          ],
          textController: controller.cardCvvController,
          inputAction: TextInputAction.next,
          inputType: TextInputType.number,
          validate: (value) => FieldChecker.fieldCvvChecker(value: value?.trim() ?? "", message: keyCVV.tr),
        )),
      ],
    ).paddingSymmetric(horizontal: margin_15, vertical: margin_25);
  }

  _holderNameWidget() {
    return TextFieldWidget(
      styleColor: appColor,
      headingColors: appColor,
      tvHeading: keyCardHolderName.tr,
      textController: controller.cardHolderNameController,
      inputAction: TextInputAction.next,
      inputType: TextInputType.text,
      contentPadding: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_15),
      decoration: DecoratedInputBorder(
        child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_8), borderSide: BorderSide(color: colorGrey, width: 0.5)),
        shadow: BoxShadow(
          blurRadius: margin_0,
          spreadRadius: margin_0,
        ),
      ),
      maxLength: 16,
      inputFormatter: [
        FilteringTextInputFormatter.allow(RegExp('[a-z A-Z]')),
      ],
      validate: (value) => FieldChecker.fieldChecker(value: value?.trim() ?? "", message: keyCardHolderName.tr),
    ).marginOnly(bottom: margin_10, left: width_15, right: 15);
  }

  cardNumberWidget() {
    return TextFieldWidget(
      styleColor: appColor,
      tvHeading: keyCardNumber.tr,
      headingColors: appColor,
      decoration: DecoratedInputBorder(
        child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_8), borderSide: BorderSide(color: colorGrey, width: 0.5)),
        shadow: BoxShadow(
          blurRadius: 0,
          spreadRadius: 0,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_15),
      inputFormatter: [
        LengthLimitingTextInputFormatter(19),
        FilteringTextInputFormatter.digitsOnly,
        CardNumberFormatter(),
      ],
      validate: (value) {
        String cardNumber = value?.trim() ?? '';

        if (cardNumber.isEmpty) {
          return 'Card Number cannot be empty';
        }

        cardNumber = cardNumber.replaceAll(' ', '');
        if (cardNumber.length < 16) {
          return 'Card Number is incorrect';
        }

        return null;
      },
      textController: controller.cardNumberController,
      inputAction: TextInputAction.next,
      inputType: TextInputType.number,
    ).marginOnly(left: width_15, right: width_15);
  }
}
