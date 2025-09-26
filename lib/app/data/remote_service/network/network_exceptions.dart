/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

// Package imports:

import '../../../../export.dart';

class NetworkExceptions {
  static String messageData = "";

  static getDioException(error, stackTrace, endPoint) {
    if (error is Exception) {
      try {
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              return messageData = strRequestCancelled;
            case DioExceptionType.connectionTimeout:
              return messageData = strConnectionTimeOut;
            case DioExceptionType.unknown:
              // Get.find<PreferenceManger>().clearLoginData();
              List<String>? dateParts = error.message?.split(":");
              List<String> message = dateParts![2].split(",");

              if (message[0].trim() == strConnectionRefused) {
                return messageData = strServerUnderMaintance;
              } else if (message[0].trim() == strNetworkUnReachable) {
                return messageData = strNetworkUnReachable;
              } else if (dateParts[1].trim() == strFalidToHostLookup) {
                return messageData = strNoInternetConnection;
              } else {
                return messageData = dateParts[1];
              }
            case DioExceptionType.receiveTimeout:
              return messageData = strTimeOut;
            case DioExceptionType.badResponse:
              switch (error.response!.statusCode) {
                case 400:
                  Map<String, dynamic> data = error.response?.data;
                  if (data.values.elementAt(0).runtimeType == String) {
                    crashReport(
                        "'Error message : ${data.values.elementAt(0)}.'" +
                            "\n" +
                            "Api url: ${baseUrl + endPoint}" +
                            "\n" +
                            error.toString(),
                        stackTrace);
                    return messageData = data.values.elementAt(0);
                  } else {
                    Map<String, dynamic> datas = data.values.elementAt(0);
                    if (data.values.elementAt(0) == null) {
                      var dataValue =
                          MessageResponseModel.fromJson(error.response?.data)
                              .message;
                      crashReport(
                          "'Error message : $dataValue.'" +
                              "\n" +
                              "Api url: ${baseUrl + endPoint}" +
                              "\n" +
                              error.toString(),
                          stackTrace);
                      return dataValue == null
                          ? messageData = strUnauthorizedRequest
                          : messageData = dataValue;
                    } else {
                      crashReport(
                          "'Error message : ${datas.values.first[0]}.'" +
                              "\n" +
                              "Api url: ${baseUrl + endPoint}" +
                              "\n" +
                              error.toString(),
                          stackTrace);
                      return messageData = datas.values.first[0];
                    }
                  }
                case 401:
                  Get.find<PreferenceManger>().clearLoginData();
                  Get.offAllNamed(AppRoutes.logIn);
                  return messageData = "Session Expired";
                /*try {
                    messageData = error.response?.data['message'] ??
                        strUnauthorizeException;
                    crashReport(
                        "'Error message : $messageData.'" +
                            "\n" +
                            "Api url: ${baseUrl + endPoint}" +
                            "\n" +
                            error.toString(),
                        stackTrace);
                    return messageData = error.response?.data['message'] ??
                        strUnauthorizeException;
                  } catch (err) {
                    messageData = strUnauthorizeException;
                    crashReport(
                        "'Error message : $messageData.'" +
                            "\n" +
                            "Api url: ${baseUrl + endPoint}" +
                            "\n" +
                            error.toString(),
                        stackTrace);
                    return messageData = strUnauthorizeException;
                  }*/
                case 403:
                  Get.find<PreferenceManger>().clearLoginData();
                  Get.offAllNamed(AppRoutes.logIn);
                  return messageData = "Session Expired";
                  PreferenceManger().clearLoginData();
                  messageData = error.response?.data['message'] ?? strForbidden;
                  crashReport(
                      "'Error message : $messageData.'" +
                          "\n" +
                          "Api url: ${baseUrl + endPoint}" +
                          "\n" +
                          error.toString(),
                      stackTrace);
                  return "Session expired";
                case 404:
                  return messageData = strNotFound;
                case 408:
                  messageData = strRequestTimeOut;
                  crashReport(
                      "'Error message : $messageData.'" +
                          "\n" +
                          "Api url: ${baseUrl + endPoint}" +
                          "\n" +
                          error.toString(),
                      stackTrace);
                  return messageData;
                case 500:
                  messageData = strInternalServerError;
                  crashReport(
                      "'Error message : $messageData.'" +
                          "\n" +
                          "Api url: ${baseUrl + endPoint}" +
                          "\n" +
                          error.toString(),
                      stackTrace);
                  return messageData;
                case 503:
                  messageData = strServiceUnavailable;
                  crashReport(
                      "'Error message : $messageData.'" +
                          "\n" +
                          "Api url: ${baseUrl + endPoint}" +
                          "\n" +
                          error.toString(),
                      stackTrace);
                  return messageData;
                default:
                  return messageData = strSomethingWorg;
              }
            case DioErrorType.sendTimeout:
              return messageData = strTimeOut;
            case DioErrorType.badCertificate:
              return messageData = strBadCertificate;
            case DioErrorType.connectionError:
              return messageData = strConnectionError;
          }
        } else if (error is SocketException) {
          return messageData = strSocketExceptions;
        } else {
          return messageData = strUnExceptedExption;
        }
      } on FormatException catch (_) {
        return messageData = strFormetException;
      } catch (_) {
        return messageData = strUnExceptedExption;
      }
    } else {
      return error.toString().contains(strNotSubType)
          ? messageData = strUnableToProcessData
          : messageData = strUnExceptedExption;
    }
  }
}

crashReport(error, stackTrace) {
  FlutterLogger.getInstance().recordCrash(
      stackTrace: error.toString() + stackTrace.toString(),
      reportURL: crashBaseUrl);
}
