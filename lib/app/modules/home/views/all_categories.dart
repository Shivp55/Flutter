import 'package:auto_height_grid_view/auto_height_grid_view.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';
import '../controllers/see_all_controller.dart';

class AllCategoriesScreen extends GetView<HomeController> {
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // color: Colors.white,
        width: Get.width,
        height: Get.height,
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(
                  ic_background,
                ))),
        child: Column(
          children: [
            NewAppBar(
              appBarTitleText: keyCategories.tr,
            ),
            Expanded(
                child: AutoHeightGridView(
              crossAxisCount: 4,
              mainAxisSpacing: 20.0,
              itemCount: controller.categoryList.length ?? 0,
              builder: (BuildContext context, int index) {
                var serviceList = controller.categoryList[index];
                return InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    // controller.selectRatingId = null;
                    // controller.latitude = null;
                    // controller.longitude = null;
                    // controller.selectedIndexService = null;
                    // controller.selectedIndexRating = null;
                    // controller.searchTextController.clear();
                    // controller.addressTextController.clear();
                    // controller.selectServiceId = null;
                    // controller.markers.clear();
                    // controller.selectedCategory.value = '$index';
                    // controller.hitTopServiceListingApi(typeId: serviceList.id);
                    // Get.back();
                    if (Get.isRegistered<SeeAllController>() ==
                        true) {
                      Get.delete<SeeAllController>();
                      Get.toNamed(AppRoutes.seeAll, arguments: {
                        'fromScreen': '',
                        'categoryId': controller.categoryList[index].id.toString(),
                        'isDetail': true,
                        'isBackButton': true,
                      });
                    } else {
                      Get.toNamed(AppRoutes.seeAll, arguments: {
                        'fromScreen': '',
                        'categoryId': controller.categoryList[index].id.toString(),
                        'isDetail': true,
                        'isBackButton': true,
                      });
                    }
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Colors.grey.shade500, width: width_2),
                          shape: BoxShape.circle,
                        ),
                        child: NetworkImageWidget(
                          imageurl: serviceList.serviceImage,
                          imageHeight: height_30,
                          radiusAll: height_30,
                          imageWidth: height_30,
                          imageFitType: BoxFit.cover,
                        ).marginAll(margin_10),
                      ).paddingOnly(bottom: margin_3),
                      TextView(
                        text: (serviceList.title ?? ''),
                        maxLine: 2,
                        textStyle: textStyleBodySmall().copyWith(fontFamily: FontFamily.publicSans, color: appColor, fontSize: font_11, fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                );
              },
            ))
          ],
        ).paddingSymmetric(horizontal: margin_15),
      ),
    );
  }
}
