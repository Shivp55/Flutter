class ProviderDetailsResponseModel {
  Detail? detail;
  String? copyrights;

  ProviderDetailsResponseModel({this.detail, this.copyrights});

  ProviderDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    detail =
        json['detail'] != null ? new Detail.fromJson(json['detail']) : null;
    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.detail != null) {
      data['detail'] = this.detail!.toJson();
    }
    data['copyrights'] = this.copyrights;
    return data;
  }
}

class Detail {
  dynamic id;
  dynamic serviceTypeId;
  dynamic title;
  dynamic description;
  dynamic price;
  dynamic discountPrice;
  dynamic additionFee;
  dynamic imageId;
  dynamic stateId;
  dynamic typeId;
  dynamic createdOn;
  dynamic createdById;
  dynamic providerName;
  dynamic providerContactNumber;
  dynamic website;
  dynamic countryCode;
  dynamic providerProfileImage;
  dynamic providerAddress;
  dynamic ratings;
  List<UploadFiles>? uploadFiles;
  List<RemainingServices>? remainingServices;

  Detail(
      {this.id,
      this.serviceTypeId,
      this.title,
      this.description,
      this.providerContactNumber,
      this.providerProfileImage,
      this.website,
      this.price,
      this.countryCode,
      this.discountPrice,
      this.additionFee,
      this.imageId,
      this.stateId,
      this.typeId,
      this.createdOn,
      this.createdById,
      this.providerName,
      this.providerAddress,
      this.ratings,
      this.uploadFiles,
      this.remainingServices});

  Detail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serviceTypeId = json['service_type_id'];
    title = json['title'];
    description = json['description'];
    providerContactNumber = json['contact_no'];
    price = json['price'];
    discountPrice = json['discount_price'];
    providerProfileImage = json['provider_image'];
    website = json['website'];
    additionFee = json['addition_fee'];
    countryCode = json['country_code'];
    imageId = json['image_id'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
    providerName = json['provider_name'];
    providerAddress = json['provider_address'];
    ratings = json['ratings'];
    if (json['uploadFiles'] != null) {
      uploadFiles = <UploadFiles>[];
      json['uploadFiles'].forEach((v) {
        uploadFiles!.add(new UploadFiles.fromJson(v));
      });
    }
    if (json['remainingServices'] != null) {
      remainingServices = <RemainingServices>[];
      json['remainingServices'].forEach((v) {
        remainingServices!.add(new RemainingServices.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['service_type_id'] = this.serviceTypeId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['price'] = this.price;
    data['provider_image'] = this.providerProfileImage;
    data['contact_no'] = this.providerContactNumber;
    data['website'] = this.website;
    data['discount_price'] = this.discountPrice;
    data['addition_fee'] = this.additionFee;
    data['image_id'] = this.imageId;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    data['provider_name'] = this.providerName;
    data['country_code'] = this.countryCode;
    data['provider_address'] = this.providerAddress;
    data['ratings'] = this.ratings;
    if (this.uploadFiles != null) {
      data['uploadFiles'] = this.uploadFiles!.map((v) => v.toJson()).toList();
    }
    if (this.remainingServices != null) {
      data['remainingServices'] =
          this.remainingServices!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UploadFiles {
  dynamic id;
  dynamic name;
  dynamic size;
  dynamic key;
  dynamic url;
  dynamic modelType;
  dynamic modelId;
  dynamic projectId;
  dynamic typeId;
  dynamic createdOn;
  dynamic createdById;

  UploadFiles(
      {this.id,
      this.name,
      this.size,
      this.key,
      this.url,
      this.modelType,
      this.modelId,
      this.projectId,
      this.typeId,
      this.createdOn,
      this.createdById});

  UploadFiles.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    size = json['size'];
    key = json['key'];
    url = json['url'];
    modelType = json['model_type'];
    modelId = json['model_id'];
    projectId = json['project_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['size'] = this.size;
    data['key'] = this.key;
    data['url'] = this.url;
    data['model_type'] = this.modelType;
    data['model_id'] = this.modelId;
    data['project_id'] = this.projectId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    return data;
  }
}

class RemainingServices {
  dynamic id;
  dynamic serviceTypeId;
  dynamic title;
  dynamic description;
  dynamic price;
  dynamic discountPrice;
  dynamic additionFee;
  dynamic imageId;
  dynamic stateId;
  dynamic typeId;
  dynamic createdOn;
  dynamic createdById;

  RemainingServices(
      {this.id,
      this.serviceTypeId,
      this.title,
      this.description,
      this.price,
      this.discountPrice,
      this.additionFee,
      this.imageId,
      this.stateId,
      this.typeId,
      this.createdOn,
      this.createdById});

  RemainingServices.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serviceTypeId = json['service_type_id'];
    title = json['title'];
    description = json['description'];
    price = json['price'];
    discountPrice = json['discount_price'];
    additionFee = json['addition_fee'];
    imageId = json['image_id'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['service_type_id'] = this.serviceTypeId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['price'] = this.price;
    data['discount_price'] = this.discountPrice;
    data['addition_fee'] = this.additionFee;
    data['image_id'] = this.imageId;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    return data;
  }
}
