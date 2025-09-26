import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/ratings_reviews/controller/ratings_reviews_controller.dart';
import 'package:platform20/export.dart';

class RatingsReviewsScreen extends GetView<RatingsReviewsController> {
  final controller = Get.put(RatingsReviewsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: Container(
          width: Get.width,
          height: Get.height,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    ic_background,
                  ))),
          child: _ratingsListing(),
        ));
  }

  _ratingsListing() {
    return Column(
      children: [
        NewAppBar(
          centerTitle: true,
          appBarTitleText: keyRatingReview.tr,
        ),
        Expanded(
          child: Obx(() => controller.isDataLoading.value
              ? Center(child: CircularProgressIndicator(color: colorGreen))
              : controller.ratingsList.length == 0
                  ? noDataToShow()
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: margin_15),
                      itemCount: controller.ratingsList.length,
                      itemBuilder: (context, index) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            NetworkImageWidget(
                              imageurl: controller.ratingsList[index].profileFile ?? '',
                              imageHeight: height_60,
                              imageWidth: height_60,
                              radiusAll: height_30,
                              imageFitType: BoxFit.cover,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Flexible(
                                        child: TextView(
                                          text: controller.ratingsList[index].fullName.toString().capitalizeFirst ?? "",
                                          textAlign: TextAlign.start,
                                          textStyle:
                                              textStyleBodyMedium().copyWith(fontWeight: FontWeight.w600, fontFamily: FontFamily.publicSans, fontSize: font_13, color: appColor),
                                        ),
                                      ),
                                      SizedBox(
                                        width: width_10,
                                      ),
                                      TextView(
                                        text: DateFormat("dd MMM yyyy").format(DateTime.parse(controller.ratingsList[index].createdOn).toLocal()).toString(),
                                        textStyle: TextStyle(fontFamily: FontFamily.publicSans, fontSize: font_12, color: appColor),
                                      ),
                                    ],
                                  ),
                                  controller.ratingsList[index].rating.toString() == '' ? SizedBox() : _ratings(double.parse(controller.ratingsList[index].rating.toString())),
                                  SizedBox(
                                    width: Get.width * .7,
                                    child: TextView(
                                      text: controller.ratingsList[index].comment ?? '',
                                      maxLine: 10,
                                      textAlign: TextAlign.start,
                                      textStyle: textStyleBodyMedium().copyWith(
                                        fontSize: font_12,
                                        color: appColor,
                                        fontFamily: FontFamily.publicSans,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                              ).paddingOnly(left: margin_10),
                            )
                          ],
                        ).paddingOnly(top: margin_15);
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return Divider(
                          color: Colors.grey.shade700,
                          height: height_25,
                        );
                      },
                    )),
        ),
      ],
    );
  }

  ratingView() {
    return Expanded(
      flex: 3,
      child: Column(
        children: [
          ratingBarView(text: '5', value: 0.0),
          ratingBarView(text: '4', value: 0.8),
          ratingBarView(text: '3', value: 0.7),
          ratingBarView(text: '2', value: 0.5),
          ratingBarView(text: '1', value: 0.0),
        ],
      ),
    );
  }

  ratingBarView({text, value}) {
    return Row(
      children: [
        Text(
          text ?? "",
          style: textStyleBodySmall().copyWith(color: Colors.grey.shade600),
        ).paddingOnly(right: margin_5),
        AssetImageWidget(
          imageUrl: iconsIcStar1,
          imageHeight: height_10,
        ).paddingSymmetric(horizontal: margin_5),
        Expanded(
          child: LinearProgressIndicator(
            valueColor: AlwaysStoppedAnimation(colorAppColors),
            borderRadius: BorderRadius.circular(radius_5),
            backgroundColor: Colors.white,
            value: value ?? 1.0,
          ),
        ),
      ],
    ).paddingSymmetric(vertical: margin_1);
  }

  _viewDetail() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: margin_10, horizontal: margin_1),
      padding: EdgeInsets.symmetric(horizontal: margin_10, vertical: margin_10),
      decoration: BoxDecoration(color: colorGrey, borderRadius: BorderRadius.circular(radius_10), boxShadow: [BoxShadow(color: Colors.grey.shade400, blurRadius: 2.0)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _overallSection(),
          Expanded(
            child: Container(
                height: height_60,
                width: width_10,
                child: VerticalDivider(
                  thickness: width_3,
                  color: Colors.grey.shade200,
                  width: width_10,
                )),
          ),
          ratingView()
        ],
      ),
    ).paddingOnly(bottom: margin_12);
  }

  _overallSection() {
    return Expanded(
      flex: 3,
      child: Column(
        children: [
          Text(
            "3.0",
            style: textStyleHeading2().copyWith(color: Colors.white),
          ).paddingOnly(bottom: margin_2),
          _ratings(2.0),
          Text(
            textAlign: TextAlign.center,
            '25,455 Ratings & \n332 Reviews',
            style: textStyleBodySmall().copyWith(
              fontSize: font_10,
              color: Colors.white,
              fontFamily: FontFamily.publicSans,
            ),
          )
        ],
      ),
    );
  }

  Widget _ratings(rating) {
    return RatingBar.builder(
      initialRating: rating,
      minRating: 1,
      direction: Axis.horizontal,
      ignoreGestures: true,
      allowHalfRating: true,
      itemSize: margin_16,
      unratedColor: unRate,
      itemCount: 5,
      updateOnDrag: false,
      itemBuilder: (context, _) => AssetImageWidget(
        imageUrl: iconsIcStar1,
        imageHeight: margin_5,
        color: starColor,
      ).paddingSymmetric(horizontal: margin_1, vertical: margin_0),
      onRatingUpdate: (rating) {
        print(rating);
      },
    ).paddingOnly(top: margin_3, bottom: margin_4);
  }
}
