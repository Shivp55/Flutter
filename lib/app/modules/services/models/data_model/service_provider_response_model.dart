// To parse this JSON data, do
//
//     final servicesProviderResponseModel = servicesProviderResponseModelFromJson(jsonString);

import 'dart:convert';

import '../../../authentication/model/response_model/provider_service_res_model.dart';

ServicesProviderResponseModel servicesProviderResponseModelFromJson(String str) => ServicesProviderResponseModel.fromJson(json.decode(str));

String servicesProviderResponseModelToJson(ServicesProviderResponseModel data) => json.encode(data.toJson());

class ServicesProviderResponseModel {
  List<ServicesProviderList>? list;
  Links? links;
  Meta? meta;

  ServicesProviderResponseModel({
    this.list,
    this.links,
    this.meta,
  });

  factory ServicesProviderResponseModel.fromJson(Map<String, dynamic> json) => ServicesProviderResponseModel(
        list: json["list"] == null ? [] : List<ServicesProviderList>.from(json["list"]!.map((x) => ServicesProviderList.fromJson(x))),
        links: json["_links"] == null ? null : Links.fromJson(json["_links"]),
        meta: json["_meta"] == null ? null : Meta.fromJson(json["_meta"]),
      );

  Map<String, dynamic> toJson() => {
        "list": list == null ? [] : List<dynamic>.from(list!.map((x) => x.toJson())),
        "_links": links?.toJson(),
        "_meta": meta?.toJson(),
      };
}

class Links {
  First? self;
  First? first;
  First? last;
  First? next;

  Links({
    this.self,
    this.first,
    this.last,
    this.next,
  });

  factory Links.fromJson(Map<String, dynamic> json) => Links(
        self: json["self"] == null ? null : First.fromJson(json["self"]),
        first: json["first"] == null ? null : First.fromJson(json["first"]),
        last: json["last"] == null ? null : First.fromJson(json["last"]),
        next: json["next"] == null ? null : First.fromJson(json["next"]),
      );

  Map<String, dynamic> toJson() => {
        "self": self?.toJson(),
        "first": first?.toJson(),
        "last": last?.toJson(),
        "next": next?.toJson(),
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

class ServicesProviderList {
  int? id;
  String? firstName;
  String? lastName;
  String? fullName;
  String? email;
  dynamic dateOfBirth;
  int? gender;
  String? contactNo;
  String? address;
  String? location;
  String? latitude;
  String? longitude;
  dynamic weight;
  dynamic bloodGroup;
  String? countryCode;
  String? language;
  String? profileFile;
  dynamic tos;
  int? roleId;
  int? stateId;
  int? typeId;
  int? otp;
  int? otpVerified;
  int? isProfileSetup;
  int? isApproved;
  String? country;
  String? avgRating;
  String? timezone;
  DateTime? createdOn;
  ProviderDetail? providerDetail;

  ServicesProviderList({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.dateOfBirth,
    this.gender,
    this.contactNo,
    this.address,
    this.location,
    this.latitude,
    this.longitude,
    this.weight,
    this.bloodGroup,
    this.countryCode,
    this.language,
    this.profileFile,
    this.tos,
    this.roleId,
    this.stateId,
    this.typeId,
    this.otp,
    this.otpVerified,
    this.isProfileSetup,
    this.isApproved,
    this.country,
    this.avgRating,
    this.timezone,
    this.createdOn,
    this.providerDetail,
  });

  factory ServicesProviderList.fromJson(Map<String, dynamic> json) => ServicesProviderList(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        fullName: json["full_name"],
        email: json["email"],
        dateOfBirth: json["date_of_birth"],
        gender: json["gender"],
        contactNo: json["contact_no"],
        address: json["address"],
        location: json["location"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        weight: json["weight"],
        bloodGroup: json["blood_group"],
        countryCode: json["country_code"],
        language: json["language"],
        profileFile: json["profile_file"],
        tos: json["tos"],
        roleId: json["role_id"],
        stateId: json["state_id"],
        typeId: json["type_id"],
        otp: json["otp"],
        otpVerified: json["otp_verified"],
        isProfileSetup: json["is_profile_setup"],
        isApproved: json["is_approved"],
        country: json["country"],
        avgRating: double.parse("${json["avg_rating"] ?? "0"}").toStringAsFixed(1),
        timezone: json["timezone"],
        createdOn: json["created_on"] == null ? null : DateTime.parse(json["created_on"]),
        providerDetail: json["providerDetail"] == null ? null : ProviderDetail.fromJson(json["providerDetail"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "full_name": fullName,
        "email": email,
        "date_of_birth": dateOfBirth,
        "gender": gender,
        "contact_no": contactNo,
        "address": address,
        "location": location,
        "latitude": latitude,
        "longitude": longitude,
        "weight": weight,
        "blood_group": bloodGroup,
        "country_code": countryCode,
        "language": language,
        "profile_file": profileFile,
        "tos": tos,
        "role_id": roleId,
        "state_id": stateId,
        "type_id": typeId,
        "otp": otp,
        "otp_verified": otpVerified,
        "is_profile_setup": isProfileSetup,
        "is_approved": isApproved,
        "country": country,
        "avg_rating": avgRating,
        "timezone": timezone,
        "created_on": createdOn?.toIso8601String(),
        "providerDetail": providerDetail?.toJson(),
      };
}

class ProviderDetail {
  int? id;
  String? profession;
  String? imageFile;
  String? degree;
  String? degreeName;
  String? ratings;
  String? identityId;
  String? professionalClassificationNo;
  int? stateId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;
  List<ProviderServiceList>? providerServices;
  List<BlsLicense>? iqamaImage;
  List<BlsLicense>? blsLicense;
  List<BlsLicense>? medicalInsuranceImage;
  List<BlsLicense>? professionalQualificationImage;

  ProviderDetail({
    this.id,
    this.profession,
    this.imageFile,
    this.degree,
    this.degreeName,
    this.ratings,
    this.identityId,
    this.professionalClassificationNo,
    this.stateId,
    this.typeId,
    this.createdOn,
    this.createdById,
    this.providerServices,
    this.iqamaImage,
    this.blsLicense,
    this.medicalInsuranceImage,
    this.professionalQualificationImage,
  });

  factory ProviderDetail.fromJson(Map<String, dynamic> json) => ProviderDetail(
        id: json["id"],
        profession: json["profession"],
        imageFile: json["image_file"],
        degree: json["degree"],
        degreeName: json["degree_name"],
        ratings: double.parse("${json["ratings"] ?? "0"}").toStringAsFixed(1).toString(),
        identityId: json["identity_id"],
        professionalClassificationNo: json["professional_classification_no"],
        stateId: json["state_id"],
        typeId: json["type_id"],
        createdOn: json["created_on"] == null ? null : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
        providerServices: json["providerServices"] == null
            ? []
            : List<ProviderServiceList>.from(json["providerServices"]!.map((x) => ProviderServiceList.fromJson(x))),
        iqamaImage: json["iqamaImage"] == null ? [] : List<BlsLicense>.from(json["iqamaImage"]!.map((x) => BlsLicense.fromJson(x))),
        blsLicense: json["blsLicense"] == null ? [] : List<BlsLicense>.from(json["blsLicense"]!.map((x) => BlsLicense.fromJson(x))),
        medicalInsuranceImage:
            json["medicalInsuranceImage"] == null ? [] : List<BlsLicense>.from(json["medicalInsuranceImage"]!.map((x) => BlsLicense.fromJson(x))),
        professionalQualificationImage: json["professionalQualificationImage"] == null
            ? []
            : List<BlsLicense>.from(json["professionalQualificationImage"]!.map((x) => BlsLicense.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "profession": profession,
        "image_file": imageFile,
        "degree": degree,
        "degree_name": degreeName,
        "ratings": ratings,
        "identity_id": identityId,
        "professional_classification_no": professionalClassificationNo,
        "state_id": stateId,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "created_by_id": createdById,
        "providerServices": providerServices == null ? [] : List<dynamic>.from(providerServices!.map((x) => x.toJson())),
        "iqamaImage": iqamaImage == null ? [] : List<dynamic>.from(iqamaImage!.map((x) => x.toJson())),
        "blsLicense": blsLicense == null ? [] : List<dynamic>.from(blsLicense!.map((x) => x.toJson())),
        "medicalInsuranceImage": medicalInsuranceImage == null ? [] : List<dynamic>.from(medicalInsuranceImage!.map((x) => x.toJson())),
        "professionalQualificationImage":
            professionalQualificationImage == null ? [] : List<dynamic>.from(professionalQualificationImage!.map((x) => x.toJson())),
      };
}

class BlsLicense {
  int? id;
  String? name;
  int? size;
  String? key;
  String? url;
  ModelType? modelType;
  int? modelId;
  int? projectId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;

  BlsLicense({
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

  factory BlsLicense.fromJson(Map<String, dynamic> json) => BlsLicense(
        id: json["id"],
        name: json["name"],
        size: json["size"],
        key: json["key"],
        url: json["url"],
        modelType: modelTypeValues.map[json["model_type"]]!,
        modelId: json["model_id"],
        projectId: json["project_id"],
        typeId: json["type_id"],
        createdOn: json["created_on"] == null ? null : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "size": size,
        "key": key,
        "url": url,
        "model_type": modelTypeValues.reverse[modelType],
        "model_id": modelId,
        "project_id": projectId,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "created_by_id": createdById,
      };
}

enum ModelType { APP_MODULES_PROVIDER_MODELS_PROVIDER }

final modelTypeValues = EnumValues({"app\\modules\\provider\\models\\Provider": ModelType.APP_MODULES_PROVIDER_MODELS_PROVIDER});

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

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
