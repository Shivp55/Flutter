import 'package:platform20/app/modules/ratings_reviews/controller/add_rating_controller.dart';
import 'package:platform20/app/modules/ratings_reviews/controller/ratings_reviews_controller.dart';
import 'package:platform20/export.dart';

class RatingsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RatingsReviewsController());
    Get.lazyPut(() => AddRatingController());
  }
}
