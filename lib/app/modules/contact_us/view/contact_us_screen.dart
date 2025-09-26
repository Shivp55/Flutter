import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/export.dart';

class ContactUsScreen extends GetView<ContactUsController> {
  ContactUsScreen({super.key});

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
      child: bodyWidget(),
    ));
  }

  Widget bodyWidget() {
    return Column(
      children: [
        NewAppBar(
          bgColor: Colors.black,
          appBarTitleText: keyContactUs.tr,
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [textFormWidget(), _submitButton()],
          ).paddingSymmetric(horizontal: margin_10),
        ),
      ],
    );
  }

  textFormWidget() {
    return Form(
      key: controller.formKey,
      child: Column(
        children: [
          _name(),
          _email(),
          _message(),
        ],
      ).paddingSymmetric(horizontal: margin_5),
    );
  }

  _name() {
    return TextFieldWidget(
            styleColor: appColor,
            radius: radius_5,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_15),
            hint: keyName.tr,
            hintStyle: TextStyle(color: appColor),
            color: Colors.transparent,
            textController: controller.nameController,
            validate: (value) => Validator.fieldChecker(value, keyName.tr),
            courserColor: appColor,
            focusNode: controller.nameFocusNode)
        .marginOnly(top: margin_20);
  }

  _email() {
    return TextFieldWidget(
            styleColor: appColor,
            radius: radius_5,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_15),
            hint: keyEmailAddress.tr,
            textController: controller.emailController,
            validate: (value) {
              if (value!.isEmpty)
                return keyEmailEmpty.tr;
              else if (!GetUtils.isEmail(value.trim()))
                return keyInvalidEmail.tr;
              else
                return null;
            },
            courserColor: colorAppColor,
            focusNode: controller.emailFocusNode)
        .marginOnly(top: margin_15);
  }

  _message() {
    return TextFieldWidget(
            minLine: 3,
            maxline: 5,
            styleColor: appColor,
            radius: radius_5,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_15),
            hint: keyMessage.tr,
            hintStyle: TextStyle(color: appColor),
            textController: controller.msgController,
            validate: (value) {
              if (value!.isEmpty) {
                return keyMessageCannotBeEmpty.tr;
              }
              // else if (value != value.toString().trim()) {
              //   return keyRemoveExtraSpaces.tr;
              // }
              else if (countWords(string: value) < 5) {
                return keyEnterMinimumFive.tr;
              } else {
                return null;
              }
            },
            courserColor: colorAppColor,
            focusNode: controller.msgFocusNode)
        .marginOnly(top: margin_15);
  }

  _submitButton() {
    return MaterialButtonWidget(
      padding: margin_12,
      buttonRadius: radius_10,
      buttonColor: colorGreen,
      buttonText: keySave.tr,
      textColor: Colors.white,
      onPressed: () {
        if (controller.formKey.currentState!.validate()) {
          controller.hitContactUsApi();
        }
      },
    ).paddingSymmetric(vertical: margin_50, horizontal: margin_5);
  }
}
