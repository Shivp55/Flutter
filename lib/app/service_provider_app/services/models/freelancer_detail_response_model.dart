import 'package:platform20/app/service_provider_app/services/models/freelance_list_response_model.dart';

class FreelanceDetailResponseModel {
  FreelanceListDataModel? detail;
  String? copyrights;

  FreelanceDetailResponseModel({this.detail, this.copyrights});

  FreelanceDetailResponseModel.fromJson(Map<String, dynamic> json) {
    detail = json['detail'] != null
        ? new FreelanceListDataModel.fromJson(json['detail'])
        : null;
    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.detail != null) {
      data['detail'] = this.detail!.toJson();
    }
    data['copyrights'] = this.copyrights;
    return data;
  }
}
