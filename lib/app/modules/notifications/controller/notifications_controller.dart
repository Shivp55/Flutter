import 'package:platform20/app/modules/notifications/model/data_model/notification_data_model.dart';
import 'package:platform20/app/modules/notifications/model/response_model/notification_response_model.dart';
import 'package:platform20/export.dart';

class NotificationController extends GetxController {
  int page = 0;
  RxList<NotificationDataModel> notificationsList =
      <NotificationDataModel>[].obs;
  RxBool isDataLoading = true.obs;
  ScrollController scrollController = ScrollController();
  NotificationResponseModel notificationResponseModel =
      NotificationResponseModel();

  paginateItemsList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (page < notificationResponseModel.mMeta!.pageCount!) {
          page++;
          hitNotificationListingApi();
        }
      }
    });
  }

  hitNotificationListingApi() async {
    try {
      final response = DioClient().post("/api/user/notification-list",
          skipAuth: false, queryParameters: {"page": page});
      notificationResponseModel =
          NotificationResponseModel.fromJson(await response);
      if (page == 0) {
        notificationsList.value = notificationResponseModel.list ?? [];
      } else {
        notificationsList.addAll(notificationResponseModel.list ?? []);
      }
      notificationsList.refresh();

      isDataLoading.value = false;
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/notification-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  clearAllNotifications() async {
    customLoader.show(Get.overlayContext!);
    try {
      final response =
          DioClient().post("/api/user/clear-notification", skipAuth: false);
      ErrorMessageResponseModel errorMessageResponseModel =
          ErrorMessageResponseModel.fromJson(await response);
      showInSnackBar(message: errorMessageResponseModel.message.toString());
      customLoader.hide();

      hitNotificationListingApi();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/clear-notification"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  notificationsDetail({id}) async {
    try {
      final response = DioClient().post("/api/user/notification-detail",
          skipAuth: false, queryParameters: {'id': id});
      ErrorMessageResponseModel errorMessageResponseModel =
          ErrorMessageResponseModel.fromJson(await response);
      //  showInSnackBar(message: errorMessageResponseModel.message.toString());
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/clear-notification"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  @override
  void onReady() {
    paginateItemsList();
    super.onInit();
  }

  @override
  void onInit() {
    hitNotificationListingApi();
    super.onInit();
  }
}
