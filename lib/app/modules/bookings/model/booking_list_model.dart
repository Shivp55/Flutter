// To parse this JSON data, do
//
//     final bookingListResponseModel = bookingListResponseModelFromJson(jsonString);

import 'dart:convert';

BookingListResponseModel bookingListResponseModelFromJson(String str) =>
    BookingListResponseModel.fromJson(json.decode(str));

String bookingListResponseModelToJson(BookingListResponseModel data) =>
    json.encode(data.toJson());

class BookingListResponseModel {
  List<BookingList>? list;
  Links? links;
  Meta? meta;
  String? copyrights;

  BookingListResponseModel({
    this.list,
    this.links,
    this.meta,
    this.copyrights,
  });

  factory BookingListResponseModel.fromJson(Map<String, dynamic> json) =>
      BookingListResponseModel(
        list: json["list"] == null
            ? []
            : List<BookingList>.from(
                json["list"]!.map((x) => BookingList.fromJson(x))),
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

class BookingList {
  int? id;
  String? startTime;
  String? endTime;
  DateTime? date;
  dynamic dayId;
  String? price;
  String? totalPrice;
  int? stateId;
  int? typeId;
  String? fullName;
  String? duration;
  String? email;
  dynamic commissionPrice;
  DateTime? dateOfBirth;
  int? gender;
  String? contactNo;
  String? profileFile;
  String? providerFullName;
  String? providerEmail;
  String? providerProfile;
  int? createdById;
  DateTime? providerDateOfBirth;
  int? providerId;
  bool? isMsg;
  Service? service;


  BookingList({
    this.id,
    this.startTime,
    this.endTime,
    this.date,
    this.dayId,
    this.price,
    this.totalPrice,
    this.stateId,
    this.duration,
    this.typeId,
    this.fullName,
    this.email,
    this.commissionPrice,
    this.dateOfBirth,
    this.gender,
    this.contactNo,
    this.profileFile,
    this.providerFullName,
    this.providerEmail,
    this.providerProfile,
    this.createdById,
    this.providerDateOfBirth,
    this.providerId,
    this.isMsg,
    this.service,
  });

  factory BookingList.fromJson(Map<String, dynamic> json) => BookingList(
        id: json["id"],
        startTime: json["start_time"],
        endTime: json["end_time"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        dayId: json["day_id"],
        price: json["price"],
        totalPrice: json["total_price"],
        stateId: json["state_id"],
        typeId: json["type_id"],
    duration: json["duration"],
        fullName: json["full_name"],
        email: json["email"],
        commissionPrice: json["commission_price"],
        dateOfBirth: json["date_of_birth"] == null
            ? null
            : DateTime.parse(json["date_of_birth"]),
        gender: json["gender"],
        contactNo: json["contact_no"],
        profileFile: json["profile_file"],
        providerFullName: json["provider_full_name"],
        providerEmail: json["provider_email"],
        providerProfile: json["provider_profile_file"],
        providerDateOfBirth: json["provider_date_of_birth"] == null
            ? null
            : DateTime.parse(json["provider_date_of_birth"]),
        providerId: json["provider_id"],
        createdById: json["created_by_id"],
        isMsg: json["is_message"] ?? false,
        service:
            json["service"] == null ? null : Service.fromJson(json["service"]),
   // currency:json["currency"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "start_time": startTime,
        "end_time": endTime,
        "date": date?.toIso8601String(),
        "day_id": dayId,
        "price": price,
        "total_price": totalPrice,
        "state_id": stateId,
        "type_id": typeId,
        "duration": duration,
        "full_name": fullName,
        "created_by_id": createdById,
        "email": email,
        "commission_price": commissionPrice,
        "date_of_birth":
            "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}",
        "gender": gender,
        "contact_no": contactNo,
        "profile_file": profileFile,
        "provider_full_name": providerFullName,
        "provider_email": providerEmail,
        "provider_profile_file": providerProfile,
        "provider_date_of_birth":
            "${providerDateOfBirth!.year.toString().padLeft(4, '0')}-${providerDateOfBirth!.month.toString().padLeft(2, '0')}-${providerDateOfBirth!.day.toString().padLeft(2, '0')}",
        "provider_id": providerId,
        "is_message": isMsg,
        "service": service?.toJson(),
    //"currency":currency
      };
}

class Service {
  int? id;
  String? title;
  dynamic description;
  String? price;
  String? discountPrice;
  String? additionFee;
  dynamic imageId;
  dynamic currency;
  int? stateId;
  int? typeId;
  dynamic duration;
  DateTime? createdOn;
  int? createdById;

  Service({
    this.id,
    this.title,
    this.description,
    this.price,
    this.discountPrice,
    this.additionFee,
    this.imageId,
    this.stateId,
    this.duration,
    this.typeId,
    this.createdOn,
    this.createdById,this.currency
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        price: json["price"],
        discountPrice: json["discount_price"],
        additionFee: json["addition_fee"],
        imageId: json["image_id"],
        stateId: json["state_id"],
        typeId: json["type_id"],
    currency: json["currency"],
    duration: json["duration"],
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "price": price,
        "discount_price": discountPrice,
        "addition_fee": additionFee,
        "image_id": imageId,
        "state_id": stateId,
        "duration": duration,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "created_by_id": createdById,"currency":currency
      };
}

class Meta {
  int? totalCount;
  int? pageCount;
  int? currentPage;
  int? perPage;

  Meta({
    this.totalCount,
    this.pageCount,
    this.currentPage,
    this.perPage,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        totalCount: json["totalCount"],
        pageCount: json["pageCount"],
        currentPage: json["currentPage"],
        perPage: json["perPage"],
      );

  Map<String, dynamic> toJson() => {
        "totalCount": totalCount,
        "pageCount": pageCount,
        "currentPage": currentPage,
        "perPage": perPage,
      };
}
