/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:dotted_border/dotted_border.dart';
import 'package:google_places_flutter/model/place_type.dart';
import 'package:google_places_flutter/model/prediction.dart';

import '../../../../../export.dart';
import '../../../core/widgets/country_picker.dart';
import '../../../core/widgets/custom_google_places.dart';

class ProfileSetupProviderScreen extends GetView<ProfileController> {
  final GlobalKey<FormState> profileFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> profile2FormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> profile3FormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: true,
        // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        // floatingActionButton: _saveButton(),
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    ic_background,
                  ))),
          child: _body(),
        ));
  }

  _body() {
    return Container(
      width: Get.width,
      height: Get.height,
      padding: MediaQuery.viewInsetsOf(Get.context!),
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(
            'assets/icons/backImagee.png',
          ),
        ),
      ),
      child: Column(
        children: [//
          // Auth Header
          Obx((){
            return authHeader(
              onTapp: () {
                if (controller.fromProfileSetup.value == true) {
                  Get.back();
                } else {
                  Get.offAllNamed(AppRoutes.logIn);
                }
              },
              textt: controller.fromProfileSetup.value == true ? keyEditProfile.tr : keyProfileSetup.tr,
            ).paddingOnly(left: margin_20, top: 20);
          }),

          // Step Markers
          Obx(() => _stepMarkers()),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  _profileWidget(),
                  Obx(() {
                    controller.pageController = PageController(initialPage: controller.currentStep.value);
                    return SizedBox(
                      height: controller.currentStep.value == 0 ? Get.height:Get.height/1.2,
                      child: PageView(
                        controller: controller.pageController,
                         physics: NeverScrollableScrollPhysics(),
                        onPageChanged: (index) {},
                        children: [
                          _form(),
                          _form2(),
                          _form3(),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //after that
  Widget _stepMarkers() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return _stepMarkerWithLine(index);
      }),
    ).paddingOnly(top: margin_40, bottom: margin_20);
  }

  Widget _stepMarkerWithLine(int index) {
    bool isActive = index == controller.currentStep.value;
    bool isComplete = index < controller.currentStep.value;

    return Row(
      children: [
        AssetImageWidget(
          imageUrl: 'assets/icons/check.png',
          imageWidth: height_17,
          imageHeight: height_17,
          color: isActive ? Colors.blue : (isComplete ? Colors.green : Colors.white),
        ).paddingOnly(right: margin_5),
        Text(
          'Step ${index + 1}', // Step number
          style: TextStyle(
            color: isActive ? Colors.blue : (isComplete ? Colors.green : Colors.white),
            fontSize: font_14,
            fontFamily: 'PublicSans',
            fontWeight: FontWeight.bold,
          ),
        ),
        if (index < 2)
          Container(
            width: 40.0,
            height: 2.0,
            color: isComplete ? Colors.green : Colors.white,
          ).paddingSymmetric(horizontal: margin_10),
      ],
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
            File(controller.profileImage.value),
          ),
        ),
      );

  _profileWidget() => Container(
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
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_100), color: Colors.transparent),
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
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _firstName(),
                _lastName(),
                _email(),
                SizedBox(
                  height: height_10,
                ),
                Row(children: [
                  textFieldTitle(
                    keyPhoneNumber2.tr,
                    textAlign: TextAlign.start,
                    color: Colors.white,
                  ),
                  TextView(
                    text: '*',
                    textAlign: TextAlign.center,
                    textStyle: textStyleBodyLarge().copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: font_14,
                      color: Colors.red,
                    ),
                  ),
                ]).paddingOnly(bottom: margin_5),
                _phoneNumberTextField(),
                SizedBox(height: height_10),
                Row(children: [
                  textFieldTitle(
                      'Address',
                      textAlign: TextAlign.start,
                      color: Colors.white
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
            Row(children: [
              textFieldTitle(
                'Select Currency',
                textAlign: TextAlign.start,
                color: Colors.white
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
               reuseAbleDropDown(items: controller.currencyProfileTypeItems,selectedValue: controller.selectedProfileCurrencyTypeValue,dropDownColor: Colors.white),
                _saveButton(),
              ],
            ),
          ).marginSymmetric(horizontal: margin_10);
        });
  }

  _form2() {
    return GetBuilder(
        init: controller,
        builder: (controller) {
          return Form(
            key: profile2FormKey,
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bio(),
                _webLink(),

                Row(children: [
                  textFieldTitle(
                    'Documents (Passport or Emirates ID)',
                    textAlign: TextAlign.start,
                    color: Colors.white,
                  ).paddingOnly(right: margin_3),
                  GestureDetector(
                    onTap: () {
                      Get.dialog(
                        AlertDialog(
                          title: Text('Important'),
                          content: Text('Please upload your Valid Emirates ID or Passport.'),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () {
                                Get.back(); // Close the dialog
                              },
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: AssetImageWidget(
                      imageUrl: 'assets/icons/info.png',
                      imageWidth: height_12,
                      imageHeight: height_12,
                    ),
                  ).paddingOnly(top: margin_2)
                ]).paddingOnly(top: margin_15, bottom: margin_10),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      onTap: () async {
                        Get.bottomSheet(
                          ImagePickerDialogWidget(
                            galleryFunction: () {
                              Get.back();
                              controller.updateImageDoc(true,Get.context!);
                            },
                            cameraFunction: () {
                              Get.back();
                              controller.updateImageDoc(false,Get.context!);
                            },
                            title: keyMyProfile.tr,
                          ),
                        );
                        // controller.openFilePicker();
                      },
                      child: Container(
                          height: height_100,
                          width: height_100,
                          child: DottedBorder(
                            borderType: BorderType.RRect,
                            dashPattern: [5, 4, 5, 5],
                            radius: Radius.circular(5),
                            color: colorAppColor,
                            strokeWidth: 1,
                            child: Align(
                                alignment: Alignment.center,
                                child: AssetImageWidget(
                                  imageUrl: 'assets/icons/upload.png',
                                  imageHeight: height_30,
                                  color: colorAppColor,
                                )),
                          )),
                    ),
                    SizedBox(
                      width: margin_20,
                    ),
                    Expanded(
                      child: Container(
                        height: height_100,
                        width: Get.width,
                        child: Obx(() => ListView.builder(
                              physics: AlwaysScrollableScrollPhysics(),
                              itemCount: controller.selectedImage.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return Stack(
                                  alignment: Alignment.topRight,
                                  children: [
                                    controller.selectedImage[index].imageUrl.contains("http")
                                        ? controller.selectedImage[index].imageUrl.contains("pdf")
                                            ? InkWell(
                                                onTap: () {
                                                  controller.launchURL(controller.selectedImage[index].imageUrl);
                                                },
                                                child: AssetImageWidget(
                                                  imageUrl: 'assets/icons/pdficon.png',
                                                  imageHeight: height_100,
                                                  imageWidth: height_100,
                                                ),
                                              )
                                            : NetworkImageWidget(imageWidth: height_100, imageHeight: height_100, imageurl: controller.selectedImage[index].imageUrl)
                                                .marginOnly(right: margin_10)
                                        : controller.selectedImage[index].imageUrl.contains("pdf")
                                            ? InkWell(
                                                onTap: () {
                                                  controller.launchURL(controller.selectedImage[index].imageUrl);
                                                },
                                                child: AssetImageWidget(
                                                  imageUrl: 'assets/icons/pdficon.png',
                                                  imageHeight: height_100,
                                                  imageWidth: height_100,
                                                ),
                                              ).paddingOnly(right: margin_5)
                                            : Image.file(
                                                File(controller.selectedImage[index].imageUrl),
                                                fit: BoxFit.fill,
                                                height: height_100,
                                                width: height_100,
                                              ).marginOnly(right: margin_15),
                                    InkWell(
                                      onTap: () {
                                        if (controller.selectedImage[index].imageUrl.toString().contains('http')) {
                                          controller.hitApiImageDelete(imageID: controller.selectedImage[index].id, index: index);
                                        } else {
                                          controller.selectedImage.removeAt(index);
                                        }
                                      },
                                      child: Icon(Icons.close, color: colorAppColor).marginOnly(
                                        right: margin_10,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            )),
                      ),
                    )
                  ],
                ).paddingOnly(bottom: margin_5),
                // textFieldTitle(
                //   'Skills',
                //   color: Colors.black,
                // ).paddingOnly(top: margin_15, bottom: margin_10),
                _freshaLink(),
                _saveButton(),
              ],
            ).marginSymmetric(horizontal: margin_10),
          );
        });
  }

  _form3() {
    return GetBuilder(
        init: controller,
        builder: (controller) {
          return Form(
            key: profile3FormKey,
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
             // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _googleLink(),
                _instagramLink(),
                _facebookLink(),
                _linkedInLink(),
                _saveButton(),
              ],
            ).marginSymmetric(horizontal: margin_10),
          );
        });
  }

  // _locationTextField() {
  //   return TextFieldWidget(
  //     maxLength: 30,
  //     showStar: true,
  //     tvHeading: keyAddress.tr,
  //     radius: radius_7,
  //     inputType: TextInputType.streetAddress,
  //     contentPadding: EdgeInsets.symmetric(horizontal: margin_10, vertical: margin_15),
  //     textController: controller.locationController,
  //     focusNode: controller.locationNameFocusNode,
  //     validate: (String? value) {
  //       return FieldChecker.fieldChecker(value: value?.trim() ?? "", message: keyAddress.tr);
  //     },
  //     inputAction: TextInputAction.next,
  //     courserColor: colorAppColor,
  //   ).paddingOnly(top: margin_7);
  // }

  placesMapText() {
    return GooglePlaceAutoCompleteTextFieldd(

      focusNode: controller.locationFocusNode,
      validate: (value) => Validator.fieldChecker(value, keyAddress.tr),
      textEditingController: controller.locationController,
      inputDecoration: InputDecoration(
        hintText: keyAddress.tr,
        hintStyle: textStyleBody1().copyWith(
          fontSize: font_14,
          fontFamily: FontFamily.publicSans,
          color: Colors.white,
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
          .copyWith(fontWeight: FontWeight.bold, color: Colors.white),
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
        controller.locationController.text = prediction.description ?? "";

        controller.locationController.selection = TextSelection.fromPosition(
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

  _firstName() {
    return TextFieldWidget(
            radius: radius_5,
            maxLength: 50,
            showStar: true,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyFirstName.tr,
            textController: controller.firstNameController,
            validate: (value) => Validator.fieldChecker(value, keyFirstName.tr),
            courserColor: colorAppColor,
            focusNode: controller.firstNameFocusNode)
        .marginOnly(top: margin_15);
  }

  _googleLink() {
    return TextFieldWidget(
            radius: radius_5,
            maxLength: 50,

            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyGoogleLink.tr,
            textController: controller.googleLinkController,
            validate: (value) => Validator.validateWebsite(value, keyGoogleLink.tr),
            courserColor: colorAppColor,
            focusNode: controller.googleLinkFocusNode)
        .marginOnly(top: margin_15);
  }

  _instagramLink() {
    return TextFieldWidget(
            radius: radius_5,
            maxLength: 50,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyInstagram.tr,
            textController: controller.instagramController,
            validate: (value) => Validator.validateWebsite(value, keyFirstName.tr),
            courserColor: colorAppColor,
            focusNode: controller.instagramFocusNode)
        .marginOnly(top: margin_15);
  }

  _linkedInLink() {
    return TextFieldWidget(
            radius: radius_5,
            maxLength: 50,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyLinkedIn.tr,
            textController: controller.linkedInController,
            validate: (value) => Validator.validateWebsite(value, keyFirstName.tr),
            courserColor: colorAppColor,
            focusNode: controller.linkedInFocusNode)
        .marginOnly(top: margin_15);
  }

  _facebookLink() {
    return TextFieldWidget(
            radius: radius_5,
            maxLength: 50,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyFacebook.tr,
            textController: controller.facebookController,
            validate: (value) => Validator.validateWebsite(value, keyFirstName.tr),
            courserColor: colorAppColor,
            focusNode: controller.facebookFocusNode)
        .marginOnly(top: margin_15);
  }

  _webLink() {
    return TextFieldWidget(
            radius: radius_5,
            maxLength: 50,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyWebLink.tr,
            textController: controller.webLinkController,
            validate: (value) => Validator.validateWebsite(value, keyWebLink.tr),
            courserColor: colorAppColor,
            focusNode: controller.webLinkFocusNode)
        .marginOnly(top: margin_15);
  }

  _freshaLink() {
    return TextFieldWidget(
            radius: radius_5,
            maxLength: 50,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyFreshaLink.tr,
            textController: controller.freshaLinkController,
            validate: (value) => Validator.validateWebsite(value, keyFreshaLink.tr),
            courserColor: colorAppColor,
            focusNode: controller.freshaFocusNode)
        .marginOnly(top: margin_15);
  }

  _lastName() {
    return TextFieldWidget(
            showStar: true,
            radius: radius_5,
            maxLength: 50,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyLastName.tr,
            textController: controller.lastNameController,
            validate: (value) => Validator.fieldChecker(value, keyLastName.tr),
            courserColor: colorAppColor,
            focusNode: controller.lastNameFocusNode)
        .marginOnly(top: margin_15);
  }

  _email() {
    return TextFieldWidget(
            radius: radius_5,
            showStar: true,
            maxLength: 40,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyEmailAddress.tr,
            textController: controller.emailController,
            validate: (value) {
              if (value!.isEmpty)
                return keyEmailEmpty.tr;
              else if (!GetUtils.isEmail(value.trim()) || value.toString().contains(" "))
                return keyInvalidEmail.tr;
              else
                return null;
            },
            readOnly: true,
            courserColor: colorAppColor,
            focusNode: controller.emailFocusNode)
        .marginOnly(top: margin_15);
  }

  _phoneNumberTextField() => Obx(
        () => CountryPicker(
          enabled: controller.isSocial.value == true ? true : false,
          readOnly: controller.isSocial.value == true ? false : true,
          borderRadius: radius_7,
          fillColor: Colors.transparent,
          headingColor: colorWhite,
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

  _bio() {
    return TextFieldWidget(
            minLine: 3,
            maxline: 5,
            radius: radius_5,
            contentPadding: EdgeInsets.only(top: margin_13, bottom: margin_13, left: margin_10),
            tvHeading: keyBio.tr,
            textController: controller.bioController,
            focusNode: controller.bioFocusNode)
        .marginOnly(top: margin_15);
  }

  _saveButton() {
    return Obx(
      () => MaterialButtonWidget(
          buttonColor: colorAppColors,
          padding: 10,
          buttonRadius: radius_10,
          buttonText: controller.selectedRole?.roleType == 2
              ? keySave.tr
              : controller.currentStep.value == 2
                  ? keySave.tr
                  : keyNext.tr,
          onPressed: () {
            if (controller.currentStep.value == 0) {
              if (profileFormKey.currentState!.validate()) {
                controller.currentStep.value++;
                controller.pageController?.animateToPage(
                  controller.currentStep.value,
                  curve: Curves.decelerate,
                  duration: const Duration(milliseconds: 300),
                );
              }
            } else if (controller.currentStep.value == 1) {
              if (profile2FormKey.currentState!.validate()) {
                if (controller.selectedImage.isNotEmpty) {
                  controller.currentStep.value++;
                  controller.pageController?.animateToPage(
                    controller.currentStep.value,
                    curve: Curves.decelerate,
                    duration: const Duration(milliseconds: 300),
                  );
                } else {
                  toast(keySelectCertificates.tr);
                }
              }
            } else if (controller.currentStep.value == 2) {
              if (profile3FormKey.currentState!.validate()) {
                controller.hitProviderProfileSetUpApiCall();
              }
            }
          }).paddingOnly(top: margin_15),
    );
  }
}

class Document {
  var id;
  var file;

  Document({
    this.id,
    this.file,
  });

  factory Document.fromJson(Map<String, dynamic> json) => Document(
        id: json["id"],
        file: json["file"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "file": file,
      };
}
