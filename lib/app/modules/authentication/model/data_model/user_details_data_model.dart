import '../../../services/models/data_model/service_provider_response_model.dart';
import '../response_model/provider_service_res_model.dart';

class UserDetailDataModel {
  dynamic id;
  dynamic firstName;
  dynamic lastName;
  dynamic fullName;
  dynamic email;
  dynamic aboutMe;
  dynamic isSocial;
  dynamic unreadNotificationCount;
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
  dynamic activePlan;
  dynamic typeId;
  dynamic otp;
  dynamic otpVerified;
  dynamic isProfileSetup;
  dynamic isApproved;
  dynamic country;
  dynamic avgRating;
  dynamic isNotify;
  dynamic timezone;
  dynamic createdOn;
  dynamic providerDetail;
  dynamic currency;
  List<FileDetails>? fileDetails;

  UserDetailDataModel(
      {this.id,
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
      this.unreadNotificationCount,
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
      this.bloodGroup,
      this.countryCode,
      this.language,
      this.profileFile,
      this.tos,
      this.roleId,
      this.stateId,
      this.activePlan,
      this.typeId,
      this.otp,
      this.otpVerified,
      this.isProfileSetup,
      this.isApproved,
      this.country,
      this.avgRating,
      this.isNotify,
      this.timezone,
      this.createdOn,
      this.providerDetail,this.currency,
      this.fileDetails});

  UserDetailDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    fullName = json['full_name'];
    email = json['email'];
    aboutMe = json['about_me'];
    isSocial = json['is_social'];
    unreadNotificationCount = json['unread_notification_count'];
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
    location = json['location'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    weight = json['weight'];
    bloodGroup = json['blood_group'];
    countryCode = json['country_code'];
    language = json['language'];
    profileFile = json['profile_file'];
    tos = json['tos'];
    roleId = json['role_id'];
    stateId = json['state_id'];
    activePlan = json['active_plan'];
    typeId = json['type_id'];
    otp = json['otp'];
    otpVerified = json['otp_verified'];
    isProfileSetup = json['is_profile_setup'];
    isApproved = json['is_approved'];
    country = json['country'];
    avgRating = json['avg_rating'];
    isNotify = json['is_notify'];
    timezone = json['timezone'];
    createdOn = json['created_on'];
    providerDetail = json['providerDetail'];
    currency = json['currency'];
    if (json['file_details'] != null) {
      fileDetails = <FileDetails>[];
      json['file_details'].forEach((v) {
        fileDetails!.add(new FileDetails.fromJson(v));
      });
    }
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
    data['unread_notification_count'] = this.unreadNotificationCount;
    data['bio'] = this.bio;
    data['website_link'] = this.websiteLink;
    data['fresha_link'] = this.freshaLink;
    data['google_link'] = this.googleLink;
    data['instagram_link'] = this.instagramLink;
    data['facebook_link'] = this.facebookLink;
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
    data['active_plan'] = this.activePlan;
    data['type_id'] = this.typeId;
    data['otp'] = this.otp;
    data['otp_verified'] = this.otpVerified;
    data['is_profile_setup'] = this.isProfileSetup;
    data['is_approved'] = this.isApproved;
    data['country'] = this.country;
    data['avg_rating'] = this.avgRating;
    data['is_notify'] = this.isNotify;
    data['timezone'] = this.timezone;
    data['created_on'] = this.createdOn;
    data['providerDetail'] = this.providerDetail;
    data['currency'] = this.currency;
    if (this.fileDetails != null) {
      data['file_details'] = this.fileDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FileDetails {
  dynamic id;
  dynamic stateId;
  dynamic typeId;
  dynamic imageId;
  dynamic imageUrl;

  FileDetails({
    this.id,
    this.stateId,
    this.typeId,
    this.imageId,
    this.imageUrl,
  });

  FileDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    imageId = json['image_id'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['image_url'] = this.imageUrl;
    data['image_id'] = this.imageId;

    return data;
  }
}
