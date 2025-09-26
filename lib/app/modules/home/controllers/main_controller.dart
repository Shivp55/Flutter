import 'package:get/get.dart';
import 'package:platform20/app/data/local_service/preference/preference_manager.dart';
import 'package:platform20/app/modules/bookings/views/bookings_list_view.dart';
import 'package:platform20/app/modules/chat/controller/chat_controller.dart';
import 'package:platform20/app/modules/chat/view/chat_screen.dart';
import 'package:platform20/app/modules/home/controllers/see_all_controller.dart';

import '../../../../export.dart';
import '../../../core/widgets/alert_dialogue_widget.dart';
import '../../authentication/controllers/profile_view_controller.dart';
import '../../authentication/views/view_profile_screen.dart';
import '../../bookings/controller/bookings_view_list_controller.dart';
import '../views/home_screen.dart';
import '../views/see_all_screen.dart';
import 'home_controller.dart';

class MainScreenController extends GetxController {
  RxInt bottomNavIndex = 0.obs;



  List screens = [
    HomeScreen(),
    BookingsView(),
    SeeAllScreen(),
    ChatScreen(),
    ProfileViewScreen(),
  ];






  updateBottomNavIndex(int index) async {
    print('isSHowDialog');
    if (index == 0) {
      Get.find<HomeController>().onReady();
    } else if (index == 1) {
      if (await PreferenceManger().getAuthToken() == null) {
        _guestAccountDialog();
      }
      Get.find<BookingsViewController>().onReady();
      // Get.put(BookingsViewController);
    } else if (index == 2) {
      if (Get.isRegistered<SeeAllController>() == true) {
        Get.find<SeeAllController>().onReady();
      }
    } else if (index == 3) {
      if (await PreferenceManger().getAuthToken() == null) {
        _guestAccountDialog();
      } else {
        Get.find<ChatController>().onReady();
      }
    } else if (index == 4) {
      Get.find<ProfileViewController>().onReady();
    }
    bottomNavIndex.value = index;
    bottomNavIndex.refresh();
  }

  _guestAccountDialog() {
    return Get.dialog(AlertDialogWidget(
      title: 'Login Needed!'.tr,
      descrption: "You have to login for further process.".tr,
      voidCallback: (data) {},
      recordId: 0,
      action: 'Guest',
    ));
  }




}
