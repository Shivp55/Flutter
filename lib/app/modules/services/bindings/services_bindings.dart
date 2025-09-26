import 'package:get/get.dart';
import 'package:platform20/app/modules/services/controller/service_details_controller.dart';

class ServicesBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ServiceDetailsController());
  }
}
