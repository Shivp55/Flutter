class ProviderDataModel {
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
  dynamic providerAddress;
  dynamic ratings;
  List<UploadFiles>? uploadFiles;

  ProviderDataModel(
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
      this.createdById,
      this.providerName,
      this.providerAddress,
      this.ratings,
      this.uploadFiles});

  ProviderDataModel.fromJson(Map<String, dynamic> json) {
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
    providerName = json['provider_name'];
    providerAddress = json['provider_address'];
    ratings = json['ratings'];
    if (json['uploadFiles'] != null) {
      uploadFiles = <UploadFiles>[];
      json['uploadFiles'].forEach((v) {
        uploadFiles!.add(new UploadFiles.fromJson(v));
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
    data['discount_price'] = this.discountPrice;
    data['addition_fee'] = this.additionFee;
    data['image_id'] = this.imageId;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    data['provider_name'] = this.providerName;
    data['provider_address'] = this.providerAddress;
    data['ratings'] = this.ratings;
    if (this.uploadFiles != null) {
      data['uploadFiles'] = this.uploadFiles!.map((v) => v.toJson()).toList();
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
