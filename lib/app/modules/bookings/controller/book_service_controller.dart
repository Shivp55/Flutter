import 'package:intl/intl.dart';
import 'package:platform20/app/modules/bookings/controller/select_date_time_controller.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';

import '../../../../export.dart';
import '../../../core/widgets/time_formatter.dart';
import '../../../service_provider_app/services/controllers/service_details_controller_provider.dart';

class BookServiceController extends GetxController {
  Rx<ServiceList> serviceList = ServiceList().obs;
  RxList<String> reminderTimes = <String>[].obs;

  getReminderList() {
    for (int hour = 0; hour < 24; hour++) {
      for (int minute = 0; minute < 60; minute += 30) {
        // Increment by 30 minutes

        DateTime time = DateTime(2024, 1, 1, hour, minute); // Year, Month, Day, Hour, Minute

        String formattedTime = DateFormat('hh:mm a').format(time);

        reminderTimes.add(formattedTime);
      }
    }
  }

  @override
  void onInit() {
    getReminderList();
    if (Get.arguments != null) {
      serviceList.value = Get.arguments['dataModel'];
    }
    super.onInit();
  }

  @override
  void onReady() {
    // hitAddBookingApi();
    super.onReady();
  }

  RxInt selectedDay = DateTime.now().day.obs;

  var selectedFormattedDate = DateFormat(yearDayMonthFormatter).format(DateTime.now());

  var selectedFormattedWeekDay = DateTime.now().weekday;
  RxInt selectedDateIndex = 0.obs;
  RxString selectedDayId = ''.obs;
  var selectedDate;
  ScrollController scrollController = ScrollController();
  RxInt? selectedMonth, selectedYear;
  RxString formattedDate = DateFormat('MMM yyyy').format(DateTime.now()).obs;
  bool isEdit = false;
  List<AptStaticList> aptlist = [
    AptStaticList(title: "In Person", image: iconFilter),
    AptStaticList(title: "Video Call", image: iconFilter),
    AptStaticList(title: "Phone Call", image: iconFilter),
  ];
  RxInt selectedIndex = 0.obs;
  RxInt selectedTimeIndex = 0.obs;
  RxString selectedReminder = ''.obs;

  RxList<String> selectedImages = <String>[].obs;
  RxString profileImage = "".obs;

  selectImg() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(allowMultiple: true, type: FileType.custom, allowedExtensions: ['jpg', 'jpeg', 'png']);
    if (result != null) {
      result.files.forEach((element) {
        selectedImages.add(element.path!);
      });
    }
  }

  RxList<WeekDaysModel> weedDaysList = <WeekDaysModel>[
    WeekDaysModel(id: 1, day: "Mon"),
    WeekDaysModel(id: 2, day: "Tue"),
    WeekDaysModel(id: 3, day: "Wed"),
    WeekDaysModel(id: 4, day: "Thu"),
    WeekDaysModel(id: 5, day: "Fri"),
    WeekDaysModel(id: 6, day: "Sat"),
    WeekDaysModel(id: 7, day: "Sun"),
  ].obs;

  List<String> slotsList = [];
  RxList<String> cardList = <String>[].obs;
  var controller = Get.find<SelectDateTimeController>();
  Map<String, dynamic> requestBody = {};

  hitAddBookingApi() async {
    customLoader.show(Get.overlayContext);
    try {
      requestBody = {
        "Booking[provider_id]": serviceList.value.createdById.toString() ?? '',
        "Booking[service_id]": serviceList.value.id.toString() ?? '',
        "Booking[date]": controller.selectedFormattedDate.toString() ?? '',
        "Booking[price]": serviceList.value.price.toString() ?? '',
        "Booking[total_price]": serviceList.value.price.toString() ?? '',
        "Booking[start_time]": selectedDay ?? '',
        "Booking[end_time]": selectedIndex ?? '',
        "File[key]": ""
      };
      print('requestBody $requestBody');
      var response = DioClient().post(
        "/api/booking/service-booking",
        data: requestBody,
        skipAuth: false,
      );
      ErrorMessageResponseModel errorMessageResponseModel = ErrorMessageResponseModel.fromJson(await response);
      Get.offAllNamed(AppRoutes.mainScreen);
      showInSnackBar(message: errorMessageResponseModel.message.toString());
      customLoader.hide();
      update();
    } catch (e, str) {
      customLoader.hide();

      Future.error(NetworkExceptions.getDioException(e, str, "/api/booking/service-booking"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}

class AptStaticList {
  var image;
  var title;
  AptStaticList({this.title, this.image});
}
