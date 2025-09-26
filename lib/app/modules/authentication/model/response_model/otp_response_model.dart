import 'package:platform20/export.dart';

class OtpResponseModel {
  String? accessToken;
  UserDetailDataModel? detail;
  String? message;
  String? copyrights;

  OtpResponseModel({this.accessToken, this.detail, this.message, this.copyrights});

  OtpResponseModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access-token'];
    detail = json['detail'] != null ? new UserDetailDataModel.fromJson(json['detail']) : null;
    message = json['message'];
    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access-token'] = this.accessToken;
    if (this.detail != null) {
      data['detail'] = this.detail!.toJson();
    }
    data['message'] = this.message;
    data['copyrights'] = this.copyrights;
    return data;
  }
}
