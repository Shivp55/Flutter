import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/service_provider_app/services/controllers/add_availability_controller_provider.dart';

import '../../../../export.dart';
import '../../Home/controllers/home_controller_provider.dart';

class AddAvailabilityProvider extends GetView<AddAvailabilityController> {
  final controller = Get.put(AddAvailabilityController());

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
      child: SingleChildScrollView(
        child: Column(
          children: [
            NewAppBar(
              centerTitle: true,
              appBarTitleText: keyAddAvailability.tr,
              actionWidget: Obx(
                () => Visibility(
                  visible: controller.showUnAvailabilityBtn.value,
                  child: GestureDetector(
                    onTap: () {
                      controller.readOnly.value = false;
                    },
                    child: AssetImageWidget(
                      imageUrl: iconEditss,
                      imageWidth: height_28,
                      imageHeight: height_28,
                    ),
                  ),
                ),
              ).marginOnly(right: width_10),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: margin_15),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        titleTxt(title: keyAddTiming.tr, txtColor: appColor)
                            .paddingSymmetric(
                          vertical: margin_30,
                        ),
                        SizedBox(width: width_30),
                        Obx(() => Visibility(
                            visible: controller.showUnAvailabilityBtn.value &&
                                controller.readOnly.value,
                            child: _addUnAvailability()))
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _titleTxt(text: "Day"),
                        _titleTxt(text: keyStartTime.tr),
                        SizedBox(
                          width: width_10,
                        ),
                        _titleTxt(text: keyEndTime.tr),
                        SizedBox(
                          width: width_10,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height_10,
                    ),
                    _listView(),
                    Obx(
                      () => Visibility(
                        visible: !controller.readOnly.value,
                        child: _saveButton(),
                      ),
                    ),
                    _unAvailability(),
                    SizedBox(
                      height: height_50,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Widget _unAvailability() => Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (controller.unAvailableList.length != 0)
              titleTxt(title: keyUnAvailable.tr),
            ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: controller.unAvailableList.length,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                var unAvailable = controller.unAvailableList[index];
                return Container(
                  padding: EdgeInsets.symmetric(vertical: margin_5),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(radius_10)),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                            onTap: () {
                              controller.deleteUnAvailabilityApi(
                                  id: unAvailable.dayId);
                            },
                            child: Icon(
                              Icons.delete_forever_sharp,
                              size: height_20,
                              color: Colors.red,
                            )),
                      ).paddingOnly(right: margin_5, bottom: margin_10),
                      unAvailable.typeId == 1
                          ? SizedBox()
                          : customRow(
                              title: "Date:  ",
                              value: DateFormat("dd-MM-yyyy")
                                  .format(DateTime.parse(
                                      unAvailable.date.toString()))
                                  .toString(),
                              space: true),
                      Divider(height: height_1, color: Colors.grey.shade400),
                      customRow(
                          title: "Day ",
                          value:
                              "${unAvailable.typeId == 1 ? "Unavailable for all " : ""} ${dayWithId(dayId: unAvailable.dayId ?? 0)}",
                          space: true),
                      Divider(height: height_1, color: Colors.grey.shade400),
                      customRRow(title: "Timing ", unAvailable:unAvailable ),


                    ],
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: height_10);
              },
            ),
          ],
        ),
      );

  Widget _titleTxt({required String text, Color? color}) => TextView(
        text: text,
        textAlign: TextAlign.start,
        textStyle: textStyleTitle().copyWith(
            fontSize: font_12,
            fontFamily: FontFamily.publicSans,
            color: color ?? colorGreen,
            fontWeight: FontWeight.bold),
      );

  _listView() {
    return Obx(
      () => AbsorbPointer(
        absorbing:
            controller.showUnAvailabilityBtn.value && controller.readOnly.value,
        child: Form(
          key: controller.formKey,
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            itemCount: controller.slotsList.length,
            itemBuilder: (context, index) {
              return Row(
                children: [
                  SizedBox(
                    width: width_30,
                    child: _titleTxt(
                      text: dayWithId(
                          dayId: controller.slotsList[index].dayID ?? 0),
                      color: appColor,
                    ),
                  ),
                  SizedBox(width: width_13),
                  Expanded(
                      child: _startTime(controller.slotsList[index].startTime!,
                          controller.slotsList[index].endTime!, index)),
                  SizedBox(width: width_13),
                  Expanded(
                      child: _endTime(controller.slotsList[index].endTime!,
                          controller.slotsList[index].startTime!, index)),
                ],
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(
                height: height_15,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _startTime(TextEditingController txtController,
      TextEditingController txtController2, int index) {
    return Obx(
      () => TextFieldWidget(
        radius: radius_5,
        inputFormatter: [FilteringTextInputFormatter.digitsOnly],
        contentPadding:
            EdgeInsets.symmetric(horizontal: margin_5, vertical: margin_10),
        styleColor: appColor,
        color: Colors.transparent,
        decoration: DecoratedInputBorder(
          child: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius_5),
            borderSide: BorderSide(
              color: colorGreen,
              // style: BorderStyle.solid,
              width: width_1,
            ),
          ),
          shadow: const BoxShadow(
              color: colorGreen, blurRadius: 1, spreadRadius: 1),
        ),
        hintStyle: TextStyle(
            fontWeight: FontWeight.w300,
            fontFamily: FontFamily.publicSans,
            fontSize: font_13,
            color: appColor),
        textController: txtController,
        font: font_12,
        readOnly: true,
        onTap: controller.readOnly.value
            ? null
            : () async {
                var pickedTime;
                var formattedTimeOfDay;
                pickedTime = await showTimePicker(
                    context: Get.context!,
                    initialTime: formattedTimeOfDay ?? TimeOfDay.now());
                if (pickedTime != null) {
                  controller.slotsList[index].serverStartTime =
                      DateFormat("HH:mm").format(DateTime(
                    DateTime.now().year,
                    DateTime.now().month,
                    DateTime.now().day,
                    pickedTime.hour,
                    pickedTime.minute,
                    00,
                  ).toUtc());
                  txtController.text = DateFormat("hh:mm a").format(DateTime(
                    DateTime.now().year,
                    DateTime.now().month,
                    DateTime.now().day,
                    pickedTime.hour,
                    pickedTime.minute,
                    00,
                  ));
                }
              },
        prefixIcon: Icon(
          CupertinoIcons.clock_solid,
          color: appColor,
          size: height_12,
        ),
        validate: (value) => Validator.time(value, txtController2.text),
        courserColor: appColor,
      ),
    );
  }

  Widget _endTime(TextEditingController txtController,
      TextEditingController txtController2, int index) {
    return Obx(
      () => TextFieldWidget(
        decoration: DecoratedInputBorder(
          child: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius_5),
            borderSide: BorderSide(
              color: colorGreen,
              // style: BorderStyle.solid,
              width: width_1,
            ),
          ),
          shadow: BoxShadow(color: colorGreen, blurRadius: 1, spreadRadius: 1),
        ),
        inputFormatter: [FilteringTextInputFormatter.digitsOnly],
        styleColor: appColor,
        color: Colors.transparent,
        // contentPadding:
        //     EdgeInsets.symmetric(horizontal: margin_5, vertical: margin_10),
        hintStyle: TextStyle(
            fontWeight: FontWeight.w300,
            fontFamily: FontFamily.publicSans,
            fontSize: font_13,
            color: appColor),
        textController: txtController,
        readOnly: true,
        onTap: controller.readOnly.value
            ? null
            : () async {
                var formattedTimeOfDay;
                var pickedTime = await showTimePicker(
                    context: Get.context!,
                    initialTime: formattedTimeOfDay ?? TimeOfDay.now());
                // var pickedTime = await showTimePicker(context: Get.context!, initialTime: formattedTimeOfDay ?? TimeOfDay.now());

                if (pickedTime != null) {
                  controller.slotsList[index].serverEndTime =
                      DateFormat("HH:mm").format(DateTime(
                    DateTime.now().year,
                    DateTime.now().month,
                    DateTime.now().day,
                    pickedTime.hour,
                    pickedTime.minute,
                    00,
                  ).toUtc());
                  txtController.text = DateFormat("hh:mm a").format(DateTime(
                    DateTime.now().year,
                    DateTime.now().month,
                    DateTime.now().day,
                    pickedTime.hour,
                    pickedTime.minute,
                    00,
                  ));
                  // controllers.slotsList[index].serverEndTime=
                }
              },
        font: font_12,
        prefixIcon: Icon(
          CupertinoIcons.clock_solid,
          color: appColor,
          size: height_12,
        ),
        validate: (value) => Validator.time2(txtController2.text, value),
        courserColor: appColor,
      ),
    );
  }

  Widget _saveButton() {
    return MaterialButtonWidget(
      padding: 10,
      buttonRadius: radius_10,
      buttonColor: colorAppColors,
      buttonText: keySave.tr,
      onPressed: () {
        if(Get.find<HomeControllerProvider>().userDetailDataModel.value.activePlan == false){
          Get.dialog(
            SubscriptionPlanDialog(),
            barrierDismissible: false,
          );
        } else{
          if (controller.formKey.currentState!.validate()) {
            if (controller.slotsList.any((e) => e.startTime?.text != "")) {
              controller.addAvailabilityApi();
            } else {
              toast("Please Add Timing");
            }
          }
        }
      },
    ).paddingSymmetric(
      vertical: margin_30,
    );
  }

  Widget _addUnAvailability() {
    return Expanded(
      child: MaterialButtonWidget(
        padding: margin_5,
        buttonRadius: radius_5,
        buttonColor: Colors.red,
        buttonText: keyAddUnAvailability.tr,
        textColor: Colors.white,
        onPressed: () {
          Get.toNamed(AppRoutes.addUnAvailability);
        },
      ).paddingSymmetric(
        vertical: margin_30,
      ),
    );
  }
}
