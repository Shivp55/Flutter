import 'package:platform20/app/service_provider_app/Home/models/booking_provider_res_model.dart';

import '../../../../export.dart';

class HomeControllerProvider extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  Rx<UserDetailDataModel> userDetailDataModel = UserDetailDataModel().obs;
  final preferenceManager = Get.find<PreferenceManger>();
  TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    hitUserCheck();
    _getSavedLoginData();
  }

  onReady() {
    hitUserCheck();
    paginateItemsList();
    hitPatientRequestApi();

    PreferenceManger().getAuthToken().then((value){
      if(value != null){
        hitBookingListApi();
      }
    });
    _getSavedLoginData();
    super.onReady();
  }


  Rx<SignupResponseModel> signupResponseModel = SignupResponseModel().obs;

  _getSavedLoginData() async {
    await preferenceManager.getSavedLoginData().then((value) {
      try {
        signupResponseModel.value = value;
        userDetailDataModel.value = signupResponseModel.value.detail!;
      } catch (e) {
        print('catch $e');
        signupResponseModel.value = SignupResponseModel.fromJson(value);
        userDetailDataModel.value = signupResponseModel.value.detail!;
      }
      signupResponseModel.refresh();
      update();
    });
  }

  int page = 0;
  BookingProviderResModel bookingProviderResModel = BookingProviderResModel();
  RxList<BookingListProvider> pendingList = <BookingListProvider>[].obs;

  hitPatientRequestApi() async {
    try {
      final response = DioClient().get(
        "/api/booking/pending-list",
        skipAuth: false,
        queryParameters: {"page": page, "state_id": '3'},
      );
      bookingProviderResModel =
          BookingProviderResModel.fromJson(await response);
      if (page == 0) {
        pendingList.clear();
      }
      pendingList.addAll(bookingProviderResModel.list ?? []);
      pendingList.refresh();
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/booking/pending-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  RxList<BookingListProvider> bookingList = <BookingListProvider>[].obs;

  ScrollController scrollController = ScrollController();

  paginateItemsList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (page < bookingProviderResModel.meta!.pageCount!) {
          page++;
          hitPatientRequestApi();
        }
      }
    });
  }

  Rx<SignupResponseModel> signUpResModel = SignupResponseModel().obs;
  RxBool isHitUserCheck = false.obs;

  hitUserCheck() async {
    isHitUserCheck.value = true;
    try {

      final response = DioClient().get("/api/user/check", skipAuth: false);
      signUpData = SignupResponseModel.fromJson(await response);
      signUpResModel.value = SignupResponseModel.fromJson(await response);

      PreferenceManger().saveRegisterData(signUpResModel.value);
      signUpResModel.refresh();
      update();
      isHitUserCheck.value = false;
    } catch (e, str) {
      isHitUserCheck.value = false;
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/user/check"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitBookingListApi() async {
    try {
      final response = DioClient().get(
        "/api/booking/list",
        skipAuth: false,
        queryParameters: {"page": page, "type": '2'},
      );
      bookingProviderResModel =
          BookingProviderResModel.fromJson(await response);

      bookingList.value = bookingProviderResModel.list ?? [];
      bookingList.refresh();
    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/booking/list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitAcceptRejectApi(
      {required bookingId, required stateId, autoReject = false}) async {
    if (!autoReject) {
      customLoader.show(Get.overlayContext!);
    }
    try {
      final response = DioClient().post(
        "/api/booking/change-state",
        queryParameters: {"id": bookingId, "state_id": stateId},
        skipAuth: false,
      );
      MessageResponseModel messageResponseModel =
          MessageResponseModel.fromJson(await response);
      if (autoReject) {
        showInSnackBar(message: "This order has been auto rejected!");
      } else {
        showInSnackBar(message: messageResponseModel.message ?? "");
      }
      hitPatientRequestApi();
      hitBookingListApi();
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/booking/change-state"));
      // showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

}
