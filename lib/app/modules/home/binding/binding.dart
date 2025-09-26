/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/app/modules/home/controllers/all_nearby_services_provider_controller.dart';
import 'package:platform20/app/modules/home/controllers/freelancer_details_controller.dart';
import 'package:platform20/app/modules/home/controllers/freelancers_list_controller.dart';
import 'package:platform20/app/modules/home/controllers/main_controller.dart';

import '../../../../export.dart';
import '../controllers/see_all_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainViewController>(
      () => MainViewController(),
    );
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
    Get.lazyPut<MainScreenController>(
      () => MainScreenController(),
    );
    Get.lazyPut<AllNearByServiceProviderController>(
      () => AllNearByServiceProviderController(),
    );
    Get.lazyPut<SeeAllController>(
      () => SeeAllController(),
    );
    Get.lazyPut<FreelancersListController>(
      () => FreelancersListController(),
    );
    Get.lazyPut<FreelancerDetailController>(
      () => FreelancerDetailController(),
    );

  }
}
