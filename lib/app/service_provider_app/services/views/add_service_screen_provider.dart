import 'dart:core';
import 'dart:core';

import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_places_flutter/model/place_type.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';
import '../../../core/widgets/custom_google_places.dart';
import '../../../core/widgets/drop_down_widget.dart';
import '../controllers/add_service_controller_provider.dart';
import '../models/service_type_list_res_model.dart';

class AddServiceScreenProvider extends GetView<AddServiceControllerProvider> {
  const AddServiceScreenProvider({super.key});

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
      child: Column(
        children: [
          NewAppBar(
            appBarTitleText: controller.serviceDetail.value.title != null ? 'Edit Service' : 'Add Service',
            centerTitle: true,
          ),
          Expanded(
            child: Form(
              key: controller.formKey,
              child: ListView(
                padding: EdgeInsets.all(margin_17),
                children: [
                  _serviceDropDown(),
                  SizedBox(height: height_10),
                  _serviceName(),
                  SizedBox(height: height_10),
                  _serviceTime(),
                  SizedBox(height: height_10),
                  _servicePrice(),
                  SizedBox(height: height_10),
                  _serviceDepositPrice(),
                  SizedBox(height: height_10),
                  _description(),
                  SizedBox(height: height_10),
                  Row(children: [
                    textFieldTitle(
                      'Address',
                      textAlign: TextAlign.start,
                      color: appColor,
                    ),
                    TextView(
                      text: '*',
                      textAlign: TextAlign.center,
                      textStyle: textStyleBodyLarge().copyWith(
                        fontFamily: FontFamily.publicSans,
                        fontWeight: FontWeight.w500,
                        fontSize: font_14,
                        color: Colors.red,
                      ),
                    ),
                  ]).paddingOnly(bottom: margin_5),
                  placesMapText(),
                  SizedBox(height: height_10),
                  textFieldTitle('Upload Photo' ?? '', textAlign: TextAlign.start, color: appColor),
                  uploadImages(),
                  _saveButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }

  imageList() {
    return Expanded(
      child: Container(
        height: height_100,
        child: Obx(
          () => ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.mediaPicture.length,
            itemBuilder: (context, index) {
              return SizedBox(
                height: height_90,
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(radius_5),
                          border: Border.all(
                            color: Colors.white,
                          )),
                      child: controller.mediaPicture[index].url.toString().trim().contains('http')
                          ? NetworkImageWidget(
                              imageurl: controller.mediaPicture[index].url,
                              imageHeight: height_60,
                              imageWidth: height_60,
                              radiusAll: radius_5,
                              imageFitType: BoxFit.cover,
                            )
                          : FileImageWidget(
                              file: File(controller.mediaPicture[index].url.toString() ?? ""),
                              imageHeight: height_60,
                              imageWidth: height_60,
                              radiusAll: radius_5,
                              imageFitType: BoxFit.cover,
                            ),
                    ).marginOnly(right: margin_7, top: margin_5),
                    Positioned(
                        top: 0,
                        right: 2,
                        child: InkWell(
                          onTap: () {
                            if (controller.mediaPicture[index].url.toString().contains('http')) {
                              controller.deleteImage(id: controller.mediaPicture[index].id);
                            }
                            controller.mediaPicture.remove(controller.mediaPicture[index]);
                          },
                          child: const Icon(
                            color: appColor,
                            Icons.cancel,
                            size: 20,
                          ),
                        )),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }


  Widget uploadImages() {
    return Container(
      width: Get.width,
      height: height_100,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () async {
              await requestPermissions();
              try {
                Get.bottomSheet(ImagePickerDialogWidget(
                  galleryFunction: () {
                    Get.close(1);
                    controller.multiImagePicker();
                  },
                  pickFromGalleryFunction: () {
                    Get.close(1);
                    controller.multiImagePickerGallery();
                  },
                  cameraFunction: () {
                    Get.close(1);
                    controller.updateImageFile(imageFromCamera());
                  },
                  title: keyAddServices.tr,
                  isDisplayGalleryFiles: false,

                ));
              } catch (e, str) {
                // Handle exceptions here
                print("Error: $e");
              }
            },
            child: DottedBorder(
              color: grey,
              borderType: BorderType.RRect,
              radius: Radius.circular(radius_5),
              child: AssetImageWidget(
                imageUrl: ic_upload,
                color: colorGreen,
                imageHeight: height_30,
                imageWidth: height_30,
              ).marginAll(margin_15),
            ).marginOnly(left: margin_15),
          ).paddingOnly(top: margin_5),
          SizedBox(
            width: width_10,
          ),
          imageList()
        ],
      ),
    );
  }

  Future<void> requestPermissions() async {

    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }

    var cameraStatus = await Permission.camera.status;
    if (!cameraStatus.isGranted) {
      await Permission.camera.request();
    }

  }

  placesMapText() {
    return GooglePlaceAutoCompleteTextFieldd(
      focusNode: controller.addressFocusNode,
      textEditingController: controller.addressTextController,
      inputDecoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: margin_15),
        enabledBorder: DecoratedInputBorder(
          child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_5), borderSide: BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        border: DecoratedInputBorder(
          child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_5), borderSide: BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        disabledBorder: DecoratedInputBorder(
          child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_5), borderSide: BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        errorBorder: DecoratedInputBorder(
          child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_5), borderSide: BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        focusedBorder: DecoratedInputBorder(
          child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_5), borderSide: BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        focusedErrorBorder: DecoratedInputBorder(
          child: OutlineInputBorder(borderRadius: BorderRadius.circular(radius_5), borderSide: BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
      ),
      textStyle: textStyleBodyMedium().copyWith(fontWeight: FontWeight.bold, fontFamily: FontFamily.publicSans, color: appColor),
      debounceTime: 200,
      boxDecoration: BoxDecoration(border: Border(), borderRadius: BorderRadius.circular(radius_10)),
      googleAPIKey: 'AIzaSyBOq7xrsLQuvtndQotLJi3_Rv-ku7162_I',
      isLatLngRequired: true,

      getPlaceDetailWithLatLng: (Prediction prediction) {
        controller.latitude = prediction.lat;
        controller.longitude = prediction.lng;
        SystemChannels.textInput.invokeMethod('TextInput.hide');
      },
      itemClick: (Prediction prediction) {
        print('prediction $prediction');
        controller.addressTextController.text = prediction.description ?? "";
        controller.addressTextController.selection = TextSelection.fromPosition(TextPosition(offset: prediction.description!.length));
        controller.update();
      },
      itemBuilder: (context, index, Prediction prediction) {
        return Container(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              const Icon(
                Icons.location_on,
                color: colorAppColors,
              ),
              const SizedBox(width: 7),
              Expanded(
                  child: Text(
                "${prediction.description ?? ""}",
                style: TextStyle(fontFamily: FontFamily.publicSans, fontSize: font_13),
              ))
            ],
          ),
        );
      },
      isCrossBtnShown: true,
      placeType: PlaceType.geocode,
    );
  }

  _serviceDropDown() {
    return Obx(
      () => DropDownWidget(
        color: Colors.transparent,
        padding: EdgeInsets.zero,
        itemSelected: controller.serviceTypeList.id == null ? null : controller.serviceTypeList,
        tvHeading: "Category Name",
        hint: controller.selectedOption.value ?? "",
        radius: radius_5,
        contentPadding: EdgeInsets.zero,
        dropdownMenuItems: controller.serviceDetail.value.id != null
            ? []
            : controller.serviceList.map((selectedType) {
                return DropdownMenuItem<ServiceTypeList>(
                  child: Text(selectedType.title ?? "", style: TextStyle(fontFamily: FontFamily.publicSans, fontSize: font_13)),
                  value: selectedType,
                );
              }).toList(),
        onChanged: (value) {
          controller.selectedOption.value = null;
          controller.serviceTypeList = value as ServiceTypeList;
          print(controller.serviceTypeList.id);
          controller.selectedOption.value = controller.serviceTypeList.title ?? '';
          controller.serviceTypeId.value = controller.serviceTypeList.id.toString();
        },
        validate: (value) => Validator.fieldChecker(controller.selectedOption.value ?? "", keyServiceType.tr),
      ),
    );
  }


  _serviceTime() {
    return TextFieldWidget(
      maxLength: 3,
      showStar: true,
      radius: radius_5,
      styleColor: appColor,
      hintStyle: textStyleBody1().copyWith(
        fontSize: font_14,
        fontFamily: 'Public Sans',
        color: Colors.transparent,
        fontWeight: FontWeight.w500,
      ),
      headingColors: appColor,
      inputFormatter: [FilteringTextInputFormatter.digitsOnly],
      contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_18),
      tvHeading: keyDuration.tr,
      textController: controller.serviceTimeTxtController,
      focusNode: controller.serviceTimeTxtFocusNode,
      inputType: TextInputType.number,
      suffixIcon: IntrinsicWidth(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextView(text: "${'In Mins'}   ", textStyle: textStyleTitle().copyWith(fontFamily: FontFamily.publicSans, color: appColor)),
            Icon(
              CupertinoIcons.clock_solid,
              color: colorGreen,
              size: height_14,
            ),
            SizedBox(
              width: width_10,
            )
          ],
        ),
      ),
      validate: (value) => Validator.timeChecker(value, keyDuration.tr),
      shadow: true,
    );
  }

  _serviceName() {
    return TextFieldWidget(

      showStar: true,
      inputFormatter: [
        FilteringTextInputFormatter.allow(RegExp('[A-Za-z 0-9]')),
      ],
      styleColor: appColor,
      hintStyle: textStyleBody1().copyWith(
        fontSize: font_14,
        fontFamily: 'Public Sans',
        color: appColor,
        fontWeight: FontWeight.w500,
      ),
      maxLength: 32,
      headingColors: appColor,
      radius: radius_5,
      contentPadding: EdgeInsets.only(
        top: margin_13,
        bottom: margin_13,
        left: margin_18,
      ),
      tvHeading: 'Service',
      textController: controller.serviceNameTxtController,
      focusNode: controller.serviceNameTxtFocusNode,
      validate: (value) => Validator.fieldChecker(value, keyName.tr),
      shadow: true,
    );
  }

  _servicePrice() {
    return Obx(() => TextFieldWidget(
      inputType: TextInputType.number,
      headingColors: appColor,
      showStar: true,
      inputFormatter: [FilteringTextInputFormatter.digitsOnly],
      maxLength: 4,
      styleColor: appColor,
      radius: radius_5,
      contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_18),
      // tvHeading: 'Price (£)',
      tvHeading: 'Price (${controller.selectedCurrencyTypeValue.value == "EUR" ? CURRENCY_SYMBOL_EUR : controller.selectedCurrencyTypeValue.value == "USD" ? CURRENCY_SYMBOL_USD :controller.selectedCurrencyTypeValue.value == "POUND" ?  CURRENCY_SYMBOL_POUND :controller.selectedCurrencyTypeValue.value == "GBP" ?  CURRENCY_SYMBOL_POUND :CURRENCY_SYMBOL_AED })',
      textController: controller.servicePriceTxtController,
      focusNode: controller.servicePriceTxtFocusNode,
      validate: (value) => Validator.priceChecker(value, keyPrice.tr,controller.selectedCurrencyTypeValue.value),
      shadow: true,
    ));
  }

  _serviceDepositPrice() {
    return Obx(() => TextFieldWidget(
      showStar: true,
      inputType: TextInputType.number,
      headingColors: appColor,
      styleColor: appColor,
      hintStyle: textStyleBody1().copyWith(
        fontSize: font_14,
        fontFamily: 'Public Sans',
        color: appColor,
        fontWeight: FontWeight.w500,
      ),
      inputFormatter: [FilteringTextInputFormatter.digitsOnly],
      maxLength: 4,
      radius: radius_5,
      contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_18),
      //tvHeading: 'Deposit Amount (£)',
      tvHeading: 'Deposit Price (${controller.selectedCurrencyTypeValue.value == "EUR" ? CURRENCY_SYMBOL_EUR : controller.selectedCurrencyTypeValue.value == "USD" ? CURRENCY_SYMBOL_USD :controller.selectedCurrencyTypeValue.value == "POUND" ?  CURRENCY_SYMBOL_POUND :controller.selectedCurrencyTypeValue.value == "GBP" ?  CURRENCY_SYMBOL_POUND :CURRENCY_SYMBOL_AED })',
      textController: controller.serviceDepositTxtController,
      focusNode: controller.serviceDepositTxtFocusNode,
      shadow: true,
      validate: (value) {
        final servicePrice = double.tryParse(controller.servicePriceTxtController.text) ?? 0;
        final depositAmount = double.tryParse(value) ?? 0;
        if(controller.servicePriceTxtController.text.isEmpty){
          return "Deposit Amount ${keyCannotEmpty.tr}";
        }

        if (depositAmount > servicePrice) {
          return "Deposit cannot be greater than the price.";
        }

        return null;
      },
    ));
  }

  _description() {
    return TextFieldWidget(
      minLine: 5,
      maxline: 5,
      showStar: true,
      styleColor: appColor,
      hintStyle: textStyleBody1().copyWith(
        fontSize: font_14,
        fontFamily: FontFamily.publicSans,
        color: appColor,
        fontWeight: FontWeight.w500,
      ),
      headingColors: appColor,
      radius: radius_5,
      contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_18),
      tvHeading: keyDescription.tr,
      textController: controller.descriptionTxtController,
      focusNode: controller.descriptionTxtFocusNode,
      validate: (value) {
        if (value == null || value.isEmpty || value.length < 50) {
          return "Please enter at least 50 characters.";
        }
        return Validator.fieldChecker(value, keyDescription.tr);
      },

      shadow: true,
    );
  }

  _saveButton() {
    return MaterialButtonWidget(
      padding: 10,
      buttonColor: colorGreen,
      buttonRadius: radius_10,
      textColor: Colors.white,
      buttonText: controller.serviceDetail.value.title != null ? keyUpdate.tr : keySave.tr,
      onPressed: () {
        if (controller.formKey.currentState!.validate()) {
          if (controller.addressTextController.text != '') {
            if (controller.mediaPicture.length >= 1) {
              if (controller.serviceDetail.value.title != null) {
                controller.updateServiceApi();
              } else {
                try{
                  controller.addServiceApi();
                }catch(e){
                  controller.images.clear();
                }
              }
            } else {
              showInSnackBar(message: 'Please upload atleast one image');
            }
          } else {
            showInSnackBar(message: 'Please add address');
          }
        }
      },
    ).paddingSymmetric(
      vertical: margin_30,
    );
  }
}
