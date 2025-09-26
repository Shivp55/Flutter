import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';
import 'package:platform20/app/service_provider_app/services/controllers/service_screen_controller_provider.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';
import 'package:platform20/app/service_provider_app/services/models/service_type_list_res_model.dart';
import 'package:flutter/foundation.dart';
import '../../../../export.dart';

class AddServiceControllerProvider extends GetxController {
  TextEditingController addressTextController = TextEditingController();

  int maxImages = 10;

  @override
  void onInit() {
    _getArg();
    super.onInit();
  }



  Future<void> multiImagePickerGallery() async {
    images.clear(); // Clear existing images

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.image,
    );
    bool invalidType=false;
    if (result == null || result.files.isEmpty) return;
    Set<String> allowedExtensions = {'jpg', 'jpeg', 'png'};
    for (var element in result.files) {
      if (element.path != null) {
        String filePath = element.path!.toLowerCase();
        String? extension = filePath.split('.').last;
        if (allowedExtensions.contains(extension)) {
          if (mediaPicture.length < maxImages) {
            mediaPicture.add(ServiceImage(url: element.path!));  // Add the file path to the list
          } else {
            showInSnackBar(message: 'Maximum 10 images limit reached!');
            break;
          }
        } else {
          invalidType=true;
        }
      }
    }
    if(invalidType){
      showInSnackBar(message: 'Only jpg, jpeg, png images are allowed!');
    }
    await Future.wait(mediaPicture.map((element) async {
      if (!(element.url.toString().trim().contains('http'))) {
        images.add(await dio.MultipartFile.fromFile(
          element.url ?? "service image",
          filename: element.url,
        ));
      }
    }));

    return;
  }

  Future<void> multiImagePicker() async {
    images.clear();
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png']);
    if (result != null && result.files.length>0) {
      // Add selected file paths to the mediaPicture list
      for (var element in result.files) {
        if(mediaPicture.length<maxImages){
          mediaPicture.add(ServiceImage(url:element.path!));  // Add the file path to the list
        }else{
          showInSnackBar(message: 'Maximum 10 images limit reached !');
        }
      }

      await Future.forEach(mediaPicture, (element) async {
        if(!(element.url.toString().trim().contains('http'))){
          images.add(await dio.MultipartFile.fromFile(element.url??"service image", filename: element.url));
        }
      });

    }
    return;
  }


  updateImageFile(Future<PickedFile?> imagePath) async {
    PickedFile? file = await imagePath;
    images.clear();
    if (file != null && mediaPicture.length < maxImages) {
      mediaPicture.add( ServiceImage(url: file.path));
      await Future.forEach(mediaPicture, (element) async {
        images.add(await dio.MultipartFile.fromFile(element.url??"", filename: element.url));
      });
    }else{
      showInSnackBar(message: 'Maximum 10 images to be upload');
    }
  }


  RxList<ServiceImage> mediaPicture = <ServiceImage>[].obs;
  SignupResponseModel signUpResponseModel = SignupResponseModel();
  @override
  void onReady() {
    _hitServiceTypeListApi();
    getCurrencyInfo();
    super.onReady();
  }
  getCurrencyInfo(){
    preferenceManger.getSavedLoginData().then((value) {
      if(value != null){
        signUpResponseModel = value;
        selectedCurrencyTypeValue.value =  signUpResponseModel.detail?.currency?? "";
      }
    });}

  RxnString serviceTypeId = RxnString();
  RxnString selectedOption = RxnString();
  Rx<ServiceList> serviceDetail = ServiceList().obs;

  _getArg() {
    if (Get.arguments != null) {
      serviceDetail.value = Get.arguments["serviceDetail"];
      serviceNameTxtController.text = serviceDetail.value.title ?? '';
      serviceTimeTxtController.text = serviceDetail.value.duration ?? '';
      servicePriceTxtController.text = serviceDetail.value.price ?? "";
      serviceDepositTxtController.text = serviceDetail.value.deposit ?? "";
      descriptionTxtController.text = serviceDetail.value.description ?? "";
      addressTextController.text = serviceDetail.value.address ?? "";
      if(serviceDetail.value.images!=null&&(serviceDetail.value.images?.length??0)>0){
        for (ServiceImage image in serviceDetail.value.images??[]) {
          mediaPicture.add(image ?? ServiceImage());
        }
      }
    }
  }


  final formKey = GlobalKey<FormState>();
  TextEditingController serviceTimeTxtController = TextEditingController();
  TextEditingController servicePriceTxtController = TextEditingController();
  TextEditingController serviceDepositTxtController = TextEditingController();
  TextEditingController serviceNameTxtController = TextEditingController();
  TextEditingController descriptionTxtController = TextEditingController();
  ServiceTypeList serviceTypeList = ServiceTypeList();
  FocusNode serviceTimeTxtFocusNode = FocusNode();
  FocusNode serviceNameTxtFocusNode = FocusNode();
  FocusNode serviceDepositTxtFocusNode = FocusNode();
  FocusNode servicePriceTxtFocusNode = FocusNode();
  FocusNode descriptionTxtFocusNode = FocusNode();
  FocusNode addressFocusNode = FocusNode();
  RxList<ServiceTypeList> serviceList = <ServiceTypeList>[].obs;
  List<dio.MultipartFile> images = [];

  RxList<String> currencyTypeItems = [
    'AED'.tr,
    'USD'.tr,
    'EUR'.tr,
    'POUND'.tr
  ].obs;
  RxString selectedCurrencyTypeValue = 'AED'.tr.obs;

  var latitude;
  var longitude;

  addServiceApi() async {
    customLoader.show(Get.overlayContext);
    var reqBody = {
      "Service[title]": serviceNameTxtController.text.trim(),
      "Service[category_id]": serviceTypeId,
      "Service[price]": servicePriceTxtController.text.trim(),
      "Service[deposit]": serviceDepositTxtController.text.trim(),
      "Service[duration]": serviceTimeTxtController.text.trim(),
      "Service[description]": descriptionTxtController.text.trim(),
      "Service[image][]": images,
      "Service[address]": addressTextController.text.trim(),
      "Service[latitude]": latitude,
      "Service[longitude]": longitude,
      "Service[currency]": selectedCurrencyTypeValue.value == "AED" ? 0 :selectedCurrencyTypeValue.value == "USD" ? 1:selectedCurrencyTypeValue.value == "EUR" ?2 :3,
    };
    print('reqBody $reqBody');
    try {
      await DioClient()
          .post(
        "/api/service/create",
        data: FormData.fromMap(reqBody),
        skipAuth: false,
      ).then((value) {

        Get.back();
        Get.find<ServiceScreenControllerProvider>().hitServiceListApi();
        customLoader.hide();
      }).onError((error, stackTrace) {
        images.clear();
        mediaPicture.clear();
        showInSnackBar(message: 'Service Already exist.');
       // showInSnackBar(message: '');
        customLoader.hide();

      });
    } catch (e, str) {

      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/my"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  updateServiceApi() async {
    customLoader.show(Get.overlayContext);

    var reqBody = {
      "Service[category_id]": serviceTypeId,
      "Service[title]": serviceNameTxtController.text.trim(),
      "Service[price]": servicePriceTxtController.text.trim(),
      "Service[duration]": serviceTimeTxtController.text.trim(),
      "Service[deposit]": serviceDepositTxtController.text.trim(),
      "Service[description]": descriptionTxtController.text.trim(),
      "Service[image][]": images,
      "Service[address]": addressTextController.text.trim(),
      "Service[latitude]": latitude,
      "Service[longitude]": longitude,
      "Service[currency]": selectedCurrencyTypeValue.value == "AED" ? 0 :selectedCurrencyTypeValue.value == "USD" ? 1:selectedCurrencyTypeValue.value == "EUR" ?2 :3,
    };

    try {
      await DioClient()
          .post(
        "/api/service/update",
        data: FormData.fromMap(reqBody),
        queryParameters: {'id': serviceDetail.value.id},
        skipAuth: false,
      )
          .then((value) {
        if (value != null) {
          Get.back();
          Get.back();
          Get.find<ServiceScreenControllerProvider>().hitServiceListApi();
        }
        customLoader.hide();
      }).onError((error, stackTrace) {
        print('stackTrace $stackTrace');
        customLoader.hide();
      });
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/add"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  deleteImage({id}) async {
    customLoader.show(Get.overlayContext);
    try {
      final response = DioClient().get("/api/service/delete-image",
          queryParameters: {'id': id}, skipAuth: false);
      MessageResponseModel messageResponseModel =
          MessageResponseModel.fromJson(await response);
      // Get.back();
      customLoader.hide();
      showInSnackBar(message: messageResponseModel.message!);
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/add"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  _hitServiceTypeListApi() async {
    try {
      final response = DioClient().get("/api/service/category-list",
          queryParameters: {'type_id': 0}, skipAuth: false);
      ServiceTypeListResModel serviceTypeListResModel =
          ServiceTypeListResModel.fromJson(await response);
      serviceList.value = serviceTypeListResModel.list ?? [];

      if (serviceDetail.value.id != null) {
        serviceList.forEach((element) {
          if (element.id == serviceDetail.value.categoryId) {
            selectedOption.value = element.title;
            serviceTypeId.value = element.id.toString();
            print(selectedOption);
            print(serviceTypeId);
          }
        });
      }
    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/type-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
