import 'package:platform20/app/service_provider_app/services/models/freelance_list_response_model.dart';

import '../../../../export.dart';
import '../../../service_provider_app/services/models/service_list_res_model.dart';

class FreelancersListController extends GetxController {
  @override
  void onInit() {
    _getArg();
    super.onInit();
  }

  RxString comingFromNurse = ''.obs;
  var comingRating;
  var comingLatitude;
  var comingLongitude;
  RxBool isFromFilterList = false.obs;
  FreelanceListResponseModel freelanceListResponseModel =
      FreelanceListResponseModel();

  _getArg() {
    print("Get.arguments ${Get.arguments}");
    if (Get.arguments != null) {
      comingFromNurse.value = Get.arguments["title"] ??'';
      comingRating = Get.arguments["rating"] ;
      comingLatitude = Get.arguments["latitude"] ??"";
      comingLongitude = Get.arguments["longitude"] ??"";
      isFromFilterList.value = Get.arguments["isFromFilterList"] ?? false;
    }

  }

  @override
  onReady() {
    paginateItemsList();
    hitFreelancersListingApi();
    super.onReady();
  }

  RxList<FreelanceListDataModel> services = <FreelanceListDataModel>[].obs;
  RxInt page = 0.obs;

  hitFreelancersListingApi() async {

    if (page.value == 0) {
      customLoader.show(Get.overlayContext);
    }
    try {
      await DioClient()
          .get("/api/user/service-provider-list",
              queryParameters: {
                "page": page.value,
                "title": comingFromNurse.value??"",
                "rating":  comingRating??"",
                "latitude": comingLatitude??"",
                "longitude": comingLongitude??"",
              },

              skipAuth: false)
          .then((value) {
        if (value != null) {
          freelanceListResponseModel =
              FreelanceListResponseModel.fromJson(value);
        }
      }).onError((error, stackTrace) {});

      if (page.value == 0) {
        services.clear();
      }
      services.addAll(freelanceListResponseModel.list ?? []);

      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/service-provider-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  ScrollController scrollController = ScrollController();

  paginateItemsList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (page.value < freelanceListResponseModel.mMeta!.pageCount!) {
          page.value++;
          hitFreelancersListingApi();
        }
      }
    });
  }
}
