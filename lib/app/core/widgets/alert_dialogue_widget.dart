import 'package:platform20/app/service_provider_app/bankAccount/controller/add_bank_account_controller_provider.dart';
import 'package:platform20/export.dart';

import '../../modules/setting/controller/setting_screen_controller.dart';
import '../../service_provider_app/services/controllers/service_details_controller_provider.dart';

class AlertDialogWidget extends StatelessWidget {
  final String action;
  final int recordId;
  final String title;
  final String descrption;
  final int? serviceId;
  final String? parameter;
  final Function(dynamic) voidCallback;

  AlertDialogWidget({Key? key,this.parameter, required this.action, required this.recordId, required this.title, required this.descrption, required this.voidCallback, this.serviceId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
              margin: EdgeInsets.symmetric(horizontal: margin_12),
              width: Get.width,
              decoration: BoxDecoration(color: colorGrey, borderRadius: BorderRadius.circular(radius_20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [_dialogTitle(), _logoutSubTitle(), _dialogButton()],
              ).marginAll(margin_20)),
        ],
      ).marginAll(margin_10),
    );
  }

  Widget _dialogTitle() => TextView(
      text: title,
      textAlign: TextAlign.center,
      textStyle: textStyleBodyLarge().copyWith(fontFamily: 'PublicSans', fontWeight: FontWeight.w600, fontSize: font_20, color: appColor));

  Widget _logoutSubTitle() => TextView(
          text: descrption,
          maxLine: 3,
          textAlign: TextAlign.center,
          textStyle: textStyleBody2().copyWith(fontFamily: 'PublicSans', fontWeight: FontWeight.w400, fontSize: font_16, color: appColor))
      .paddingOnly(bottom: margin_10, top: margin_15, left: margin_20, right: margin_20);

  Widget _dialogButton() {
    return Row(
      children: [
          yesButton(),
          SizedBox(width: margin_15),
          noButton(),
      ],
    ).marginOnly(top: margin_10);
  }

  yesButton() {
    return Expanded(
        child: MaterialButtonWidget(
            padding2: EdgeInsets.all(margin_13),
            elevation: 0.0,
            onPressed: () {
              if (action == keyDeleteAccount.tr) {
                if (Get.isRegistered<SettingScreenController>()) {
                  Get.find<SettingScreenController>().hitDeleteAccountApiCall();
                } else {
                  final controller = Get.put(SettingScreenController());
                  controller.hitDeleteAccountApiCall();
                }
              } else if (action == keyLogout.tr) {
                PreferenceManger().setFaceEnable(false);
                HomeController().hitLogoutApiCall();

              } else if (action == 'Guest') {
                HomeController().hitLoginScreenCall();
              } else if(action == 'Bank Account'){
                Get.back();
                AddBankAccountControllerProvider().hitAccountDeleteApi(parameter!);
                AddBankAccountControllerProvider().update();
              }
              else if(action == 'Service Delete'){
                final controller = Get.put(ServiceDetailControllerProvider());
                controller.hitServiceDeleteApi();
              }
            },
            buttonRadius: radius_5,
            textColor: Colors.white,
            buttonColor: appColor,
            borderColor: appColor,
            buttonText: action == keyLogout.tr
                ? keyYes.tr
                : action == keyDeleteAccount.tr
                    ? keyYes.tr
                    : action == 'Guest'
                        ? 'Login'.tr
                         :keyYes.tr));
  }

  noButton() {
    return Expanded(
        child: Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_5), border: Border.all(color: colorGrey)),
      child: MaterialButtonWidget(
        padding2: EdgeInsets.all(margin_13),
        elevation: 0.0,
        onPressed: () {
          if (action == 'Guest') {
            HomeController().hitRegiterScreenCall();
          } else {
            Get.back();
          }
        },
        buttonRadius: radius_5,
        textColor: Colors.black,
        borderColor: Colors.grey.shade600,
        buttonColor: Colors.transparent,
        buttonText: action == keyLogout
            ? keyNo.tr
            : action == keyDeleteAccount
                ? keyNo.tr
                : action == 'Guest'
                    ? 'Sign Up'.tr
                    : keyNo.tr,
      ),
    ));
  }
}

class AlertDialogAccDeleteWidget extends StatefulWidget {
  final String action;
  final int recordId;
  final String title;
  final String descrption;
  final int? serviceId;
  final Function(dynamic) voidCallback;

  AlertDialogAccDeleteWidget({Key? key, required this.action, required this.recordId, required this.title, required this.descrption, required this.voidCallback, this.serviceId})
      : super(key: key);

  @override
  State<AlertDialogAccDeleteWidget> createState() => _AlertDialogAccDeleteWidgetState();
}

class _AlertDialogAccDeleteWidgetState extends State<AlertDialogAccDeleteWidget> {
  bool requirePasswordBox = false;
  TextEditingController passwordController = TextEditingController(text: "");
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
              margin: EdgeInsets.symmetric(horizontal: margin_12),
              width: Get.width,
              decoration: BoxDecoration(color: colorGrey, borderRadius: BorderRadius.circular(radius_20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _dialogTitle(),
                  _logoutSubTitle(),
                  Container(
                    // margin: EdgeInsets.symmetric(horizontal: margin_20),
                    child: TextFieldWidget(
                      textController: passwordController,
                      prefixIconConstraints: BoxConstraints(maxHeight: 25),
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(right: 15),
                        child: AssetImageWidget(
                          imageUrl: iconLogout,
                          imageHeight: height_18,
                          color: appColor,
                        ).paddingOnly(left: margin_10),
                      ),
                      decoration: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_10), borderSide: BorderSide(color: Colors.white24)),
                      onTap: () {},
                      onChange: (value) {},
                      contentPadding: EdgeInsets.symmetric(
                        vertical: margin_12,
                        horizontal: margin_10,
                      ),
                      hint: "password",
                      hintStyle: TextStyle(
                        color: appColor,
                        fontSize: font_14,
                        fontFamily: FontFamily.publicSans,
                        fontWeight: FontWeight.w400,
                      ),
                      hideBorder: false,
                      radius: radius_3,
                    ),
                  ),
                  _dialogButton()
                ],
              ).marginAll(margin_20)),
        ],
      ).marginAll(margin_10),
    );
  }

  Widget _dialogTitle() => TextView(
      text: widget.title,
      textAlign: TextAlign.center,
      textStyle: textStyleBodyLarge().copyWith(fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w600, fontSize: font_20, color: appColor));

  Widget _logoutSubTitle() => TextView(
              text: widget.descrption,
              maxLine: 3,
              textAlign: TextAlign.start,
              textStyle: textStyleBody2().copyWith(fontWeight: FontWeight.w400, fontFamily: FontFamily.publicSans, fontSize: font_16, color: appColor))
          .paddingOnly(
        bottom: margin_10,
        top: margin_15,
      );

  Widget _dialogButton() {
    return Row(
      children: [
        yesButton(),
        SizedBox(width: margin_15),
        noButton(),
      ],
    ).marginOnly(top: margin_10);
  }

  yesButton() {
    return Expanded(
        child: MaterialButtonWidget(
            padding2: EdgeInsets.all(margin_13),
            elevation: 0.0,
            onPressed: () {
              if (widget.action == keyDeleteAccount.tr) {
                if (Get.isRegistered<SettingScreenController>()) {
                  if (passwordController.text == "") {
                    showInSnackBar(message: 'Enter your password to delete account');
                  } else {
                    Get.find<SettingScreenController>().hitDeleteAccountApiCall(password: passwordController.text.trim());
                  }
                } else {
                  final controller = Get.put(SettingScreenController());
                  if (passwordController.text == "") {
                    showInSnackBar(message: 'Enter your password to delete account');
                  } else {
                    controller.hitDeleteAccountApiCall(password: passwordController.text.trim());
                  }
                }
              }
            },
            buttonRadius: radius_5,
            textColor: Colors.white,
            buttonColor: appColor,
            borderColor: Color(0xff3E3E3E),
            buttonText: keyYes.tr));
  }

  noButton() {
    return Expanded(
        child: Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_5), border: Border.all(color: appColor)),
      child: MaterialButtonWidget(
        padding2: EdgeInsets.all(margin_13),
        elevation: 0.0,
        onPressed: () {
          if (widget.action == 'Guest') {
            HomeController().hitRegiterScreenCall();
          } else {
            Get.back();
          }
        },
        buttonRadius: radius_5,
        textColor: appColor,
        borderColor: colorGrey,
        buttonColor: colorGrey,
        buttonText: widget.action == keyLogout
            ? keyNo.tr
            : widget.action == keyDeleteAccount
                ? keyNo.tr
                : widget.action == 'Guest'
                    ? 'Sign Up'.tr
                    : keyNo.tr,
      ),
    ));
  }
}
