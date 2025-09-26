import 'package:get/get.dart';
import 'package:platform20/app/service_provider_app/bank/controller/reports_controller.dart';

import '../../bankAccount/controller/add_bank_account_controller_provider.dart';
import '../controller/add_bank_controller.dart';
import '../controller/bank_list_controller.dart';
import '../controller/revenue_management_controller.dart';

class BankDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RevenueManagementController());
    Get.lazyPut(() => AddBankAccountControllerProvider());
    Get.lazyPut(() => BankListController());
    Get.lazyPut(() => ReportsController());
  }
}
