// To parse this JSON data, do
//
//     final serviceProviderResponseModel = serviceProviderResponseModelFromJson(jsonString);

import 'dart:convert';

import '../../../core/model/meta.dart';

ServiceProviderResponseModel serviceProviderResponseModelFromJson(String str) => ServiceProviderResponseModel.fromJson(json.decode(str));

String serviceProviderResponseModelToJson(ServiceProviderResponseModel data) => json.encode(data.toJson());

class ServiceProviderResponseModel {
  List<ServiceProviderList>? list;
  Links? links;
  Meta? meta;
  String? copyrights;

  ServiceProviderResponseModel({
    this.list,
    this.links,
    this.meta,
    this.copyrights,
  });

  factory ServiceProviderResponseModel.fromJson(Map<String, dynamic> json) => ServiceProviderResponseModel(
        list: json["list"] == null ? [] : List<ServiceProviderList>.from(json["list"]!.map((x) => ServiceProviderList.fromJson(x))),
        links: json["_links"] == null ? null : Links.fromJson(json["_links"]),
        meta: json["_meta"] == null ? null : Meta.fromJson(json["_meta"]),
        copyrights: json["copyrights"],
      );

  Map<String, dynamic> toJson() => {
        "list": list == null ? [] : List<dynamic>.from(list!.map((x) => x.toJson())),
        "_links": links?.toJson(),
        "_meta": meta?.toJson(),
        "copyrights": copyrights,
      };
}

class Links {
  First? self;
  First? first;
  First? last;

  Links({
    this.self,
    this.first,
    this.last,
  });

  factory Links.fromJson(Map<String, dynamic> json) => Links(
        self: json["self"] == null ? null : First.fromJson(json["self"]),
        first: json["first"] == null ? null : First.fromJson(json["first"]),
        last: json["last"] == null ? null : First.fromJson(json["last"]),
      );

  Map<String, dynamic> toJson() => {
        "self": self?.toJson(),
        "first": first?.toJson(),
        "last": last?.toJson(),
      };
}

class First {
  String? href;

  First({
    this.href,
  });

  factory First.fromJson(Map<String, dynamic> json) => First(
        href: json["href"],
      );

  Map<String, dynamic> toJson() => {
        "href": href,
      };
}

class ServiceProviderList {
  int? id;
  String? profession;
  String? providerName;
  String? imageFile;
  String? ratings;
  int? stateId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;
  String? serviceName;

  ServiceProviderList({
    this.id,
    this.profession,
    this.providerName,
    this.imageFile,
    this.ratings,
    this.stateId,
    this.typeId,
    this.createdOn,
    this.createdById,
    this.serviceName,
  });

  factory ServiceProviderList.fromJson(Map<String, dynamic> json) => ServiceProviderList(
        id: json["id"],
        profession: json["profession"],
        providerName: json["provider_name"],
        imageFile: json["image_file"],
        ratings: double.parse("${json["ratings"] ?? "0"}").toStringAsFixed(1),
        stateId: json["state_id"],
        typeId: json["type_id"],
        createdOn: json["created_on"] == null ? null : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
        serviceName: json["service_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "profession": profession,
        "provider_name": providerName,
        "image_file": imageFile,
        "ratings": ratings,
        "state_id": stateId,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "created_by_id": createdById,
        "service_name": serviceName,
      };
}
