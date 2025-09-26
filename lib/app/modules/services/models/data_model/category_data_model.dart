import 'package:platform20/app/service_provider_app/services/models/service_list_res_model.dart';

class CategoryDataModel {
  dynamic id;
  dynamic title;
  dynamic stateId;
  dynamic serviceImage;
  dynamic typeId;
  List<ServiceList>? service;

  CategoryDataModel(
      {this.id,
        this.title,
        this.stateId,
        this.serviceImage,
        this.typeId,
        this.service});

  CategoryDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    stateId = json['state_id'];
    serviceImage = json['service_image'];
    typeId = json['type_id'];
    if (json['service'] != null) {
      service = <ServiceList>[];
      json['service'].forEach((v) {
        service!.add(new ServiceList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['state_id'] = this.stateId;
    data['service_image'] = this.serviceImage;
    data['type_id'] = this.typeId;
    if (this.service != null) {
      data['service'] = this.service!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
