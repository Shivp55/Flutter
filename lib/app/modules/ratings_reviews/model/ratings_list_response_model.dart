import '../../../core/model/meta.dart';

class RatingsListResponseModel {
  List<RatingDataModel>? list;
  Links? lLinks;
  Meta? mMeta;
  String? copyrights;

  RatingsListResponseModel(
      {this.list, this.lLinks, this.mMeta, this.copyrights});

  RatingsListResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <RatingDataModel>[];
      json['list'].forEach((v) {
        list!.add(new RatingDataModel.fromJson(v));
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

class RatingDataModel {
  dynamic id;
  dynamic modelId;
  dynamic modelType;
  dynamic rating;
  dynamic title;
  dynamic serviceTitle;
  dynamic fullName;
  dynamic profileFile;
  dynamic comment;
  dynamic stateId;
  dynamic typeId;
  dynamic createdOn;
  dynamic createdById;

  RatingDataModel(
      {this.id,
      this.modelId,
      this.modelType,
      this.rating,
      this.title,
      this.profileFile,
      this.fullName,
      this.comment,
      this.stateId,
      this.typeId,
      this.serviceTitle,
      this.createdOn,
      this.createdById});

  RatingDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    modelId = json['model_id'];
    modelType = json['model_type'];
    rating = json['rating'];
    title = json['title'];
    comment = json['comment'];
    fullName = json['created_by_name'];
    profileFile = json['created_by_image'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    serviceTitle = json['service_title'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['model_id'] = this.modelId;
    data['model_type'] = this.modelType;
    data['rating'] = this.rating;
    data['title'] = this.title;
    data['comment'] = this.comment;
    data['service_title'] = this.serviceTitle;
    data['created_by_image'] = this.profileFile;
    data['created_by_name'] = this.fullName;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    return data;
  }
}
