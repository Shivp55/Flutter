// To parse this JSON data, do
//
//     final userCheckResponseModel = userCheckResponseModelFromJson(jsonString);

import 'dart:convert';

UserCheckResponseModel userCheckResponseModelFromJson(String str) => UserCheckResponseModel.fromJson(json.decode(str));

String userCheckResponseModelToJson(UserCheckResponseModel data) => json.encode(data.toJson());

class UserCheckResponseModel {
  Detail? detail;
  dynamic copyrights;

  UserCheckResponseModel({
    this.detail,
    this.copyrights,
  });

  factory UserCheckResponseModel.fromJson(Map<String, dynamic> json) => UserCheckResponseModel(
    detail: json["detail"] == null ? null : Detail.fromJson(json["detail"]),
    copyrights: json["copyrights"],
  );

  Map<String, dynamic> toJson() => {
    "detail": detail?.toJson(),
    "copyrights": copyrights,
  };
}

class Detail {
  dynamic id;
  dynamic firstName;
  dynamic lastName;
  dynamic fullName;
  dynamic email;
  dynamic aboutMe;
  bool? isSocial;
  dynamic dateOfBirth;
  dynamic gender;
  dynamic contactNo;
  dynamic bio;
  dynamic websiteLink;
  dynamic freshaLink;
  dynamic googleLink;
  dynamic instagramLink;
  dynamic facebookLink;
  dynamic linkedinLink;
  dynamic skills;
  dynamic latitude;
  dynamic longitude;
  dynamic address;
  dynamic location;
  dynamic weight;
  dynamic bloodGroup;
  dynamic countryCode;
  dynamic language;
  dynamic profileFile;
  dynamic tos;
  dynamic roleId;
  dynamic stateId;
  dynamic otp;
  dynamic otpVerified;
  dynamic isProfileSetup;
  dynamic isApproved;
  dynamic country;
  dynamic avgRating;
  dynamic isNotify;
  dynamic unreadNotificationCount;
  dynamic averageTime;
  dynamic servicesCount;
  bool? activePlan;
  dynamic currency;
  dynamic timezone;
  DateTime? createdOn;
  dynamic providerDetail;
  List<FileDetail>? fileDetails;

  Detail({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.aboutMe,
    this.isSocial,
    this.dateOfBirth,
    this.gender,
    this.contactNo,
    this.bio,
    this.websiteLink,
    this.freshaLink,
    this.googleLink,
    this.instagramLink,
    this.facebookLink,
    this.linkedinLink,
    this.skills,
    this.latitude,
    this.longitude,
    this.address,
    this.location,
    this.weight,
    this.bloodGroup,
    this.countryCode,
    this.language,
    this.profileFile,
    this.tos,
    this.roleId,
    this.stateId,
    this.otp,
    this.otpVerified,
    this.isProfileSetup,
    this.isApproved,
    this.country,
    this.avgRating,
    this.isNotify,
    this.unreadNotificationCount,
    this.averageTime,
    this.servicesCount,
    this.activePlan,
    this.currency,
    this.timezone,
    this.createdOn,
    this.providerDetail,
    this.fileDetails,
  });

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    fullName: json["full_name"],
    email: json["email"],
    aboutMe: json["about_me"],
    isSocial: json["is_social"],
    dateOfBirth: json["date_of_birth"],
    gender: json["gender"],
    contactNo: json["contact_no"],
    bio: json["bio"],
    websiteLink: json["website_link"],
    freshaLink: json["fresha_link"],
    googleLink: json["google_link"],
    instagramLink: json["instagram_link"],
    facebookLink: json["facebook_link"],
    linkedinLink: json["linkedin_link"],
    skills: json["skills"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    address: json["address"],
    location: json["location"],
    weight: json["weight"],
    bloodGroup: json["blood_group"],
    countryCode: json["country_code"],
    language: json["language"],
    profileFile: json["profile_file"],
    tos: json["tos"],
    roleId: json["role_id"],
    stateId: json["state_id"],
    otp: json["otp"],
    otpVerified: json["otp_verified"],
    isProfileSetup: json["is_profile_setup"],
    isApproved: json["is_approved"],
    country: json["country"],
    avgRating: json["avg_rating"],
    isNotify: json["is_notify"],
    unreadNotificationCount: json["unread_notification_count"],
    averageTime: json["average_time"],
    servicesCount: json["services_count"],
    activePlan: json["active_plan"],
    currency: json["currency"],
    timezone: json["timezone"],
    createdOn: json["created_on"] == null ? null : DateTime.parse(json["created_on"]),
    providerDetail: json["providerDetail"],
    fileDetails: json["file_details"] == null ? [] : List<FileDetail>.from(json["file_details"]!.map((x) => FileDetail.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
    "full_name": fullName,
    "email": email,
    "about_me": aboutMe,
    "is_social": isSocial,
    "date_of_birth": dateOfBirth,
    "gender": gender,
    "contact_no": contactNo,
    "bio": bio,
    "website_link": websiteLink,
    "fresha_link": freshaLink,
    "google_link": googleLink,
    "instagram_link": instagramLink,
    "facebook_link": facebookLink,
    "linkedin_link": linkedinLink,
    "skills": skills,
    "latitude": latitude,
    "longitude": longitude,
    "address": address,
    "location": location,
    "weight": weight,
    "blood_group": bloodGroup,
    "country_code": countryCode,
    "language": language,
    "profile_file": profileFile,
    "tos": tos,
    "role_id": roleId,
    "state_id": stateId,
    "otp": otp,
    "otp_verified": otpVerified,
    "is_profile_setup": isProfileSetup,
    "is_approved": isApproved,
    "country": country,
    "avg_rating": avgRating,
    "is_notify": isNotify,
    "unread_notification_count": unreadNotificationCount,
    "average_time": averageTime,
    "services_count": servicesCount,
    "active_plan": activePlan,
    "currency": currency,
    "timezone": timezone,
    "created_on": createdOn?.toIso8601String(),
    "providerDetail": providerDetail,
    "file_details": fileDetails == null ? [] : List<dynamic>.from(fileDetails!.map((x) => x.toJson())),
  };
}

class FileDetail {
  dynamic id;
  dynamic stateId;
  dynamic typeId;
  dynamic imageId;
  dynamic imageUrl;

  FileDetail({
    this.id,
    this.stateId,
    this.typeId,
    this.imageId,
    this.imageUrl,
  });

  factory FileDetail.fromJson(Map<String, dynamic> json) => FileDetail(
    id: json["id"],
    stateId: json["state_id"],
    typeId: json["type_id"],
    imageId: json["image_id"],
    imageUrl: json["image_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "state_id": stateId,
    "type_id": typeId,
    "image_id": imageId,
    "image_url": imageUrl,
  };
}
