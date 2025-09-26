import 'package:geolocator/geolocator.dart';

import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:platform20/export.dart';

import '../model/countries_model.dart';

class ProfileController extends GetxController {
  RxList<FileDetails> selectedImage = <FileDetails>[].obs;

  // var selectedImage = <String>[].obs;

  var currentStep = 0.obs;

  PageController? pageController;

  void setStep(int step) {
    currentStep.value = step;
  }

  RxList<String> currencyProfileTypeItems =
      ['AED'.tr, 'USD'.tr, 'EUR'.tr, 'POUND'.tr].obs;
  RxString selectedProfileCurrencyTypeValue = 'AED'.tr.obs;

  RxString profileImage = "".obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController googleLinkController = TextEditingController();
  TextEditingController instagramController = TextEditingController();
  TextEditingController linkedInController = TextEditingController();
  TextEditingController facebookController = TextEditingController();
  TextEditingController webLinkController = TextEditingController();
  TextEditingController freshaLinkController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  TextEditingController mobileNumberTextController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController addressTextController = TextEditingController();

  ChooseRoleModel? selectedRole;
  FocusNode firstNameFocusNode = FocusNode();
  FocusNode instagramFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode lastNameFocusNode = FocusNode();
  FocusNode facebookFocusNode = FocusNode();
  FocusNode locationNameFocusNode = FocusNode();
  FocusNode googleLinkFocusNode = FocusNode();
  FocusNode dobFocusNode = FocusNode();
  FocusNode websiteFocusNode = FocusNode();
  FocusNode bioFocusNode = FocusNode();
  FocusNode freshaFocusNode = FocusNode();
  FocusNode mobileNumberFocusNode = FocusNode();
  FocusNode addressFocusNode = FocusNode();
  FocusNode locationFocusNode = FocusNode();
  FocusNode linkedInFocusNode = FocusNode();
  FocusNode webLinkFocusNode = FocusNode();
  RxBool isSocial = false.obs;

  List<CountriesListModel> countryList = [];
  late List<Country> filteredCountries;
  late List<Country> countryListed;
  late List<Country> countryListing;
  late Country selectedCountries;
  late Country country;
  RxString selectedDegree = "".obs;

  late Position position;
  String countryValue = "";
  RxInt selectedProfession = PHYSIOTHERAPIST.obs;
  String? selectedOption;

  RxString selectLanguage = ''.obs;
  CountriesListModel? selectedCountryFromList;
  var selectedValue;
  String selectedBloodValue = '';
  RxBool boolBloodValue = false.obs;
  RxBool boolGenderValue = false.obs;
  RxString selectCountry = ''.obs;
  final List<String> gender = ["Male", "Female", "Others"];
  var bloodGroup = ["O+", "O-", "A+", "A-", "B+", "B-", "AB+", "AB-"];
  DateTime selectedDate = DateTime(1970);
  String genderText = "";
  String bloodText = "";
  final preferenceManager = Get.find<PreferenceManger>();
  Rx<Country> selectedCountry = const Country(
    name: "United States",
    flag: "🇺🇸",
    code: "US",
    dialCode: "1",
    minLength: 10,
    maxLength: 10,
    nameTranslations: {},
  ).obs;

  RxBool isSocialFill = false.obs;
  RxBool fromProfileSetup = false.obs;

  @override
  void onInit() {
    if (Get.arguments != null) {
      fromProfileSetup.value = Get.arguments["argFromProfileSetup"] ?? false;
      selectCountry.value = Get.arguments["code"] ?? "";
      isSocialFill.value = Get.arguments["social"] ?? false;
    }
    getProfileData();
    super.onInit();
  }

  onReady() {
    if (Get.arguments != null) {
      fromProfileSetup.value = Get.arguments["argFromProfileSetup"] ?? false;
      selectCountry.value = Get.arguments["code"] ?? "";
      isSocialFill.value = Get.arguments["social"] ?? false;
    }
    super.onReady();
  }

  updateImageFile(Future<PickedFile?> imagePath) async {
    PickedFile? file = await imagePath;
    if (file != null) {
      profileImage.value = file.path;
      update();
    }
  }

  hitProfileSetUpApiCall() async {
    customLoader.show(Get.overlayContext!);
    try {
      MultipartFile? profileMultipartImage;
      if (profileImage.value != "" && !profileImage.contains("http")) {
        profileMultipartImage = await MultipartFile.fromFile(profileImage.value,
            filename: profileImage.value);
      }

      var requestModal = {
        "User[first_name]": firstNameController.text.trim(),
        "User[last_name]": lastNameController.text.trim(),
        "User[email]": emailController.text.trim(),
        "User[address]": addressTextController.text.trim(),
        "User[country_code]":
            "+" + selectedCountry.value.dialCode.toString().replaceAll("+", ""),
        "User[contact_no]": mobileNumberTextController.text,
        "User[date_of_birth]": dobController.text,
        "User[country]": countryValue,
        "User[profile_file]": profileMultipartImage,
        "User[location]": addressTextController.text,
        "User[latitude]": latitude,
        "User[longitude]": longitude,
      };

      final response = DioClient().post("/api/user/profile-setup",
          data: FormData.fromMap(requestModal), skipAuth: false);
      SignupResponseModel signUpResModel =
          SignupResponseModel.fromJson(await response);

      saveDataToLocalStorage(signUpResModel);
      customLoader.hide();

      if (fromProfileSetup.value == false) {
        Get.offAllNamed(AppRoutes.mainScreen);
        showInSnackBar(message: "Profile Setup Successfully");
      } else {
        Get.offAllNamed(AppRoutes.profileViewScreenRoute);
        showInSnackBar(message: signUpResModel.message.toString());
      }
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/user/profile-setup"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  List<OrderType> listType = [
    OrderType(id: 1, title: "Male"),
    OrderType(id: 2, title: "Female"),
    OrderType(id: 3, title: "Other"),
  ].obs;

  SignupResponseModel signUpResponseModel = SignupResponseModel();

  saveDataToLocalStorage(SignupResponseModel value) {
    PreferenceManger().saveRegisterData(value);
    signUpData = value;
    PreferenceManger().saveAuthToken(value.accessToken);
  }

  final PreferenceManger preferenceManger = Get.put(PreferenceManger());

  getProfileData() async {
    preferenceManger.getSavedLoginData().then((value) {
      if (value != null) {
        signUpResponseModel = value;
        profileImage.value = signUpResponseModel.detail?.profileFile != null
            ? signUpResponseModel.detail?.profileFile ?? ''
            : '';
        emailController.text = signUpResponseModel.detail?.email ?? '';
        mobileNumberTextController.text =
            signUpResponseModel.detail?.contactNo ?? '';
        locationController.text = signUpResponseModel.detail?.roleId == 2
            ? signUpResponseModel.detail?.address ?? ""
            : signUpResponseModel.detail?.location ?? "";
        countryValue = signUpResponseModel.detail!.country ?? "";
        countryController.text = signUpResponseModel.detail?.countryCode ?? "";
        isSocial.value = signUpResponseModel.detail?.isSocial;
        bioController.text = signUpResponseModel.detail?.bio ?? '';
        webLinkController.text = signUpResponseModel.detail?.websiteLink ?? '';
        selectedImage.value = signUpResponseModel.detail?.fileDetails ?? [];
        print(selectedImage.length);
        print(selectedImage.length);

        freshaLinkController.text =
            signUpResponseModel.detail?.freshaLink ?? '';
        googleLinkController.text =
            signUpResponseModel.detail?.googleLink ?? '';
        instagramController.text =
            signUpResponseModel.detail?.instagramLink ?? '';
        facebookController.text =
            signUpResponseModel.detail?.facebookLink ?? '';
        linkedInController.text =
            signUpResponseModel.detail?.linkedinLink ?? '';
        firstNameController.text = signUpResponseModel.detail?.firstName ?? '';
        lastNameController.text = signUpResponseModel.detail?.lastName ?? '';
        addressTextController.text = signUpResponseModel.detail?.address ?? '';
        selectedProfileCurrencyTypeValue.value =
            signUpResponseModel.detail?.currency ?? 'AED';
        getCountry(countryCode: signUpResponseModel.detail?.countryCode);
        dobController.text = fromProfileSetup.value == true
            ? ''
            : DateFormat("yyyy-MM-dd").format(DateTime.tryParse(
                        signUpResponseModel.detail?.dateOfBirth ?? "") ??
                    DateTime.now()) ??
                '';
        update();
      }
    });
  }

  getCountry({countryCode}) {
    countries.forEach(
      (element) {
        if (element.dialCode.toString() ==
            countryCode.toString().replaceAll("+", "")) {
          selectedCountry.value = element;
          selectedCountry.refresh();
        }
      },
    );
  }

  Future getGeoLocationPosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    customLoader.show(Get.overlayContext);
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      customLoader.hide();

      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        customLoader.hide();

        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      customLoader.hide();
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    return await Geolocator.getCurrentPosition();
  }

  var latitude;
  var longitude;

  Future openFilePicker() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: [
          'jpg',
          'jpeg',
          'png',
          'pdf',
        ]);
    if (result != null) {
      int bankTotalImages = selectedImage.value.length + result.files.length;
      if (result.files.length <= 3 && bankTotalImages <= 3) {
        result.files.forEach((element) {
          selectedImage.value
              .add(FileDetails(imageId: "", imageUrl: element.path!));
        });
      } else {
        toast("Maximum 3 document should be uploaded");
      }
      selectedImage.refresh();
    }
  }

  //  updateImageFile(Future<PickedFile?> imagePath) async {
  //     PickedFile? file = await imagePath;
  //     if (file != null) {
  //       profileImage.value = file.path;
  //       update();
  //     }
  //   }

  Future<void> updateImageDoc(bool isFromGallery, BuildContext context) async {
    final ImagePicker _picker = ImagePicker();
    List<XFile>? files = [];
    if (isFromGallery) {
      files = await _picker.pickMultiImage(imageQuality: 100);
    } else {
      final XFile? file = await _picker.pickImage(
          source: ImageSource.camera, imageQuality: 100);
      if (file != null) {
        files.add(file);
      }
    }
    if (files.isNotEmpty) {
      int bankTotalImages = selectedImage.length + files.length;
      if (files.length <= 3 && bankTotalImages <= 3) {
        for (var file in files) {
          selectedImage.add(FileDetails(
              imageId: "",
              imageUrl: file.path)); // Add each FileDetails object to the list
        }
      } else {
        toast("Maximum 3 documents should be uploaded");
        return;
      }
      selectedImage.refresh();
      update();
    }
  }

  void launchURL(url) async {
    print('$url');
    try {
      await launchUrl(Uri.parse(url));
    } catch (e) {}
  }

  hitProviderProfileSetUpApiCall() async {
    customLoader.show(Get.overlayContext!);

    List<MultipartFile>? carImages = [];

    try {
      MultipartFile? profileMultipartImage;
      if (profileImage.value != "" && !profileImage.contains("http")) {
        profileMultipartImage = await MultipartFile.fromFile(profileImage.value,
            filename: profileImage.value);
      }
      Future.forEach(selectedImage.value, (element) async {
        if (fromProfileSetup.value == true) {
          if (!element.imageUrl.contains("http")) {
            carImages.add(await MultipartFile.fromFile(element.imageUrl,
                filename: element.imageUrl));
            print('internal     ${carImages}');
            print('internal     ${carImages.length}');
          }
        } else {
          carImages.add(await MultipartFile.fromFile(element.imageUrl,
              filename: element.imageUrl));
        }
      }).whenComplete(() async {
        var requestModal = {
          "User[first_name]": firstNameController.text.trim(),
          "User[last_name]": lastNameController.text.trim(),
          "User[email]": emailController.text.trim(),
          "User[longitude]": "",
          "User[latitude]": "",
          "User[contact_no]": mobileNumberTextController.text,
          "User[country_code]": "+" +
              selectedCountry.value.dialCode.toString().replaceAll("+", ""),
          "User[location]": locationController.text.trim(),
          "User[profile_file]": profileMultipartImage,
          "User[bio]": bioController.text.trim(),
          "User[user_documents][]": carImages,
          "User[website_link]": webLinkController.text.trim(),
          "User[fresha_link]": freshaLinkController.text.trim(),
          "User[google_link]": googleLinkController.text.trim(),
          "User[instagram_link]": instagramController.text.trim(),
          "User[facebook_link]": facebookController.text.trim(),
          "User[linkedin_link]": linkedInController.text.trim(),
          "User[currency]": selectedProfileCurrencyTypeValue.value == "POUND"
              ? "GBP"
              : selectedProfileCurrencyTypeValue.value,
        };
        FormData i = FormData.fromMap(requestModal);
        customLoader.hide();
        final response = DioClient().post("/api/user/provider-profile-update",
            data: i, skipAuth: false);
        SignupResponseModel signUpResModel =
            SignupResponseModel.fromJson(await response);

        saveDataToLocalStorage(signUpResModel);
        customLoader.hide();
        if (signUpResModel.detail?.isApproved == 1) {
          Get.offAllNamed(AppRoutes.mainScreenProvider);
        } else {
          underReviewDialog();
        }

        showInSnackBar(message: "${signUpResModel.message.toString()}");
      });
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/provider-profile-update"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  MessageResponseModel messageResponseModel = MessageResponseModel();

  hitApiImageDelete({imageID, index}) async {
    try {
      final response = DioClient().get("/api/user/provider-document-delete",
          queryParameters: {'id': imageID}, skipAuth: false);

      messageResponseModel = MessageResponseModel.fromJson(await response);

      selectedImage.removeAt(index);

      update();
    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/type-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  @override
  void dispose() {
    customLoader.hide();
    super.dispose();
  }
}

class OrderType {
  var title;
  var id;

  OrderType({this.id, this.title});
}
