import 'package:platform20/export.dart';

class PaymentBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddCardDetailController());
    Get.lazyPut(() => PaymentSuccessController());
  }
}
