import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';
import 'package:platform20/export.dart';

import '../model/ratings_list_response_model.dart';

class RatingsReviewsController extends GetxController {
  RxList<RatingDataModel> ratingsList = <RatingDataModel>[].obs;
  RxBool isDataLoading = true.obs;

  onReady() {
    getArguments();

    super.onReady();
  }

  int page = 0;

  Rx<ServiceList> service = ServiceList().obs;

  var serviceProviderId;

  getArguments() {
    if (Get.arguments != null) {
      service.value = Get.arguments['dataModel'] ?? ServiceList();
      serviceProviderId = Get.arguments['serviceProviderId'] ?? '';

      hitRatingsDetailsApi(page: page);
    }
  }

  hitRatingsDetailsApi({page}) async {
    try {
      final response = DioClient().post(
        "/api/rating/rating-list",
        skipAuth: false,
        queryParameters: {
          "id": service.value.id ?? '',
          "page": page,
        },
      );
      RatingsListResponseModel ratingsListResponseModel = RatingsListResponseModel.fromJson(await response);
      ratingsList.value = ratingsListResponseModel.list ?? [];

      customLoader.hide();
      isDataLoading.value = false;
    } catch (e, str) {
      customLoader.hide();
      isDataLoading.value = false;
      Future.error(NetworkExceptions.getDioException(e, str, "/api/booking/rating-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
