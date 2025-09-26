import 'package:platform20/app/modules/bookings/controller/service_detail_controller.dart';
import 'package:platform20/export.dart';

import 'booking_detail_controller_provider.dart';

class GiveRatingProviderController extends GetxController {

  @override
  void onInit() {
    getArgs();
    super.onInit();
  }

  TextEditingController reviewController = TextEditingController();
  RxDouble rating = 0.0.obs;
  var id;
  var name;
  var fullName;
  var customerID;
  var image;
  var emailAddress;
  var providerFullName;
  final formGlobalKey = GlobalKey<FormState>();

  getArgs() {
    if (Get.arguments != null) {
      id= Get.arguments["id"];
      fullName = Get.arguments["fullName"];
      customerID = Get.arguments["customerID"];
      image = Get.arguments["image"];
      emailAddress = Get.arguments["email"];
      providerFullName = Get.arguments["providerFullName"];
    }
  }

  hitAddRatingApi() async {
    customLoader.show(Get.overlayContext!);
    var requestModal = {
      "Rating[rating]": rating.value,
      "Rating[comment]": reviewController.text,
      "Rating[title]": id,
    };
    print("request model $requestModal");
    try {
      final response = DioClient().post("/api/booking/add-customer-rating",
          data: FormData.fromMap(requestModal),
          skipAuth: false,
          queryParameters: {
            "booking_id": id,
          });
      MessageResponseModel messageResponseModel =
      MessageResponseModel.fromJson(await response);
      customLoader.hide();
      Get.find<BookingsDetailControllerProvider>().hitBookingDetailsApi();
      Get.back();
      showInSnackBar(message: messageResponseModel.message ?? '');
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/booking/add-customer-rating"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
