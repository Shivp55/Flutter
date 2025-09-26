import 'dart:convert';

WalletDetailModel walletDetailModelFromJson(dynamic str) => WalletDetailModel.fromJson(json.decode(str));

dynamic walletDetailModelToJson(WalletDetailModel data) => json.encode(data.toJson());

class WalletDetailModel {
  Detail? detail;
  dynamic? copyrights;

  WalletDetailModel({
    this.detail,
    this.copyrights,
  });

  factory WalletDetailModel.fromJson(Map<dynamic, dynamic> json) => WalletDetailModel(
    detail: json["detail"] == null ? null : Detail.fromJson(json["detail"]),
    copyrights: json["copyrights"],
  );

  Map<dynamic, dynamic> toJson() => {
    "detail": detail?.toJson(),
    "copyrights": copyrights,
  };
}

class Detail {
  dynamic id;
  dynamic userId;
  dynamic balance;

  Detail({
    this.id,
    this.userId,
    this.balance,
  });

  factory Detail.fromJson(Map<dynamic, dynamic> json) => Detail(
    id: json["id"],
    userId: json["user_id"],
    balance: json["balance"],
  );

  Map<dynamic, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "balance": balance,
  };
}
