import 'package:platform20/app/modules/authentication/model/data_model/user_details_data_model.dart';

class SignupResponseModel {
  String? accessToken;
  String? message;
  UserDetailDataModel? detail;

  String? copyrights;

  SignupResponseModel(
      {this.accessToken, this.message, this.detail, this.copyrights});

  SignupResponseModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['access-token'];
    message = json['message'];
    detail = json['detail'] != null
        ? new UserDetailDataModel.fromJson(json['detail'])
        : null;
    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access-token'] = this.accessToken;
    data['message'] = this.message;
    if (this.detail != null) {
      data['detail'] = this.detail!.toJson();
    }
    data['copyrights'] = this.copyrights;
    return data;
  }
}
