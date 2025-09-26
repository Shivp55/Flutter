import 'package:platform20/app/service_provider_app/bank/view/reports_screens.dart';

import '../../../../export.dart';

class ReportsController extends GetxController {
  var totalRevenue;
  var currencySymbol;

  List<RevenueData> revenueData = [];
  List<RevenueData> customerData = [];

  @override
  void onInit() {
    if (Get.arguments != null) {
      totalRevenue = Get.arguments['totalRevenue'];
      currencySymbol = Get.arguments['currencySymbol'];

    }
    super.onInit();
  }

  @override
  void onReady() {
    hitRevenueDataApi();
    hitCustomerDataApi();
    super.onReady();
  }

  hitRevenueDataApi() async {
    try {
      customLoader.show(Get.overlayContext);
      final response = await DioClient().get(
        "/api/booking/report-analytic-appointment",
        skipAuth: false,
      );

      var data = response["data"];
      revenueData.clear();

      for (var item in data) {
        String monthName = item[0]; // Month name
        dynamic amount = item[1]; // Amount

        revenueData.add(RevenueData(monthName, amount));
      }
      update();

      customLoader.hide();
    } catch (e) {
      customLoader.hide();
      print("Error fetching revenue data: $e");
    }
  }

  hitCustomerDataApi() async {
    try {
      final response = await DioClient().get(
        "/api/booking/report-analytic-customer",
        skipAuth: false,
      );

      var data = response["data"];
      customerData.clear();

      for (var item in data) {
        String monthName = item[0]; // Month name
        dynamic amount = item[1]; // Amount

        customerData.add(RevenueData(monthName, amount));
      }
      update();

      customLoader.hide();
    } catch (e) {
      customLoader.hide();
      print("Error fetching revenue data: $e");
    }
  }
}
