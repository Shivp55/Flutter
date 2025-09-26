import 'package:platform20/app/core/model/meta.dart';
import 'package:platform20/app/modules/notifications/model/data_model/notification_data_model.dart';

class NotificationResponseModel {
  List<NotificationDataModel>? list;
  Links? lLinks;
  Meta? mMeta;
  String? copyrights;

  NotificationResponseModel({this.list, this.lLinks, this.mMeta, this.copyrights});

  NotificationResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <NotificationDataModel>[];
      json['list'].forEach((v) {
        list!.add(new NotificationDataModel.fromJson(v));
      });
    }
    lLinks = json['_links'] != null ? new Links.fromJson(json['_links']) : null;
    mMeta = json['_meta'] != null ? new Meta.fromJson(json['_meta']) : null;
    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    if (this.lLinks != null) {
      data['_links'] = this.lLinks!.toJson();
    }
    if (this.mMeta != null) {
      data['_meta'] = this.mMeta!.toJson();
    }
    data['copyrights'] = this.copyrights;
    return data;
  }
}
