/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import '../../../../../export.dart';
import '../controllers/splash_controller.dart';



class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GetBuilder<SplashController>(
        builder: (controller) {
          return Center(
            child: AnimatedBuilder(
              animation: controller.animationController,
              builder: (context, child) {
                if (controller.splashAnimation.slideAnimation != null) {
                  return controller.splashAnimation.applySlideTransition(child!);
                } else {
                  return controller.splashAnimation.applyScaleTransition(child!);
                }
              },
              child: Image.asset(appIcons),
            ),
          );
        },
      ),
    );
  }
}
