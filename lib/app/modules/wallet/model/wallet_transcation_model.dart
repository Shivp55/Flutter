import '../../bookings/model/booking_list_model.dart';

class WalletModelTransactionResponseModel {
  List<WalletModelTransactionDataModel>? list;
  Links? lLinks;
  Meta? mMeta;
  dynamic copyrights;

  WalletModelTransactionResponseModel({this.list, this.lLinks, this.mMeta, this.copyrights});

  WalletModelTransactionResponseModel.fromJson(Map<dynamic, dynamic> json) {
    if (json['list'] != null) {
      list = <WalletModelTransactionDataModel>[];
      json['list'].forEach((v) {
        list!.add(new WalletModelTransactionDataModel.fromJson(v));
      });
    }
    lLinks = json['_links'] != null ? new Links.fromJson(json['_links']) : null;
    mMeta = json['_meta'] != null ? new Meta.fromJson(json['_meta']) : null;
    copyrights = json['copyrights'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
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

class WalletModelTransactionDataModel {
  dynamic id;
  dynamic userId;
  dynamic amount;
  dynamic transactionTypeId;
  dynamic stateId;
  dynamic modelId;
  dynamic modelType;
  dynamic createdOn;

  WalletModelTransactionDataModel(
      {this.id,
        this.userId,
        this.amount,
        this.transactionTypeId,
        this.stateId,this.modelId,this.modelType,this.createdOn});

  WalletModelTransactionDataModel.fromJson(Map<dynamic, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    amount = json['amount'];
    transactionTypeId = json['transaction_type_id'];
    stateId = json['state_id'];
    modelId = json['model_id'];
    modelType = json['model_type'];
    createdOn = json['created_on'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['amount'] = this.amount;
    data['transaction_type_id'] = this.transactionTypeId;
    data['state_id'] = this.stateId;
    data['model_id'] = this.modelId;
    data['model_type'] = this.modelType;
    data['created_on'] = this.createdOn;
    return data;
  }
}
