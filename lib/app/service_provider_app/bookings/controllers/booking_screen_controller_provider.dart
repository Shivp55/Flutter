import 'package:intl/intl.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';

import '../../../../export.dart';
import '../../Home/models/booking_provider_res_model.dart';

class BookingsScreenControllerProvider extends GetxController {
  TextEditingController customerSearchController = TextEditingController();
  int page = 0;
  RxInt selectedTab = 0.obs;

  @override
  void onReady() {
    paginateItemsList();
    hitBookingListApi(type: '2');
    hitServiceListApi();
    selectedTab.value = 0;
    super.onReady();
  }

  BookingProviderResModel bookingProviderResModel = BookingProviderResModel();
  RxList<BookingListProvider> bookingList = <BookingListProvider>[].obs;

  RxBool isLoading = false.obs;

  ScrollController scrollController = ScrollController();

  paginateItemsList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (page < bookingProviderResModel.meta!.pageCount!) {
          page++;
          hitBookingListApi(type: selectedTab.value == 0 ? '2' : '3');
        }
      }
    });
  }

  hitBookingListApi({type}) async {
    customLoader.show(Get.context);
    try {
      final response = DioClient().get(
        "/api/booking/list",
        skipAuth: false,
        queryParameters: {
          "page": page,
          "type": type,
          'customer_name': customerSearchController.text.trim(),
          'service_id': selectServiceId == null ? '' : selectServiceId,
          'date': selectedDate == null
              ? ''
              : DateFormat('yyyy-MM-dd').format(selectedDate)
        },
      );
      customLoader.hide();
      bookingProviderResModel =
          BookingProviderResModel.fromJson(await response);
      if (page == 0) {
        bookingList.clear();
      }
      bookingList.addAll(bookingProviderResModel.list ?? []);
      bookingList.refresh();
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/booking/list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  var selectedIndex;
  var selectServiceId;
  var selectedDate;

  RxList<ServiceList> serviceList = <ServiceList>[].obs;

  ServiceListResModel serviceListResModel = ServiceListResModel();

  hitServiceListApi() async {
    try {
      await DioClient().get(
        "/api/service/my",
        skipAuth: false,
        queryParameters: {"page": page},
      ).then((value) {
        if (value != null) {
          serviceListResModel = ServiceListResModel.fromJson(value);
        }
      }).onError((error, stackTrace) {
        print('object $error');
      });

      if (page == 0) {
        serviceList.clear();
      }
      serviceList.addAll(serviceListResModel.list ?? []);
    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
