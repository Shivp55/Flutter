import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:platform20/app/modules/ratings_reviews/controller/add_rating_controller.dart';

import '../../../../export.dart';
import '../../../service_provider_app/bookings/controllers/booking_detail_controller_provider.dart';

class AddRatingScreen extends GetView<AddRatingController> {
  final formGlobalKey = GlobalKey<FormState>();
  final BookingsDetailControllerProvider bookingsController =
      Get.find<BookingsDetailControllerProvider>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        appBarTitleText: keyGiveRatings.tr,
        centerTitle: true,
      ),
      body: _bodyWidget(),
    );
  }

  _bodyWidget() => SingleChildScrollView(
        child: _ratingDetails(),
      );

  _ratingDetails() => Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _imageWidget(),
          _addRatingView(),
          Divider(
            color: Colors.grey.shade300,
          ).paddingSymmetric(vertical: margin_20),
          _addCommentView(),
          _submitButton(),
        ],
      ).paddingSymmetric(horizontal: margin_10, vertical: margin_10);

  _imageWidget() => Column(
        children: [
          NetworkImageWidget(
            imageurl:
                bookingsController.bookingDetail.value.providerProfile ?? "",
            imageHeight: height_100,
            imageWidth: height_100,
            radiusAll: radius_10,
            // imageFitType: BoxFit.fitWidth,
          ),
          TextView(
                  text:
                      bookingsController.bookingDetail.value.providerName ?? '',
                  textStyle: textStyleBodyMedium()
                      .copyWith(color: Colors.white, fontSize: font_16))
              .paddingOnly(top: margin_10),
          TextView(
                  text: keyHowWasExperience.tr +
                      " " +
                      ("${bookingsController.bookingDetail.value.createdBy?.fullName ?? ""}" ??
                          ''),
                  textStyle:
                      textStyleBodyMedium().copyWith(color: Colors.white))
              .paddingOnly(top: margin_10)
        ],
      ).paddingSymmetric(vertical: margin_10);

  _addRatingView() => RatingBar.builder(
        initialRating: 0,
        minRating: 1,
        direction: Axis.horizontal,
        allowHalfRating: true,
        unratedColor: Colors.grey.shade300,
        itemCount: 5,
        glow: false,
        itemBuilder: (context, _) => Icon(
          Icons.star,
          color: starColor,
        ),
        onRatingUpdate: (rating) {
          controller.rating = rating;
        },
      ).paddingOnly(
        bottom: margin_20,
      );

  _addCommentView() => Form(
        key: formGlobalKey,
        child: TextFieldWidget(
          maxline: 4,
          minLine: 3,
          tvHeading: keyWriteAReview.tr,
          maxLength: 100,
          contentPadding:
              EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_15),
          radius: radius_10,
          inputType: TextInputType.multiline,
          textController: controller.commentText,
          focusNode: controller.commentFocusNode,
          inputAction: TextInputAction.done,
          validate: (value) => Validator.fieldChecker(value, "Review"),
        ).paddingOnly(
          bottom: margin_20,
        ),
      );

  _submitButton() => MaterialButtonWidget(
        onPressed: () {
          if (formGlobalKey.currentState!.validate()) {
            controller.hitAddRatingApi();
          }
        },
        buttonRadius: radius_2,
        buttonText: keySubmit.tr,
      ).paddingOnly(
        bottom: margin_20,
      );
}
