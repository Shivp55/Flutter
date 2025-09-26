import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:platform20/app/service_provider_app/Home/models/booking_provider_res_model.dart';
import 'package:platform20/app/service_provider_app/bookings/model/response_model/booking_detail_res_model.dart';

import '../../../../export.dart';

class BookingsDetailControllerProvider extends GetxController {
  @override
  void onInit() {
    _getArgs();
    super.onInit();
  }

  var bookingListProvider;

  _getArgs() {
    if (Get.arguments != null) {
      bookingListProvider = Get.arguments["booking"];
    }
  }

  @override
  void onReady() {
    hitBookingDetailsApi();
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    googleMapController?.dispose();
  }

  BookingDetailResModel bookingDetailResModel = BookingDetailResModel();
  Rx<BookingDetail> bookingDetail = BookingDetail().obs;
  RxBool isLoading = false.obs;

  GoogleMapController? googleMapController;
  final RxSet<Marker> markers = <Marker>{}.obs;
  LatLng lastMapPosition = LatLng(25.171868, 55.297561);
  List<Placemark>? placeMarks;


  void onMapCreated(GoogleMapController mapController) {
    googleMapController = mapController;
    markers.add(Marker(
      markerId: MarkerId(lastMapPosition.toString()),
      position: lastMapPosition,
      // infoWindow: const InfoWindow(
      //   title: 'Really cool place',
      //   snippet: '5 Star Rating',
      // ),
      icon: BitmapDescriptor.defaultMarker,
    ));
  }
  void onAddMarkerButtonPressed() {
    markers.add(Marker(
      markerId: MarkerId(lastMapPosition.toString()),
      position: lastMapPosition,
      infoWindow: const InfoWindow(
        title: 'Customer Location',
        snippet: 'Address',
      ),
      icon: BitmapDescriptor.defaultMarker,
    ));
  }

  Future<void> animateCameraToLatLong() async {
    updateLocation();

    await googleMapController?.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(
            bearing: 0,
            target:lastMapPosition,
            tilt: 0.0,
            zoom: 15)));
    markers.clear();
    markers.add(Marker(
      markerId: MarkerId(''),
      position: lastMapPosition,
      infoWindow: InfoWindow(
        title: 'Marker Location',
        snippet: '(${lastMapPosition.latitude}, ${lastMapPosition.longitude})',
      ),
    ));
    updateLocation();

  }

  updateLocation() async {
    placeMarks = await placemarkFromCoordinates(lastMapPosition.latitude,  lastMapPosition.longitude);
    update();
  }


  hitBookingDetailsApi() async {
    isLoading.value = true;
    try {
      final response = DioClient().get(
        "/api/booking/patient-info",
        queryParameters: {
          "id": bookingListProvider,
        },
        skipAuth: false,
      );
      bookingDetailResModel = BookingDetailResModel.fromJson(await response);
      if (bookingDetailResModel.detail != null) {
        bookingDetail.value = bookingDetailResModel.detail!;
        isLoading.value = false;
        update();
      }

    } catch (e, str) {
      print("eeeeeee$e\n$str");
      isLoading.value = false;
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/booking/patient-info"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
    updateMapLocationMarker();
  }

  updateMapLocationMarker()async{
    print(bookingDetailResModel.detail?.createdBy?.latitude);
    lastMapPosition=LatLng(double.parse(bookingDetail.value.createdBy?.latitude??"25.171868"), double.parse(bookingDetail.value.createdBy?.longitude??"55.297561"));
    await Future.delayed(Duration(seconds: 2));
    print(lastMapPosition);
    animateCameraToLatLong();
  }

  hitAcceptRejectApi({stateID}) async {
    customLoader.show(Get.overlayContext!);
    try {
      final response = DioClient().post(
        "/api/booking/change-state",
        queryParameters: {"id": bookingDetail.value.id, "state_id": stateID},
        skipAuth: false,
      );
      MessageResponseModel messageResponseModel =
          MessageResponseModel.fromJson(await response);
      hitBookingDetailsApi();
      if (stateID == STATE_COMPLETED || stateID == STATE_REJECTED) {
        Get.back(result: true);
      }
      showInSnackBar(message: messageResponseModel.message ?? "");
      customLoader.hide();
    } catch (e, str) {
      customLoader.hide();
      Future.error(NetworkExceptions.getDioException(
          e, str, "/api/booking/change-state"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }
}
