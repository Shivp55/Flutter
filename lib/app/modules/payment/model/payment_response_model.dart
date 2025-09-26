class PaymentResponseModel {
  PaymentDataModel? detail;
  dynamic copyrights;

  PaymentResponseModel({this.detail, this.copyrights});

  PaymentResponseModel.fromJson(Map<String, dynamic> json) {
    detail = json['detail'] != null
        ? new PaymentDataModel.fromJson(json['detail'])
        : null;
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

class PaymentDataModel {
  dynamic id;
  dynamic name;
  dynamic email;
  dynamic description;
  dynamic modelId;
  dynamic amount;
  dynamic currency;
  dynamic response;
  dynamic stateId;
  dynamic typeId;
  dynamic createdOn;

  PaymentDataModel(
      {this.id,
      this.name,
      this.email,
      this.description,
      this.modelId,
      this.amount,
      this.currency,
      this.response,
      this.stateId,
      this.typeId,
      this.createdOn});

  PaymentDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    description = json['description'];
    modelId = json['model_id'];
    amount = json['amount'];
    currency = json['currency'];
    response = json['response'];
    stateId = json['state_id'];
    typeId = json['type_id'];
    createdOn = json['created_on'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['description'] = this.description;
    data['model_id'] = this.modelId;
    data['amount'] = this.amount;
    data['currency'] = this.currency;
    data['response'] = this.response;
    data['state_id'] = this.stateId;
    data['type_id'] = this.typeId;
    data['created_on'] = this.createdOn;
    return data;
  }
}
