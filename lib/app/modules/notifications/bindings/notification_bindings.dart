import 'package:platform20/app/modules/notifications/controller/notifications_controller.dart';
import 'package:platform20/export.dart';

class NotificationBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationController());
  }
}
