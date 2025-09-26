// To parse this JSON data, do
//
//     final forgotResponseModel = forgotResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:platform20/app/modules/authentication/model/data_model/user_details_data_model.dart';

ForgotResponseModel forgotResponseModelFromJson(String str) => ForgotResponseModel.fromJson(json.decode(str));

String forgotResponseModelToJson(ForgotResponseModel data) => json.encode(data.toJson());

class ForgotResponseModel {
  String message;
  String token;
  UserDetailDataModel detail;
  String copyrights;

  ForgotResponseModel({
    required this.message,
    required this.token,
    required this.detail,
    required this.copyrights,
  });

  ForgotResponseModel copyWith({
    String? message,
    String? token,
    UserDetailDataModel? detail,
    String? copyrights,
  }) =>
      ForgotResponseModel(
        message: message ?? this.message,
        token: token ?? this.token,
        detail: detail ?? this.detail,
        copyrights: copyrights ?? this.copyrights,
      );

  factory ForgotResponseModel.fromJson(Map<String, dynamic> json) => ForgotResponseModel(
        message: json["message"],
        token: json["token"],
        detail: UserDetailDataModel?.fromJson(json["detail"]),
        copyrights: json["copyrights"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "token": token,
        "detail": detail.toJson(),
        "copyrights": copyrights,
      };
}
