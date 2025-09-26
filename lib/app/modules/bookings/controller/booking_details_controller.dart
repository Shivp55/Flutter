import 'package:intl/intl.dart';
import 'package:platform20/app/modules/bookings/model/service_detail_response_model.dart';

import '../../../../export.dart';
import '../../authentication/model/response_model/provider_service_res_model.dart';
import '../../ratings_reviews/model/ratings_list_response_model.dart';

class BookingDetailsController extends GetxController {
  ScrollController scrollController = ScrollController();
  @override
  void onInit() {
    _getArgs();
    super.onInit();
  }

  var serviceName;
  bool centerTitle = true;
  @override
  void onReady() {
    paginateItemList();
    super.onReady();
  }

  int page = 0;
  var providerID;
  _getArgs() {
    if (Get.arguments != null) {
      providerID = Get.arguments["id"];
      serviceName = Get.arguments["serviceName"];
    }
  }

  ServiceProviderDetailResponseModel serviceProviderDetailResponseModel = ServiceProviderDetailResponseModel();
  Rx<UserDetailDataModel> servicesProviderList = UserDetailDataModel().obs;
  var selectedFormattedDate = DateFormat("yyyy-MM-dd").format(DateTime.now());
  RxString selectedService = "".obs;
  RxList<ProviderServiceList> serviceList = <ProviderServiceList>[].obs;
  RxList<ProviderServiceList> selectedServiceList = <ProviderServiceList>[].obs;

  RxBool isLoading = false.obs;
  hitBookingDetailsApi() async {
    isLoading.value = true;
    try {
      final response = DioClient().get(
        "/api/user/service-provider-detail",
        queryParameters: {
          "provider_id": providerID,
          "page": page,
        },
        skipAuth: false,
      );

      print('kjdhbndskfdsf${response}');
      serviceProviderDetailResponseModel = ServiceProviderDetailResponseModel.fromJson(await response);
      if (serviceProviderDetailResponseModel.list != null) {
        servicesProviderList.value = serviceProviderDetailResponseModel.list![0];
        serviceList.value = serviceProviderDetailResponseModel.list![0].providerDetail?.providerServices ?? [];
      }
      isLoading.value = false;
    } catch (e, str) {
      print("eeeeeeeeeeeeeee$e\n$str");
      isLoading.value = false;
      Future.error(NetworkExceptions.getDioException(e, str, "/api/user/service-provider-detail"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  RxList<RatingDataModel> ratingList = <RatingDataModel>[].obs;
  RatingsListResponseModel ratingListResponseModel = RatingsListResponseModel();
  hitListRatingApi() async {
    try {
      final response = DioClient().post(
        "/api/rating/rating-list",
        skipAuth: false,
        queryParameters: {'page': page, "id": providerID},
      );
      ratingListResponseModel = RatingsListResponseModel.fromJson(await response);
      ratingList.value = ratingListResponseModel.list ?? [];
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/rating/rating-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  paginateItemList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
        if (page < ratingListResponseModel.mMeta!.pageCount!) {
          page++;
          hitListRatingApi();
        }
      }
    });
  }
}
