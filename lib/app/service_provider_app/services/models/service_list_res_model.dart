import 'dart:convert';

import 'package:platform20/app/core/model/meta.dart';

ServiceListResModel serviceListResModelFromJson(String str) =>
    ServiceListResModel.fromJson(json.decode(str));

String serviceListResModelToJson(ServiceListResModel data) =>
    json.encode(data.toJson());

class ServiceListResModel {
  List<ServiceList>? list;
  Links? links;
  Meta? meta;
  String? copyrights;

  ServiceListResModel({
    this.list,
    this.links,
    this.meta,
    this.copyrights,
  });

  factory ServiceListResModel.fromJson(Map<String, dynamic> json) =>
      ServiceListResModel(
        list: json["list"] == null
            ? []
            : List<ServiceList>.from(
                json["list"]!.map((x) => ServiceList.fromJson(x))),
        links: json["_links"] == null ? null : Links.fromJson(json["_links"]),
        meta: json["_meta"] == null ? null : Meta.fromJson(json["_meta"]),
        copyrights: json["copyrights"],
      );

  Map<String, dynamic> toJson() => {
        "list": list == null
            ? []
            : List<dynamic>.from(list!.map((x) => x.toJson())),
        "_links": links?.toJson(),
        "_meta": meta?.toJson(),
        "copyrights": copyrights,
      };
}

class ServiceList {
  int? id;
  String? title;
  String? price;
  String? deposit;
  String? description;
  String? duration;
  String? currencySymbol;
  String? currency;
  String? createdByName;
  String? createdByAddress;
  String? createdByContact;
  String? createdByCountryCode;
  String? createdByEmail;
  String? createdByProfileImage;
  String? serviceImage;
  String? createdByBio;
  String? createdByWebsiteLink;
  String? createdByFreshaLink;
  String? createdByGoogleLink;
  String? createdByInstagramLink;
  String? createdByFacebookLink;
  String? createdByLinkedinLink;


  String? address;
  int? stateId;
  int? typeId;
  int? categoryId;
  dynamic categoryTitle;
  DateTime? createdOn;
  dynamic serviceAvgRating;
  int? createdById;

  //ADDED
  List<ServiceImage>? images;

  ServiceList(
      {this.id,
      this.title,
      this.price,
      this.duration,
      this.description,
      this.serviceImage,
      this.stateId,
      this.typeId,
      this.deposit,
      this.address,
      this.createdOn,
      this.createdByName,
      this.createdByAddress,
      this.createdByContact,
      this.createdByCountryCode,
      this.createdByEmail,
      this.createdByBio,
      this.createdByWebsiteLink,
      this.createdByFreshaLink,
      this.createdByGoogleLink,
      this.createdByInstagramLink,
      this.createdByFacebookLink,
      this.createdByLinkedinLink,
      this.createdByProfileImage,
      this.serviceAvgRating,
      this.categoryId,
      this.categoryTitle,
      this.createdById,this.currencySymbol,this.currency,
      this.images});

  factory ServiceList.fromJson(Map<String, dynamic> json) => ServiceList(
        id: json["id"],
        title: json["title"],
        price: json["price"],
        // category: json["category"],
        duration: json["duration"],
        serviceImage: json["service_image"],
        description: json["description"],
        deposit: json["deposit"],
        stateId: json["state_id"],
        address: json["address"],
        typeId: json["type_id"],
        createdByName: json["createdByName"],
        createdByBio: json["createdByBio"],
        createdByWebsiteLink: json["createdByWebsiteLink"],
        createdByFreshaLink: json["createdByFreshaLink"],
        createdByGoogleLink: json["createdByGoogleLink"],
        createdByInstagramLink: json["createdByInstagramLink"],
        createdByFacebookLink: json["createdByFacebookLink"],
        createdByLinkedinLink: json["createdByLinkedinLink"],
        createdByAddress: json["createdByAddress"],
        createdByContact: json["createdByContact"],
        categoryTitle: json["category_title"],
        createdByCountryCode: json["createdByCountryCode"],
        createdByEmail: json["createdByEmail"],
        createdByProfileImage: json["createdByProfileImage"],
        currencySymbol: json["currency_symbol"],
        currency: json["currency"],
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
        serviceAvgRating: json["service_avg_rating"],
        createdById: json["created_by_id"],
        images: json["images"] == null
            ? []
            : List<ServiceImage>.from(
                json["images"]!.map((x) => ServiceImage.fromJson(x))),
        categoryId: json["category_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "price": price,
        "duration": duration,
        "description": description,
        "service_image": serviceImage,
        "address": address,
        "state_id": stateId,
        "createdByName": createdByName,
        "type_id": typeId,
        "category_title": categoryTitle,
        "created_on": createdOn?.toIso8601String(),
        "service_avg_rating": serviceAvgRating,
        "created_by_id": createdById,
        "images": images == null
            ? []
            : List<dynamic>.from(images!.map((x) => x.toJson())),
        "category_id": categoryId,
        "currency_symbol":currencySymbol,"currency":currency,
      };
}


class Availability {
  int? id;
  int? serviceId;
  int? dayId;
  String? startTime;
  String? endTime;
  int? stateId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;

  Availability({
    this.id,
    this.serviceId,
    this.dayId,
    this.startTime,
    this.endTime,
    this.stateId,
    this.typeId,
    this.createdOn,
    this.createdById,
  });

  factory Availability.fromJson(Map<String, dynamic> json) => Availability(
        id: json["id"],
        serviceId: json["service_id"],
        dayId: json["day_id"],
        startTime: json["start_time"],
        endTime: json["end_time"],
        stateId: json["state_id"],
        typeId: json["type_id"],
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "service_id": serviceId,
    "day_id": dayId,
    "start_time": startTime,
    "end_time": endTime,
    "state_id": stateId,
    "type_id": typeId,
    "created_on": createdOn?.toIso8601String(),
    "created_by_id": createdById,
  };
}

class ServiceImage {
  int? id;
  String? name;
  int? size;
  String? key;
  String? url;
  String? modelType;
  int? modelId;
  int? projectId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;

  ServiceImage({
    this.id,
    this.name,
    this.size,
    this.key,
    this.url,
    this.modelType,
    this.modelId,
    this.projectId,
    this.typeId,
    this.createdOn,
    this.createdById,
  });

  factory ServiceImage.fromJson(Map<String, dynamic> json) => ServiceImage(
    id: json["id"],
    name: json["name"],
    size: json["size"],
    key: json["key"],
    url: json["url"],
    modelType: json["model_type"],
    modelId: json["model_id"],
    projectId: json["project_id"],
    typeId: json["type_id"],
    createdOn: json["created_on"] == null
        ? null
        : DateTime.parse(json["created_on"]),
    createdById: json["created_by_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "size": size,
    "key": key,
    "url": url,
    "model_type": modelType,
    "model_id": modelId,
    "project_id": projectId,
    "type_id": typeId,
    "created_on": createdOn?.toIso8601String(),
    "created_by_id": createdById,
  };
}