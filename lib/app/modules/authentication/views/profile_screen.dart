/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:country_picker/country_picker.dart';
import 'package:google_places_flutter/model/place_type.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../../export.dart';
import '../../../core/widgets/country_picker.dart';
import '../../../core/widgets/custom_google_places.dart';

class ProfileScreen extends GetView<ProfileController> {
  final GlobalKey<FormState> profileFormKey = GlobalKey<FormState>();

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
      child: _body(),
    ));
  }

  _body() {
    return SingleChildScrollView(
      child: Column(
        children: [
          NewAppBar(
            isBackIcon: true,
            appBarTitleText: controller.fromProfileSetup.value
                ? keyEditProfile.tr
                : keyProfileSetup.tr,
            onTap: () {
              if (controller.fromProfileSetup.value) {
                Get.back(result: true);
              } else {
                Get.offAllNamed(AppRoutes.logIn);
              }
            },
          ),
          SizedBox(
            height: height_5,
          ),
          /*  NewAppBar(
              appBarTitleText: !controller.fromProfileSetup.value
                  ? keyEditProfile.tr
                  : keyProfileSetup.tr,
            ),*/
          _profileWidget(),
          _form(),
          _saveButton(),
        ],
      ),
    );
  }

  _networkImage() => Container(
        height: height_100,
        width: height_100,
        padding: EdgeInsets.all(margin_5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
        ),
        child: NetworkImageWidget(
          imageFitType: BoxFit.cover,
          radiusAll: radius_100,
          imageurl: controller.profileImage.value ?? '',
        ),
      );

  _selectedImage() => Container(
        height: height_100,
        width: height_100,
        decoration: BoxDecoration(shape: BoxShape.circle),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius_100),
          child: Image.file(
            fit: BoxFit.cover,
            File(controller.profileImage.value),
          ),
        ),
      );

  _profileWidget() => Center(
        child: Stack(
          alignment: Alignment.bottomRight,
          children: [
            Obx(() => controller.profileImage.isNotEmpty
                ? controller.profileImage.contains("http")
                    ? _networkImage()
                    : _selectedImage()
                : Container(
                    height: height_100,
                    width: height_100,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(radius_100),
                        color: Colors.transparent),
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(radius_100),
                        child: AssetImageWidget(
                          imageUrl: iconProfiles,
                        )),
                  )),
            GestureDetector(
                onTap: () {
                  if (Get.isSnackbarOpen) {
                    Get.back();
                  } else {
                    Get.bottomSheet(
                      ImagePickerDialogWidget(
                        galleryFunction: () {
                          Get.back();
                          controller.updateImageFile(imageFromGallery());
                        },
                        cameraFunction: () {
                          Get.back();
                          controller.updateImageFile(imageFromCamera());
                        },
                        title: keyMyProfile.tr,
                      ),
                    );
                  }
                },
                child: AssetImageWidget(
                  imageUrl: iconCamera,
                  imageWidth: width_30,
                  imageHeight: height_30,
                ))
          ],
        ),
      ).marginOnly(top: margin_20);

  _form() {
    return GetBuilder(
        init: controller,
        builder: (controller) {
          return Form(
            key: profileFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _firstName(),
                _lastName(),
                _email(),
                SizedBox(
                  height: height_15,
                ),
                // textFieldTitle(
                //   keyPhoneNumber2.tr,
                //   color: colorWhite,
                // ),
                // SizedBox(
                //   height: height_5,
                // ),
                _phoneNumberTextField(),
                SizedBox(
                  height: height_15,
                ),
                // textFieldTitle(
                //   keyAddress.tr ?? '',
                //   textAlign: TextAlign.start,
                //   color:  Colors.white,
                // ),
                // SizedBox(
                //   height: height_5,
                // ),
                placesMapText(),
              ],
            ),
          ).marginSymmetric(horizontal: margin_10);
        });
  }

  placesMapText() {
    return GooglePlaceAutoCompleteTextFieldd(
      focusNode: controller.addressFocusNode,
      validate: (value) => Validator.fieldChecker(value, keyAddress.tr),
      textEditingController: controller.addressTextController,
      inputDecoration: InputDecoration(
        hintText: keyAddress.tr,
        hintStyle: textStyleBody1().copyWith(
          fontSize: font_14,
          fontFamily: FontFamily.publicSans,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: margin_15),
        enabledBorder: DecoratedInputBorder(
          child: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius_5),
              borderSide: BorderSide(
                  color: Colors.grey.shade500,
                  style: BorderStyle.solid,
                  width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        border: DecoratedInputBorder(
          child: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius_5),
              borderSide: BorderSide(
                  color: Colors.grey.shade500,
                  style: BorderStyle.solid,
                  width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        disabledBorder: DecoratedInputBorder(
          child: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius_5),
              borderSide: BorderSide(
                  color: Colors.grey.shade500,
                  style: BorderStyle.solid,
                  width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        errorBorder: DecoratedInputBorder(
          child: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius_5),
              borderSide: BorderSide(
                  color: Colors.grey.shade500,
                  style: BorderStyle.solid,
                  width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        focusedBorder: DecoratedInputBorder(
          child: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius_5),
              borderSide: BorderSide(
                  color: Colors.grey.shade500,
                  style: BorderStyle.solid,
                  width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
        focusedErrorBorder: DecoratedInputBorder(
          child: OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius_5),
              borderSide: BorderSide(
                  color: Colors.grey.shade500,
                  style: BorderStyle.solid,
                  width: width_1)),
          shadow: BoxShadow(
            color: Colors.transparent,
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ),
      ),
      textStyle: textStyleBodyMedium()
          .copyWith(fontWeight: FontWeight.bold, color: appColor),
      debounceTime: 200,
      boxDecoration: BoxDecoration(
          border: Border(), borderRadius: BorderRadius.circular(radius_10)),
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

        controller.addressTextController.selection = TextSelection.fromPosition(
            TextPosition(offset: prediction.description!.length));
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
              Expanded(child: Text("${prediction.description ?? ""}"))
            ],
          ),
        );
      },
      isCrossBtnShown: true,
      placeType: PlaceType.geocode,
    );
  }

  countryDropDown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        textFieldTitle(keyCountry.tr),
        GestureDetector(
            onTap: () {
              showCountryPicker(
                context: Get.context!,
                showPhoneCode: true,
                onSelect: (Country country) {
                  controller.countryValue = country.name;
                  controller.update();
                },
              );
            },
            child: Container(
              height: height_50,
              width: Get.width,
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(radius_7)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextView(
                    textAlign: TextAlign.start,
                    text: controller.countryValue,
                    textStyle: textStyleBody1().copyWith(
                        fontSize: font_15, fontWeight: FontWeight.w400),
                  ),
                  Icon(Icons.keyboard_arrow_down_outlined)
                ],
              ).paddingOnly(top: margin_12, left: margin_12, right: margin_5),
            )).paddingOnly(top: margin_12),
      ],
    ).paddingOnly(top: margin_20);
  }

/*
  _addressTextField() {
    return TextFieldWidget(
      maxLength: 30,
      headingColors: colorWhite,
      tvHeading: keyAddress.tr,
      readOnly: false,
      radius: radius_7,
      inputType: TextInputType.streetAddress,
      contentPadding:
          EdgeInsets.symmetric(horizontal: margin_10, vertical: margin_15),
      textController: controllers.locationController,
      focusNode: controllers.addressFocusNode,
      inputAction: TextInputAction.next,
      courserColor: colorAppColor,
    )
        .paddingOnly(
          top: margin_7,
        )
        .paddingOnly(top: margin_15);
  }*/

  _firstName() {
    return TextFieldWidget(
            styleColor: appColor,
            radius: radius_5,
            headingColors: appColor,
            maxLength: 16,
            contentPadding: EdgeInsets.only(
                top: margin_13, bottom: margin_13, left: margin_10),
            // tvHeading: keyFirstName.tr,
            hint: keyFirstName.tr,
            hintStyle: TextStyle(color: appColor),
            textController: controller.firstNameController,
            inputFormatter: [
              FilteringTextInputFormatter.allow(RegExp('[A-Za-z]')),
              FilteringTextInputFormatter(
                  RegExp(
                      '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'),
                  allow: false),
            ],
            validate: (value) => Validator.fieldChecker(value, keyFirstName.tr),
            courserColor: appColor,
            focusNode: controller.firstNameFocusNode)
        .marginOnly(top: margin_20);
  }

  _lastName() {
    return TextFieldWidget(
            styleColor: appColor,
            radius: radius_5,
            headingColors: appColor,
            maxLength: 16,
            contentPadding: EdgeInsets.only(
                top: margin_13, bottom: margin_13, left: margin_10),
            hint: keyLastName.tr,
            hintStyle: TextStyle(color: appColor),
            inputFormatter: [
              FilteringTextInputFormatter.allow(RegExp('[A-Za-z]')),
              FilteringTextInputFormatter(
                  RegExp(
                      '(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'),
                  allow: false),
            ],
            textController: controller.lastNameController,
            validate: (value) => Validator.fieldChecker(value, keyLastName.tr),
            courserColor: colorAppColor,
            focusNode: controller.lastNameFocusNode)
        .marginOnly(top: margin_15);
  }

  _email() {
    return TextFieldWidget(
            styleColor: appColor,
            radius: radius_5,
            maxLength: 40,
            headingColors: appColor,
            // hint: keyEmail.tr,
            contentPadding: EdgeInsets.only(
                top: margin_13, bottom: margin_13, left: margin_10),
            hint: keyEmailAddress.tr,
            hintStyle: TextStyle(color: appColor),
            textController: controller.emailController,
            inputType: TextInputType.streetAddress,
            validate: (value) {
              if (value!.isEmpty)
                return keyEmailEmpty.tr;
              else if (!GetUtils.isEmail(value.trim()) ||
                  value.toString().contains(" "))
                return keyInvalidEmail.tr;
              else
                return null;
            },
            // readOnly: controller.isSocialFill.value == true ? false : true,
            readOnly: true,
            courserColor: colorAppColor,
            focusNode: controller.emailFocusNode)
        .marginOnly(top: margin_20, bottom: margin_5);
  }

  _phoneNumberTextField() => Obx(
        () => CountryPicker(
          textColor: appColor,
          dropDownColor: Colors.black,
          textStyle: TextStyle(color: appColor),
          enabled: controller.isSocialFill.value == true ? true : false,
          readOnly: controller.isSocialFill.value == true ? false : true,
          borderRadius: radius_7,
          fillColor: Colors.transparent,
          headingColor: appColor,
          selectedCountry: controller.selectedCountry.value,
          textController: controller.mobileNumberTextController,
          countryController: controller.countryController,
          focusNode: controller.mobileNumberFocusNode,
          isShadow: false,
          borderColor: true,
          onCountryChanged: (country) {
            controller.selectedCountry.value = country;
            controller.selectedCountry.refresh();
          },
        ),
      );

  _saveButton() {
    return MaterialButtonWidget(
      buttonColor: colorGreen,
      textColor: Colors.white,
      padding: 10,
      buttonRadius: radius_10,
      buttonText: controller.fromProfileSetup.value ? keyUpdate.tr : keySave.tr,
      onPressed: () {
        if (profileFormKey.currentState!.validate()) {
          controller.hitProfileSetUpApiCall();
        }
      },
    ).marginSymmetric(vertical: margin_30, horizontal: margin_10);
  }
}
