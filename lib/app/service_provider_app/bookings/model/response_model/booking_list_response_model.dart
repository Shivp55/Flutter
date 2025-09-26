import 'package:platform20/app/core/model/meta.dart';
import 'package:platform20/app/service_provider_app/bookings/model/data_model/booking_data_model.dart';

class BookingListResponseModel {
  List<BookingDataModel>? list;
  Links? links;
  Meta? meta;
  String? copyrights;

  BookingListResponseModel({this.list, this.links, this.meta, this.copyrights});

  BookingListResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <BookingDataModel>[];
      json['list'].forEach((v) {
        list!.add(new BookingDataModel.fromJson(v));
      });
    }
    links = json['_links'] != null ? new Links.fromJson(json['_links']) : null;
    meta = json['_meta'] != null ? new Meta.fromJson(json['_meta']) : null;

    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    if (this.links != null) {
      data['_links'] = this.links!.toJson();
    }
    if (this.meta != null) {
      data['_meta'] = this.meta!.toJson();
    }
    data['copyrights'] = this.copyrights;
    return data;
  }
}
