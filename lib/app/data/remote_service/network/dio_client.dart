/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:platform20/app/modules/logger/log_interceptor.dart' as LogInterceptor;
import 'package:platform20/export.dart';

const _defaultConnectTimeout = Duration();
const _defaultReceiveTimeout = Duration();


// String baseUrl = "https://mars.toxsl.in/platform20-2170-yii2/";
// String crashBaseUrl =
//     "https://mars.toxsl.in/platform20-2170-yii2/api/log/exception";



  String baseUrl = "https://theplatformyou.com/";
  String crashBaseUrl = "https://theplatformyou.com/api/log/exception";
// String baseUrl = "http://192.168.2.168:8012/";
// String crashBaseUrl = "http://192.168.2.168:8012/api/log/exception";

setContentType() { 
  return "application/json";
}

class DioClient {
  static late Dio _dio;

  final List<Interceptor>? interceptors;

  DioClient({
    this.interceptors,
  }) {
    _dio = Dio();
    _dio
      ..options.baseUrl = baseUrl
      ..options.connectTimeout = _defaultConnectTimeout
      ..options.receiveTimeout = _defaultReceiveTimeout
      ..httpClientAdapter
      ..options.contentType = setContentType()
      ..options.headers = {
        'Content-Type': setContentType(),
      };

    if (interceptors?.isNotEmpty ?? false) {
      _dio.interceptors.addAll(interceptors!);
    }
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor.LogInterceptor(
          responseBody: true,
          error: true,
          requestHeader: true,
          responseHeader: false,
          request: false,
          requestBody: true));
    }
  }

  Future<dynamic> get(String uri,
      {Map<String, dynamic>? queryParameters,
      Options? options,
      CancelToken? cancelToken,
      ProgressCallback? onReceiveProgress,
      bool? skipAuth}) async {
    try {
      if (skipAuth == false) {
        var token;
        await Get.find<PreferenceManger>().getAuthToken().then((value) {
          token = value;
        });
        debugPrint("token $token");

        if (token != null) {
          options = Options(headers: {"Authorization": "Bearer $token"});
        }
      }
      var response = await _dio.get(
        uri,
        queryParameters: queryParameters,
        options:
            options ?? Options(headers: {'User-Agent': await getUserAgent()}),
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data;
    } on SocketException catch (e) {
      throw SocketException(e.toString());
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> post(String uri,
      {data,
      Map<String, dynamic>? queryParameters,
      Options? options,
      CancelToken? cancelToken,
      ProgressCallback? onSendProgress,
      ProgressCallback? onReceiveProgress,
      bool? skipAuth}) async {
    try {
      if (skipAuth == false) {
        var token;
        await Get.find<PreferenceManger>().getAuthToken().then((value) {
          token = value;
        });
        debugPrint("authorization============ $token");

        if (token != null) {
          if (options == null) {
            options = Options(headers: {"Authorization": "Bearer $token"});
          }
        }
      }
      var response = await _dio.post(
        uri,
        data: data,
        queryParameters: queryParameters,
        options:
            options ?? Options(headers: {'User-Agent': await getUserAgent()}),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data;
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> put(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      var response = await _dio.put(
        uri,
        data: data,
        queryParameters: queryParameters,
        options:
            options ?? Options(headers: {'User-Agent': await getUserAgent()}),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
      // return response.data;
    } on FormatException catch (_) {
      throw FormatException("Unable to process the data");
    } catch (e) {
      throw e;
    }
  }

  Future getUserAgent() async {
    DeviceDetails details = DeviceDetails();
    DeviceInfoPlugin info = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await info.androidInfo;
      details.deviceName = androidDeviceInfo.model;
      details.deviceVersion = androidDeviceInfo.version.release;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosDeviceInfo = await info.iosInfo;
      details.deviceName = iosDeviceInfo.model;
      details.deviceVersion = iosDeviceInfo.systemVersion;
    }
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return "Platform20/${packageInfo.version} (${details.deviceName} / ${details.deviceVersion})";
  }



}

class DeviceDetails {
  String? deviceName;
  String? deviceID;
  String? deviceVersion;
  String? deviceType;

  DeviceDetails(
      {this.deviceName, this.deviceID, this.deviceVersion, this.deviceType});
}
