class RememberMeModel {
  String? email;
  String? mobile;
  String? countryCode;
  String? countryIsoCode;
  String? password;

  RememberMeModel({this.email,this.mobile, this.password,this.countryCode,this.countryIsoCode});

  RememberMeModel.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    mobile = json['mobile'];
    countryCode = json['countryCode'];
    countryIsoCode = json['countryIsoCode'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['mobile'] = mobile;
    data['password'] = password;
    data['countryCode'] = countryCode;
    data['countryIsoCode'] = countryIsoCode;
    return data;
  }
}
