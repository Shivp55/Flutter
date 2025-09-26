import 'package:platform20/app/service_provider_app/services/models/freelance_list_response_model.dart';
import 'package:platform20/app/service_provider_app/services/models/freelancer_detail_response_model.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';

import '../../../../export.dart';

class FreelancerDetailController extends GetxController {
  var freelancerId;

  @override
  void onInit() {
    if (Get.arguments != null) {
      freelancerId = Get.arguments['freelancerId'];
    }
    super.onInit();
  }

  @override
  void onReady() {
    hitFreelancersDetailApi();
    super.onReady();
  }

  Rx<FreelanceDetailResponseModel> freelanceDetailResponseModel =
      FreelanceDetailResponseModel().obs;

  hitFreelancersDetailApi() async {
    customLoader.show(Get.overlayContext);

    try {
      await DioClient()
          .get("/api/user/service-detail",
              queryParameters: {
                "id": freelancerId,
              },
              skipAuth: false)
          .then((value) {
        if (value != null) {
          freelanceDetailResponseModel.value =
              FreelanceDetailResponseModel.fromJson(value);
          hitServiceListingApi();
          update();
        }
      }).onError((error, stackTrace) {});
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/service-detail"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  RxList<ServiceList> services = <ServiceList>[].obs;
  RxInt page = 0.obs;
  ServiceListResModel serviceListResModel = ServiceListResModel();

  hitServiceListingApi() async {
    try {
      await DioClient()
          .get("/api/service/get-user-services",
              queryParameters: {
                "page": page.value,
                "id": freelancerId,
              },
              skipAuth: false)
          .then((value) {
        if (value != null) {
          serviceListResModel = ServiceListResModel.fromJson(value);
        }
      }).onError((error, stackTrace) {});

      services.addAll(serviceListResModel.list ?? []);
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/service/get-user-services"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
