/*
 * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

class SubscriptionPlansResponseModel {
  List<SubscriptionData>? list;
  // List<String>? images;

  SubscriptionPlansResponseModel({
    this.list,
  });

  SubscriptionPlansResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <SubscriptionData>[];
      // images = <String>[];
      json['list'].forEach((v) {
        list!.add(new SubscriptionData.fromJson(v));
      });
      // json['images'].forEach((v) {
      //   images!.add(v);
      // });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    // if (this.images != null) {
    //   data['images'] = this.images!.map((v) => v).toList();
    // }

    return data;
  }
}

class SubscriptionData {
  var id;
  var title;
  var description;
  var androidKey;
  var iosKey;
  int? duration;
  var price;
  var stateId;
  var typeId;
  var createdOn;
  var createdById;

  SubscriptionData(
      {this.id,
        this.title,
        this.description,
        this.androidKey,
        this.iosKey,
        this.duration,
        this.price,
        this.stateId,
        this.typeId,
        this.createdOn,
        this.createdById});

  SubscriptionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    duration = int.parse(json['duration']);
    price = json['price'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    androidKey = json['android_in_app_key'];
    iosKey = json['ios_in_app_key'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['duration'] = this.duration;
    data['price'] = this.price;
    data['android_in_app_key'] = this.androidKey;
    data['ios_in_app_key'] = this.iosKey;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    return data;
  }
}
