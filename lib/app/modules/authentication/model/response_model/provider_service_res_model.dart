import 'dart:convert';

ProviderServiceResModel providerServiceResModelFromJson(String str) =>
    ProviderServiceResModel.fromJson(json.decode(str));

String providerServiceResModelToJson(ProviderServiceResModel data) =>
    json.encode(data.toJson());

class ProviderServiceResModel {
  List<ProviderServiceList>? list;
  String? copyrights;

  ProviderServiceResModel({
    this.list,
    this.copyrights,
  });

  factory ProviderServiceResModel.fromJson(Map<String, dynamic> json) =>
      ProviderServiceResModel(
        list: json["list"] == null
            ? []
            : List<ProviderServiceList>.from(
                json["list"]!.map((x) => ProviderServiceList.fromJson(x))),
        copyrights: json["copyrights"],
      );

  Map<String, dynamic> toJson() => {
        "list": list == null
            ? []
            : List<dynamic>.from(list!.map((x) => x.toJson())),
        "copyrights": copyrights,
      };
}

class ProviderServiceList {
  int? id;
  int? serviceId;
  String? title;
  int? stateId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;
  bool? selectedValue;
  bool? groupValue;
  String? rates;
  String? commissionPrice;

  ProviderServiceList({
    this.id,
    this.serviceId,
    this.title,
    this.stateId,
    this.typeId,
    this.createdOn,
    this.createdById,
    this.commissionPrice,
    this.selectedValue = false,
    this.groupValue = true,
    this.rates,
  });

  factory ProviderServiceList.fromJson(Map<String, dynamic> json) =>
      ProviderServiceList(
        id: json["id"],
        serviceId: json["service_id"],
        title: json["title"] ?? json["service_name"],
        stateId: json["state_id"],
        typeId: json["type_id"],
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
        rates: double.parse((json["rates"] ?? "0").toString()).toStringAsFixed(1),
        commissionPrice: double.parse((json["commission_price"] ?? "0").toString()).toStringAsFixed(1),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "service_id": serviceId,
        "title": title,
        "service_name": title,
        "state_id": stateId,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "created_by_id": createdById,
        "rates": rates,
        "commission_price": commissionPrice,
      };
}
