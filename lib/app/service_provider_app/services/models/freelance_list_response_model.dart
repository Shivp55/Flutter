import '../../../modules/bookings/model/booking_list_model.dart';

class FreelanceListResponseModel {
  List<FreelanceListDataModel>? list;
  Links? lLinks;
  Meta? mMeta;
  dynamic copyrights;

  FreelanceListResponseModel(
      {this.list, this.lLinks, this.mMeta, this.copyrights});

  FreelanceListResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <FreelanceListDataModel>[];
      json['list'].forEach((v) {
        list!.add(new FreelanceListDataModel.fromJson(v));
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

class FreelanceListDataModel {
  dynamic id;
  dynamic firstName;
  dynamic lastName;
  dynamic fullName;
  dynamic email;
  dynamic aboutMe;
  dynamic isSocial;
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
  dynamic address;
  dynamic location;
  dynamic latitude;
  dynamic longitude;
  dynamic weight;
  dynamic bloodGroup;
  dynamic countryCode;
  dynamic language;
  dynamic profileFile;
  dynamic tos;
  dynamic roleId;
  dynamic stateId;
  dynamic typeId;
  dynamic otp;
  dynamic otpVerified;
  dynamic isProfileSetup;
  dynamic isApproved;
  dynamic servicesCount;
  dynamic country;
  dynamic avgRating;
  dynamic averageTime;
  dynamic isNotify;
  dynamic unreadNotificationCount;
  dynamic timezone;
  dynamic createdOn;
  dynamic providerDetail;

  FreelanceListDataModel({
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
    this.address,
    this.location,
    this.latitude,
    this.longitude,
    this.weight,
    this.servicesCount,
    this.bloodGroup,
    this.countryCode,
    this.language,
    this.averageTime,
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
    this.isNotify,
    this.unreadNotificationCount,
    this.timezone,
    this.createdOn,
    this.providerDetail,
  });

  FreelanceListDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    fullName = json['full_name'];
    email = json['email'];
    aboutMe = json['about_me'];
    isSocial = json['is_social'];
    dateOfBirth = json['date_of_birth'];
    gender = json['gender'];
    contactNo = json['contact_no'];
    bio = json['bio'];
    websiteLink = json['website_link'];
    freshaLink = json['fresha_link'];
    googleLink = json['google_link'];
    instagramLink = json['instagram_link'];
    facebookLink = json['facebook_link'];
    linkedinLink = json['linkedin_link'];
    skills = json['skills'];
    address = json['address'];
    servicesCount = json['services_count'];
    location = json['location'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    averageTime = json['average_time'];
    weight = json['weight'];
    bloodGroup = json['blood_group'];
    countryCode = json['country_code'];
    language = json['language'];
    profileFile = json['profile_file'];
    tos = json['tos'];
    roleId = json['role_id'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    otp = json['otp'];
    otpVerified = json['otp_verified'];
    isProfileSetup = json['is_profile_setup'];
    isApproved = json['is_approved'];
    country = json['country'];
    avgRating = json['avg_rating'];
    isNotify = json['is_notify'];
    unreadNotificationCount = json['unread_notification_count'];
    timezone = json['timezone'];
    createdOn = json['created_on'];
    providerDetail = json['providerDetail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['about_me'] = this.aboutMe;
    data['is_social'] = this.isSocial;
    data['date_of_birth'] = this.dateOfBirth;
    data['gender'] = this.gender;
    data['contact_no'] = this.contactNo;
    data['bio'] = this.bio;
    data['website_link'] = this.websiteLink;
    data['fresha_link'] = this.freshaLink;
    data['google_link'] = this.googleLink;
    data['services_count'] = this.servicesCount;
    data['instagram_link'] = this.instagramLink;
    data['facebook_link'] = this.facebookLink;
    data['average_time'] = this.averageTime;
    data['linkedin_link'] = this.linkedinLink;
    data['skills'] = this.skills;
    data['address'] = this.address;
    data['location'] = this.location;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['weight'] = this.weight;
    data['blood_group'] = this.bloodGroup;
    data['country_code'] = this.countryCode;
    data['language'] = this.language;
    data['profile_file'] = this.profileFile;
    data['tos'] = this.tos;
    data['role_id'] = this.roleId;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['otp'] = this.otp;
    data['otp_verified'] = this.otpVerified;
    data['is_profile_setup'] = this.isProfileSetup;
    data['is_approved'] = this.isApproved;
    data['country'] = this.country;
    data['avg_rating'] = this.avgRating;
    data['is_notify'] = this.isNotify;
    data['unread_notification_count'] = this.unreadNotificationCount;
    data['timezone'] = this.timezone;
    data['created_on'] = this.createdOn;
    data['providerDetail'] = this.providerDetail;
    return data;
  }
}
