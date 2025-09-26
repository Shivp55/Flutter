import 'package:intl/intl.dart';
import 'package:platform20/app/modules/bookings/controller/book_service_controller.dart';
import 'package:platform20/app/modules/bookings/controller/booking_details_controller.dart';
import 'package:platform20/app/modules/bookings/controller/select_date_time_controller.dart';
import 'package:platform20/app/modules/payment/model/cardlist_response_model.dart';
import 'package:platform20/app/modules/payment/model/payment_response_model.dart';

import '../../../../export.dart';

class PaymentSuccessController extends GetxController {
  var selectDateController = Get.find<SelectDateTimeController>();
  final bookingController = Get.find<BookingDetailsController>();
  final bookServiceController = Get.find<BookServiceController>();

  var inStore = false;

  var dialogOpen = false;
  var reschedule = false;

  PaymentResponseModel paymentResponseModel = PaymentResponseModel();

  var startTime;
  var endTime;
  var type;
  var providerId;
  var serviceId;

  @override
  void onInit() {
    if (Get.arguments != null) {
      providerId = Get.arguments['provider_id'];
      serviceId = Get.arguments['service_id'];
      endTime = Get.arguments["end"];
      startTime = Get.arguments["start"];
      reschedule = Get.arguments["reschedule"] ?? false;
      print(reschedule);
      print(serviceId);
    }
    super.onInit();
  }

  @override
  onReady() {
    // print("startTime ${utcToLocalTime(startTime)}");
    // print("endTime ${endTime}");
    getCardListApiCall();
    super.onReady();
  }

  var selectedIndex;

  List<CardListDataModel> cardList = [];
  CardListResponseModel cardListResponseModel = CardListResponseModel();
  var isLoaded = false;
  var isDeleteLoaded = false;
  var selectedCardId;

  getCardListApiCall() async {
    customLoader.show(Get.overlayContext);
    try {
      final response = DioClient().get("/api/user/card-list", skipAuth: false);
      cardListResponseModel = CardListResponseModel.fromJson(await response);
      cardList = cardListResponseModel.list ?? [];
      print(cardList.length);
      customLoader.hide();
      update();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/user/card-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitDeleteCardApi(cardId) async {
    customLoader.show(Get.context);

    try {
      final response = DioClient().post(
        "/api/user/delete-card",
        skipAuth: false,
        queryParameters: {
          "card_id": cardId,
        },
      );

      customLoader.hide();
      selectedCardId = null;
      selectedIndex = null;
      MessageResponseModel messageResponseModel = MessageResponseModel.fromJson(await response);
      update();
      Get.back();
      showInSnackBar(message: messageResponseModel.message.toString());
      getCardListApiCall();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/user/delete-card"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  paymentApi() async {
    customLoader.show(Get.context);
    try {
      final response = DioClient().post(
        "/api/user/payment",
        skipAuth: false,
        data: {
          "card_id": selectedCardId,
          "service_id": serviceId,
        },
      );

      paymentResponseModel = PaymentResponseModel.fromJson(await response);
      if (paymentResponseModel.detail != null) {
        customLoader.hide();
        hitAddBookingApi();
      }
      update();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/payment"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  final selectedTimeController = Get.find<SelectDateTimeController>();

  hitAddBookingApi() async {
    customLoader.show(Get.overlayContext);
    try {
      var requestBody = {
        "Booking[day_ids]": bookServiceController.selectedDay.value,
        "Booking[booking_service_type]": inStore == true ? 1 : 0,
         "Booking[start_time]":utcToLocalTime(startTime)??"",
         "Booking[end_time]":utcToLocalTime(endTime)??"",
      //   "Booking[start_time]":utcToLocalReviewsTime(startTime)
      // "Booking[end_time]":
        "Booking[service_id]": bookServiceController.serviceList.value.id,
        "Booking[date]": DateFormat('yyyy-MM-dd').format(DateTime.parse(selectedTimeController.selectedFormattedDate)).toString() ?? '',
        "Booking[reminder]": DateFormat('yyyy-MM-dd hh:mm:ss').format(DateTime.parse(selectedTimeController.selectedFormattedDate)),
        "Booking[provider_id]": bookServiceController.serviceList.value.createdById,
        "Booking[price]": bookServiceController.serviceList.value.deposit == '' || bookServiceController.serviceList.value.deposit == null
            ? bookServiceController.serviceList.value.price
            : bookServiceController.serviceList.value.deposit,
        "reschedule": reschedule == true ? 1 : 0,
        "Booking[total_price]": bookServiceController.serviceList.value.price,
        "Booking[payment_type_id]": inStore == true ? 1 : 2,
        "card_id": selectedCardId,
      };
      print('requestBody $requestBody');
      var response = DioClient()
          .post(
        "/api/booking/add",
        data: FormData.fromMap(requestBody),
        skipAuth: false,
      )
          .then((response) {
        customLoader.hide();
        MessageResponseModel messageResponseModel = MessageResponseModel.fromJson(response);
        showInSnackBar(message: messageResponseModel.message.toString());
        dialogOpen = true;
        successDialog();
      }).onError((error, stackTrace) {
        customLoader.hide();
        Future.error(NetworkExceptions.getDioException(error, stackTrace, "/api/booking/add"));
        showInSnackBar(message: NetworkExceptions.messageData);
      });
    } catch (e, str) {
      print("catch  $e\n$str");
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(e, str, "/api/booking/add"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  successDialog() {
    return Get.dialog(
        PopScope(
          canPop: false,
          onPopInvoked: (didPop) async {
            if (didPop) {
              return;
            }
            Get.toNamed(AppRoutes.mainScreen);
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: margin_70),
            decoration: BoxDecoration(color: colorGrey, borderRadius: BorderRadius.circular(radius_15)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                AssetImageWidget(
                  imageUrl: iconsIcDone,
                  imageHeight: height_75,
                ).paddingOnly(bottom: margin_10),
                TextView(
                        text: keySuccessfullyDone.tr,
                        textStyle: textStyleHeading2().copyWith(fontFamily: FontFamily.publicSans, fontWeight: FontWeight.w600, color: appColor, fontSize: font_20))
                    .paddingOnly(bottom: margin_10),
                TextView(
                        text: keyYourBookingIsConfirmedSuccessfully.tr,
                        textStyle: textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, color: appColor, fontSize: font_18, fontWeight: FontWeight.w400))
                    .paddingOnly(bottom: margin_15),
                MaterialButtonWidget(
                  buttonRadius: radius_7,
                  padding: margin_12,
                  buttonColor: colorGreen,
                  fontWeight: FontWeight.w600,
                  buttonText: keyGoToHome.tr,
                  onPressed: () {
                    Get.offAllNamed(AppRoutes.mainScreen);
                  },
                ).marginSymmetric(horizontal: width_10),
              ],
            ).paddingSymmetric(horizontal: margin_15, vertical: margin_15),
          ).marginSymmetric(horizontal: margin_15, vertical: Get.height * .17),
        ),
        barrierDismissible: false);
  }
}
