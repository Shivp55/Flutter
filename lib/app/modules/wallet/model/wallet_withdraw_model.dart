class WalletWithdrawalModelResponse {
  List<WalletWithDrawalModelList>? list;
  Links? lLinks;
  Meta? mMeta;
  dynamic copyrights;

  WalletWithdrawalModelResponse(
      {this.list, this.lLinks, this.mMeta, this.copyrights});

  WalletWithdrawalModelResponse.fromJson(Map<dynamic, dynamic> json) {
    if (json['list'] != null) {
      list = <WalletWithDrawalModelList>[];
      json['list'].forEach((v) {
        list!.add(new WalletWithDrawalModelList.fromJson(v));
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

class WalletWithDrawalModelList {
  dynamic id;
  dynamic userId;
  dynamic amount;
  dynamic stateId;
  dynamic modelId;
  dynamic transactionTypeId;
  dynamic createdOn;


  WalletWithDrawalModelList({this.id, this.userId, this.amount, this.stateId,this.modelId,this.transactionTypeId,this.createdOn});

  WalletWithDrawalModelList.fromJson(Map<dynamic, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    amount = json['amount'];
    stateId = json['state_id'];
    modelId = json['model_id'];
    transactionTypeId = json['transaction_type_id'];
    createdOn = json['created_on'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['amount'] = this.amount;
    data['state_id'] = this.stateId;
    data['model_id'] = this.modelId;
    data['transaction_type_id'] = this.transactionTypeId;
    data['created_on'] = this.createdOn;
    return data;
  }
}

class Links {
  Self? self;
  Self? first;
  Self? last;

  Links({this.self, this.first, this.last});

  Links.fromJson(Map<dynamic, dynamic> json) {
    self = json['self'] != null ? new Self.fromJson(json['self']) : null;
    first = json['first'] != null ? new Self.fromJson(json['first']) : null;
    last = json['last'] != null ? new Self.fromJson(json['last']) : null;
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    if (this.self != null) {
      data['self'] = this.self!.toJson();
    }
    if (this.first != null) {
      data['first'] = this.first!.toJson();
    }
    if (this.last != null) {
      data['last'] = this.last!.toJson();
    }
    return data;
  }
}

class Self {
  dynamic href;

  Self({this.href});

  Self.fromJson(Map<dynamic, dynamic> json) {
    href = json['href'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    data['href'] = this.href;
    return data;
  }
}

class Meta {
  dynamic totalCount;
  dynamic pageCount;
  dynamic currentPage;
  dynamic perPage;

  Meta({this.totalCount, this.pageCount, this.currentPage, this.perPage});

  Meta.fromJson(Map<dynamic, dynamic> json) {
    totalCount = json['totalCount'];
    pageCount = json['pageCount'];
    currentPage = json['currentPage'];
    perPage = json['perPage'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<dynamic, dynamic>();
    data['totalCount'] = this.totalCount;
    data['pageCount'] = this.pageCount;
    data['currentPage'] = this.currentPage;
    data['perPage'] = this.perPage;
    return data;
  }
}