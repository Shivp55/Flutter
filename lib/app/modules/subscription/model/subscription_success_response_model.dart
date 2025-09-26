/*
 * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

class SubscriptionSuccessResponseModel {
  String? message;
  Detail? detail;
  String? datecheck;
  String? copyrighths;

  SubscriptionSuccessResponseModel(
      {this.message, this.detail, this.datecheck, this.copyrighths});

  SubscriptionSuccessResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    detail =
    json['detail'] != null ? new Detail.fromJson(json['detail']) : null;
    datecheck = json['datecheck'];
    copyrighths = json['copyrighths'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.detail != null) {
      data['detail'] = this.detail!.toJson();
    }
    data['datecheck'] = this.datecheck;
    data['copyrighths'] = this.copyrighths;
    return data;
  }
}

class Detail {
  int? id;
  String? planId;
  String? transactionId;
  String? startDate;
  String? endDate;
  int? stateId;
  int? typeId;
  String? createdOn;
  int? createdById;
  SubscriptionPlan? subscriptionPlan;

  Detail(
      {this.id,
        this.planId,
        this.transactionId,
        this.startDate,
        this.endDate,
        this.stateId,
        this.typeId,
        this.createdOn,
        this.createdById,
        this.subscriptionPlan});

  Detail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    planId = json['plan_id'];
    transactionId = json['transaction_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
    subscriptionPlan = json['subscription_plan'] != null
        ? new SubscriptionPlan.fromJson(json['subscription_plan'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['plan_id'] = this.planId;
    data['transaction_id'] = this.transactionId;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    if (this.subscriptionPlan != null) {
      data['subscription_plan'] = this.subscriptionPlan!.toJson();
    }
    return data;
  }
}

class SubscriptionPlan {
  int? id;
  int? planId;
  String? startDate;
  String? endDate;
  int? stateId;
  int? typeId;
  String? createdOn;
  Plan? plan;

  SubscriptionPlan(
      {this.id,
        this.planId,
        this.startDate,
        this.endDate,
        this.stateId,
        this.typeId,
        this.createdOn,
        this.plan});

  SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    planId = json['plan_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
    plan = json['plan'] != null ? new Plan.fromJson(json['plan']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['plan_id'] = this.planId;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    if (this.plan != null) {
      data['plan'] = this.plan!.toJson();
    }
    return data;
  }
}

class Plan {
  int? id;
  String? title;
  String? description;
  String? duration;
  String? price;
  int? stateId;
  int? typeId;
  String? createdOn;
  int? createdById;
  String? iosInAppKey;
  String? androidInAppKey;

  Plan(
      {this.id,
        this.title,
        this.description,
        this.duration,
        this.price,
        this.stateId,
        this.typeId,
        this.createdOn,
        this.createdById,
        this.iosInAppKey,
        this.androidInAppKey});

  Plan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    duration = json['duration'];
    price = json['price'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
    iosInAppKey = json['ios_in_app_key'];
    androidInAppKey = json['android_in_app_key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['duration'] = this.duration;
    data['price'] = this.price;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    data['ios_in_app_key'] = this.iosInAppKey;
    data['android_in_app_key'] = this.androidInAppKey;
    return data;
  }
}
