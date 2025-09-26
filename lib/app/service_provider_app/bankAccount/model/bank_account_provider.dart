class BankAccountDetailsProvider {
  Detail? _detail;
  dynamic? _message;
  dynamic? _copyrights;

  BankAccountDetailsProvider({
    Detail? detail,
    dynamic? message,
    dynamic? copyrights,
  })  : _detail = detail,
        _message = message,
        _copyrights = copyrights;

  Detail? get detail => _detail;
  set detail(Detail? detail) => _detail = detail;
  dynamic? get message => _message;
  set message(dynamic? message) => _message = message;
  dynamic? get copyrights => _copyrights;
  set copyrights(dynamic? copyrights) => _copyrights = copyrights;

  BankAccountDetailsProvider.fromJson(Map<dynamic, dynamic> json) {
    _detail = json['detail'] != null ? Detail.fromJson(json['detail']) : null;
    _message = json['message'];
    _copyrights = json['copyrights'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = {};
    if (_detail != null) {
      data['detail'] = _detail!.toJson();
    }
    data['message'] = _message;
    data['copyrights'] = _copyrights;
    return data;
  }
}

class Detail {
  dynamic? _id;
  dynamic? _accHolderName;
  dynamic? _accountNo;
  dynamic? _ibanNo; // Changed to dynamic
  dynamic? _stateId;
  dynamic? _typeId;
  dynamic? _createdOn; // Changed to dynamic
  dynamic? _createdById;

  Detail({
    dynamic? id,
    dynamic? accHolderName,
    dynamic? accountNo,
    dynamic? ibanNo,
    dynamic? stateId,
    dynamic? typeId,
    dynamic? createdOn,
    dynamic? createdById,
  })  : _id = id,
        _accHolderName = accHolderName,
        _accountNo = accountNo,
        _ibanNo = ibanNo,
        _stateId = stateId,
        _typeId = typeId,
        _createdOn = createdOn,
        _createdById = createdById;

  dynamic? get id => _id;
  set id(dynamic? id) => _id = id;
  dynamic? get accHolderName => _accHolderName;
  set accHolderName(dynamic? accHolderName) => _accHolderName = accHolderName;
  dynamic? get accountNo => _accountNo;
  set accountNo(dynamic? accountNo) => _accountNo = accountNo;
  dynamic? get ibanNo => _ibanNo;
  set ibanNo(dynamic? ibanNo) => _ibanNo = ibanNo;
  dynamic? get stateId => _stateId;
  set stateId(dynamic? stateId) => _stateId = stateId;
  dynamic? get typeId => _typeId;
  set typeId(dynamic? typeId) => _typeId = typeId;
  dynamic? get createdOn => _createdOn;
  set createdOn(dynamic? createdOn) => _createdOn = createdOn;
  dynamic? get createdById => _createdById;
  set createdById(dynamic? createdById) => _createdById = createdById;

  Detail.fromJson(Map<dynamic, dynamic> json) {
    _id = json['id'];
    _accHolderName = json['acc_holder_name'];
    _accountNo = json['account_no'];
    _ibanNo = json['iban_no'];
    _stateId = json['state_id'];
    _typeId = json['type_id'];
    _createdOn = json['created_on'];
    _createdById = json['created_by_id'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = {};
    data['id'] = _id;
    data['acc_holder_name'] = _accHolderName;
    data['account_no'] = _accountNo;
    data['iban_no'] = _ibanNo;
    data['state_id'] = _stateId;
    data['type_id'] = _typeId;
    data['created_on'] = _createdOn;
    data['created_by_id'] = _createdById;
    return data;
  }
}