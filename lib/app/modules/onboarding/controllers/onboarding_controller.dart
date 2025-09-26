/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:carousel_slider/carousel_controller.dart';

import '../../../../export.dart';
import '../views/onboarding_screen.dart';

class OnboardingController extends GetxController {
  RxInt currentIndex = 0.obs;
  List<OnBoardingScreen> pages = [];
  CarouselSliderController carouselSliderController = CarouselSliderController();
  PageController pageController = PageController();
  onSlide(index) {
    currentIndex.value = index;
    update();
  }

  movePageAction() {
    if (currentIndex.value < onboardingPages.length - 1) {
      currentIndex.value++;
      pageController.animateToPage(currentIndex.value, curve: Curves.decelerate, duration: const Duration(milliseconds: 300)); // for animated jump. Requires a cu
    }
  }

  @override
  onInit() {
    _addPages();
    super.onInit();
  }

  _addPages() {
    pages = [
      OnBoardingScreen(
        carouselSliderController: carouselSliderController,
        label: keyOnBoardingTitleOne.tr,
        image: onboarding1,
        currentIndex: 0,
        description: keyOnBoardingDescriptionOne.tr,
        footer: iconSlider1,
      ),
      OnBoardingScreen(
        carouselSliderController: carouselSliderController,
        label: keyOnBoardingTitleTwo.tr,
        description: keyOnBoardingDescriptionTwo.tr,
        image: onboarding2,
        currentIndex: 1,
        footer: iconSlider2,
      ),
      OnBoardingScreen(
        carouselSliderController: carouselSliderController,
        label: keyOnBoardingTitleThree.tr,
        description: keyOnBoardingDescriptionThree.tr,
        image: onboarding3,
        currentIndex: 2,
        footer: iconSlider3,
      ),
    ];
  }
}
