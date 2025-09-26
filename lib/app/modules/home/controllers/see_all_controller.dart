import '../../../../export.dart';
import '../../../service_provider_app/services/models/service_list_res_model.dart';

class SeeAllController extends GetxController {
  var fromScreen = 'seeAll';

  var freelancerId;
  RxBool isBackButtonIcon = false.obs;
  var categoryId = "";
  var isDetail = false;
  @override
  void onInit() {
    print('Get.arguments ${Get.arguments}');
    if (Get.arguments != null) {
      fromScreen = Get.arguments['fromScreen'];
      freelancerId = Get.arguments['freelancerId'];
      isBackButtonIcon.value = Get.arguments['isBackButton'] ?? false;
      categoryId = Get.arguments['categoryId']??'';
      isDetail = Get.arguments['isDetail'] ?? false;
    }
    super.onInit();
  }

  @override
  onReady() {
    if (fromScreen == 'topRated') {
      hitTopServiceListingApi();
    } else if (fromScreen == 'freelancers') {
      hitFreelanceServiceListingApi();
    } else {
      // paginateItemsList();
      hitServiceListingApi();
    }
    super.onReady();
  }

  RxList<ServiceList> services = <ServiceList>[].obs;
  RxInt page = 0.obs;
  ServiceListResModel serviceListResModel = ServiceListResModel();

  hitServiceListingApi() async {
    if (page.value == 0) {
      // customLoader.show(Get.context);
    }
    try {
      await DioClient()
          .get("/api/service/list",
              queryParameters: {
                "page": page.value,
                'category_id': categoryId,
              },
              skipAuth: false)
          .then((value) {
        if (value != null) {
          serviceListResModel = ServiceListResModel.fromJson(value);
        }
      }).onError((error, stackTrace) {});

      if (page.value == 0) {
        services.clear();
      }
      services.addAll(serviceListResModel.list ?? []);
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/service/near-by-service"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitTopServiceListingApi() async {
    try {
      await DioClient()
          .get("/api/service/top-rated",
              queryParameters: {
                "page": page,
                "min_rating": 4,
              },
              skipAuth: false)
          .then((value) {
        if (value != null) {
          serviceListResModel = ServiceListResModel.fromJson(value);

          services.value = serviceListResModel.list ?? [];
          services.sort((a, b) {
            return double.parse(b.serviceAvgRating)
                .compareTo(double.parse(a.serviceAvgRating));
          });
          print("services.value $services");
        }
        update();
        customLoader.hide();
      }).onError((error, stackTrace) {
        customLoader.hide();
      });

      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/top-rated"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitFreelanceServiceListingApi() async {
    if (page.value == 0) {
      customLoader.show(Get.overlayContext);
    }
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
      if (page.value == 0) {
        services.clear();
      }
      services.addAll(serviceListResModel.list ?? []);
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/service/get-user-services"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  ScrollController scrollController = ScrollController();

  paginateItemsList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (page.value < serviceListResModel.meta?.pageCount) {
          page.value++;
          if (fromScreen == 'topRated') {
            hitTopServiceListingApi();
          } else if (fromScreen == 'freelancers') {
            hitFreelanceServiceListingApi();
          } else {
            paginateItemsList();
            hitServiceListingApi();
          }
        }
      }
    });
  }
}
