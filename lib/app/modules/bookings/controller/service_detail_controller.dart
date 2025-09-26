import 'package:intl/intl.dart';

import '../../../../export.dart';
import '../../../service_provider_app/bookings/model/response_model/booking_detail_res_model.dart';
import '../model/booking_service_details_model_response.dart';

class ServiceDetailController extends GetxController {
  var id;

  getArgs() {
    if (Get.arguments != null) {
      id = Get.arguments["id"];
    }
  }

  bool center = true;

  @override
  void onInit() {
    getArgs();
    super.onInit();
  }

  @override
  void onReady() {
    hitBookingDetailApi();
    super.onReady();
  }

  var selectedFormattedDate = DateFormat("yyyy-MM-dd").format(DateTime.now());
  var selectedFormattedTime = DateFormat("hh:mm a").format(DateTime.now());
  Rx<BookingDetail> bookingServiceDetail = BookingDetail().obs;
  BookingServiceDetailsResponseModel bookingServiceDetailsResponseModel =
      BookingServiceDetailsResponseModel();

  RxBool isLoading = false.obs;

  hitBookingDetailApi() async {
    isLoading.value = true;
    try {
      final response = DioClient().get("/api/booking/patient-info",
          queryParameters: {
            "id": id,
          },
          skipAuth: false);
      bookingServiceDetailsResponseModel =
          BookingServiceDetailsResponseModel.fromJson(await response);
      isLoading.value = false;
      bookingServiceDetail.value = bookingServiceDetailsResponseModel.detail!;
    } catch (e, str) {
      print("aaaaaaa$e\n$str");
      isLoading.value = false;
      Future.error(NetworkExceptions.getDioException(
          e, str, "api/booking/patient-info"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitCancelApi() async {
    customLoader.show(Get.overlayContext!);
    try {
      final response = DioClient().post(
        "/api/booking/change-state",
        queryParameters: {"id": id, "state_id": STATE_CANCELLED},
        skipAuth: false,
      );
      MessageResponseModel messageResponseModel =
          MessageResponseModel.fromJson(await response);
      hitBookingDetailApi();
      showInSnackBar(message: messageResponseModel.message ?? "");

      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/booking/change-state"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
