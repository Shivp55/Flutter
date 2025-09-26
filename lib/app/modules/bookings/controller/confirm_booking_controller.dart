import 'package:platform20/app/modules/bookings/controller/select_date_time_controller.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';
import 'package:platform20/export.dart';
import '../model/service_detail_response_model.dart';
import 'book_service_controller.dart';

class ConfirmBookingController extends GetxController {
  final bookServiceController = Get.find<BookServiceController>();

  Rx<ServiceProviderDetailResponseModel> serviceProviderDetailResponseModel =
      ServiceProviderDetailResponseModel().obs;

  @override
  void onInit() {
    getArguments();
    super.onInit();
  }

  var startTime;
  var endTime;
  var reschedule;
  Rx<ServiceList> service = ServiceList().obs;

  getArguments() {
    if (Get.arguments != null) {
      service.value = Get.arguments["dataModel"];
      endTime = Get.arguments["end"];
      startTime = Get.arguments["start"];
      reschedule = Get.arguments["reschedule"];
      print(service.value.toString());
      hitBookingDetailsApi();
    }
  }

  hitBookingDetailsApi() async {
    try {
      final response = DioClient().get(
        "/api/user/service-provider-detail",
        queryParameters: {
          "provider_id": service.value.createdById,
        },
        skipAuth: false,
      );

      serviceProviderDetailResponseModel.value =
          ServiceProviderDetailResponseModel.fromJson(await response);
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/service-provider-detail"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  final selectedTimeController = Get.find<SelectDateTimeController>();

  @override
  void onClose() {
    super.onClose();
  }
}
