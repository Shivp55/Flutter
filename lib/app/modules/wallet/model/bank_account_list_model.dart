



import '../../../modules/bookings/model/booking_list_model.dart';

class BankAccountModel {
  List<BankAccountList>? list;
  Links? lLinks;
  Meta? mMeta;
  dynamic copyrights;

  BankAccountModel(
      {this.list, this.lLinks, this.mMeta, this.copyrights});

  BankAccountModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <BankAccountList>[];
      json['list'].forEach((v) {
        list!.add(new BankAccountList.fromJson(v));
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

class BankAccountList {
  dynamic id;
  dynamic accHolderName;
  dynamic accountNo;
  dynamic ibanNo;
  dynamic stateId;
  dynamic typeId;
  dynamic createdOn;
  dynamic createdById;

  BankAccountList(
      {this.id,
        this.accHolderName,
        this.accountNo,
        this.ibanNo,
        this.stateId,
        this.typeId,
        this.createdOn,
        this.createdById});

  BankAccountList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    accHolderName = json['acc_holder_name'];
    accountNo = json['account_no'];
    ibanNo = json['iban_no'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
    createdById = json['created_by_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['acc_holder_name'] = this.accHolderName;
    data['account_no'] = this.accountNo;
    data['iban_no'] = this.ibanNo;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    data['created_by_id'] = this.createdById;
    return data;
  }
}


