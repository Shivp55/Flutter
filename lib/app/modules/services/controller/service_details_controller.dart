import 'package:carousel_slider/carousel_controller.dart';
import 'package:platform20/app/modules/bookings/model/rating_list_model_response.dart';
import 'package:platform20/app/modules/services/models/response_model/provider_details_response_model.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';

import '../../../../export.dart';

class ServiceDetailsController extends GetxController {
  CarouselSliderController carouselSliderController =
  CarouselSliderController();
  RxInt currentIndex = 0.obs;
  List images = [iconProfile, iconProfile];
  RxBool isDataLoading = true.obs;
  Rx<ProviderDetailsResponseModel> providerDetailsResponseModel =
      ProviderDetailsResponseModel().obs;
  var providerId;

  @override
  void onReady() {
    getArguments();
    // hitProfileDetailsApi();
    super.onReady();
  }

  Rx<ServiceList> service = ServiceList().obs;

  int page = 0;

  getArguments() {
    if (Get.arguments != null) {
      service.value = Get.arguments['dataModel'] ?? '';
      hitRatingListApi(page: page);

      print(providerId);
      print(service.value);
    }
  }

  RxList<RatingList> ratings = <RatingList>[].obs;
  Rx<RatingListResponseModel> ratingListResponseModel =
      RatingListResponseModel().obs;

  hitRatingListApi({page}) async {
    try {
      final response = DioClient().post("/api/rating/rating-list",
          queryParameters: {
            "id": service.value.id ?? '',
            "page": page,
          },
          skipAuth: false);
      ratingListResponseModel.value =
          RatingListResponseModel.fromJson(await response);
      ratings.value = ratingListResponseModel.value.list ?? [];
      print(ratings.length);
      customLoader.hide();
      isDataLoading.value = false;
    } catch (e, str) {
      customLoader.hide();
      isDataLoading.value = false;
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/service/service-detail"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }


}
