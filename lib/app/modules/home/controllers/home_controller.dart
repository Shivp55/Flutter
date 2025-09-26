/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:platform20/app/core/location_details.dart';
import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../../../export.dart';
import '../../services/models/data_model/service_provider_response_model.dart';

class HomeController extends GetxController {
  final LatLng centerLatLng = LatLng(25.171868, 55.297561);
  final PreferenceManger _preferenceManger = PreferenceManger();

  final RxSet<Marker> markers = <Marker>{}.obs;
  LatLng lastMapPosition = LatLng(30.707600, 76.715126);

  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  ScrollController scrollController = ScrollController();
  RxString selectedCategory = '0'.obs;

  RxList<CategoryDataModel> categoryList = <CategoryDataModel>[].obs;

  Rx<SignupResponseModel> signUpResModel = SignupResponseModel().obs;

  Rx<ChooseRoleModel> userRole = ChooseRoleModel().obs;

  var categoryId;

  RxList<ServicesProviderList> servicesProviderList =
      <ServicesProviderList>[].obs;
  RxList<ServiceList> services = <ServiceList>[].obs;
  RxList<ServiceList> topRatedServices = <ServiceList>[].obs;
  RxList<ServiceList> servicesIIID = <ServiceList>[].obs;

  List<String>? ratingList = [
    'Excellent',
    'Very Good',
    'Good',
    'Satisfactory',
  ];

  var TypeID;
  var latitude;
  var longitude;
  RxString location = ''.obs;

  List<Placemark>? placeMarks;

  var selectedIndexService;
  var selectServiceId;
  var selectServiceTitle;

  GoogleMapController? googleMapController;
  var selectedIndexRating;
  var selectRatingId;

  CameraPosition? kGooglePlex;

  RxInt selectedFilterIndex = 0.obs;
  final preferenceManager = Get.find<PreferenceManger>();
  RxBool isDataLoading = false.obs;
  TextEditingController addressTextController = TextEditingController();
  FocusNode addressFocusNode = FocusNode();
  TextEditingController searchTextController = TextEditingController();

  Rx<SignupResponseModel> signupResponseModel = SignupResponseModel().obs;
  int page = 0;

  ServiceListResModel serviceListResModel = ServiceListResModel();
  ServiceListResModel topServiceListResModel = ServiceListResModel();

  onReady() async {
    if (currentLatitude != null) {
      getAddressFromLatLong();
    }
    _getUserRole();
    if (await PreferenceManger().getAuthToken() != null) {
      _getSavedLoginData();
      hitUserCheck();
    }
    hitServiceTypeListApi();


    super.onReady();
  }

  hitUserCheck() async {
    try {
      final response = DioClient().get("/api/user/check", skipAuth: false);
      signUpData = SignupResponseModel.fromJson(await response);
      signUpResModel.value = SignupResponseModel.fromJson(await response);
      PreferenceManger().saveRegisterData(signUpResModel.value);

    } catch (e, str) {
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/user/check"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  _getUserRole() async {
    userRole.value = await getUserRole();
    roleType = userRole.value.roleType;
  }

  hitServiceTypeListApi() async {
    try {
      final response = DioClient().get("/api/service/category-list",
          queryParameters: {'type_id': 0,
            'search': searchTextController.text
          }, skipAuth: false);
      CategoryListResponseModel serviceTypeListResModel =
          CategoryListResponseModel.fromJson(await response);
      categoryList.value = serviceTypeListResModel.list ?? [];


      hitTopServiceListingApi();
      hitServiceListingForIdApi();
      update();
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/service/category-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }


  _getSavedLoginData() async {
    await preferenceManager.getSavedLoginData().then((value) {
      try {
        signupResponseModel.value = value;
      } catch (e) {
        signupResponseModel.value = SignupResponseModel.fromJson(value);
      }
      signupResponseModel.refresh();
    });
  }

  hitLogoutApiCall({isShow = true}) async {
    customLoader.show(Get.context);
    try {
      final response = DioClient().get("/api/user/logout", skipAuth: false);
      ErrorMessageResponseModel messageModel =
          ErrorMessageResponseModel.fromJson(await response);
      customLoader.hide();
      preferenceManager.clearLoginData();
      preferenceManager.setFaceEnable(false);

      await GoogleSignIn().signOut();

      if (isShow == true) {
        showInSnackBar(message: messageModel.message!);
        Get.offAllNamed(AppRoutes.chooseRole);
      } else {
        Get.offAllNamed(AppRoutes.logIn);
      }
    } catch (e, str) {
      customLoader.hide();
      preferenceManager.clearLoginData();
      Future.error(NetworkExceptions.getDioException(e, str, "/user/logout"));
      if (isShow == true) {
        showInSnackBar(message: NetworkExceptions.messageData);
      }
    }
  }

  hitLoginScreenCall() {
    Get.offAllNamed(AppRoutes.logIn);
  }

  hitRegiterScreenCall() {
    Get.offAllNamed(AppRoutes.signUp);
  }


  hitTopServiceListingApi({typeId, isLoader = true}) async {
    try {
      await DioClient()
          .get("/api/service/top-rated",
              queryParameters: {
                "page": page,
                "min_rating": 4,
                'category_id': typeId == null ? '' : typeId,
                'service_id': selectServiceId != null ? selectServiceId : '',
                'rating': selectRatingId == null ? '' : selectRatingId,
                'search': searchTextController.text.trim() ?? '',
                'lati': latitude == null ? '' : latitude,
                'long': longitude == null ? '' : longitude,
              },
              skipAuth: false)
          .then((value) {
        if (value != null) {
          topServiceListResModel = ServiceListResModel.fromJson(value);

          topRatedServices.value = topServiceListResModel.list ?? [];
          topRatedServices.sort((a, b) {
            return double.parse(b.serviceAvgRating)
                .compareTo(double.parse(a.serviceAvgRating));
          });
        }
        update();
        customLoader.hide();
      }).onError((error, stackTrace) {
        customLoader.hide();
      });

      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/top-rated"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  hitServiceListingForIdApi() async {
    print("searchTextController.text ${searchTextController.text}");
    try {
      await DioClient()
          .get("/api/service/list",
              queryParameters: {
                "page": '',
                'category_id': '',
                'service_id': '',
                'rating': '',
                'search': "",
                'lati': '',
                'long': '',
              },
              skipAuth: false)
          .then((value) {
        if (value != null) {
          serviceListResModel = ServiceListResModel.fromJson(value);
          servicesIIID.value = serviceListResModel.list ?? [];

        }
        customLoader.hide();
      }).onError((error, stackTrace) {
        customLoader.hide();
      });

      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(
          NetworkExceptions.getDioException(e, str, "/api/service/list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  Future getGeoLocationPosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    customLoader.show(Get.context);
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      customLoader.hide();

      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        customLoader.hide();

        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      customLoader.hide();
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    return await Geolocator.getCurrentPosition();
  }

  Future getAddressFromLatLong() async {
    List placemarks =
        await placemarkFromCoordinates(currentLatitude, currentLongitude);
    Placemark place = placemarks[0];
    location.value = '${place.locality}, ${place.postalCode}, ${place.country}';
    customLoader.hide();
    update();
  }

  updateLocationApiCall() async {
    try {
      final response = DioClient().post(
        "/api/user/update-user-location",
        skipAuth: false,
        data: FormData.fromMap({
          "User[latitude]": currentLatitude,
          "User[longitude]": currentLongitude,
          "User[location]": location.value,
        }),
      );
      SignupResponseModel signUpResModel =
          SignupResponseModel.fromJson(await response);
      saveDataToLocalStorage(signUpResModel);
      if (await PreferenceManger().getAuthToken() != null) {
        _getSavedLoginData();
      }
      //  showInSnackBar(message: signUpResModel.message.toString());
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/user/update-user-location"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  saveDataToLocalStorage(SignupResponseModel? signUpResponseModel) async {
    await _preferenceManger
        .saveAuthToken(signUpResponseModel?.accessToken ?? "");
    await _preferenceManger.setLoginData(signUpResponseModel);
  }

  void onCameraMove(CameraPosition position) {
    lastMapPosition = position.target;
  }

  void onAddMarkerButtonPressed() {
    markers.add(Marker(
      markerId: MarkerId(lastMapPosition.toString()),
      position: lastMapPosition,
      infoWindow: const InfoWindow(
        title: 'Really cool place',
        snippet: '5 Star Rating',
      ),
      icon: BitmapDescriptor.defaultMarker,
    ));
  }

  Future<void> animateCameraToLatLong({lat, long}) async {
    latitude = double.parse(lat);
    longitude = double.parse(long);
    updateLocation();
    await googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(
            bearing: 192.8334901395799,
            target: LatLng(double.parse(lat), double.parse(long)),
            tilt: 0.0,
            zoom: 19.151926040649414)));
    markers.clear();
    markers.add(Marker(
      markerId: MarkerId(''),
      position: LatLng(latitude, longitude),
      infoWindow: InfoWindow(
        title: 'Marker Location',
        snippet: '($latitude, $longitude)',
      ),
    ));
    updateLocation();
  }

  updateLocation() async {
    placeMarks = await placemarkFromCoordinates(latitude, longitude);
    addressTextController.text =
        "${placeMarks?.first.name} ${placeMarks?.first.subLocality} ${placeMarks?.first.locality}, ${placeMarks?.first.postalCode}";
    update();
  }

  void onMapCreated(GoogleMapController mapController) {
    googleMapController = mapController;
  }
}
