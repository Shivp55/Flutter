import 'dart:convert';

import '../../../../core/model/meta.dart';

SearchListResModel searchListResModelFromJson(String str) => SearchListResModel.fromJson(json.decode(str));

String searchListResModelToJson(SearchListResModel data) => json.encode(data.toJson());

class SearchListResModel {
  List<SearchList>? list;
  Links? links;
  Meta? meta;
  String? copyrights;

  SearchListResModel({
    this.list,
    this.links,
    this.meta,
    this.copyrights,
  });

  factory SearchListResModel.fromJson(Map<String, dynamic> json) => SearchListResModel(
        list: json["list"] == null ? [] : List<SearchList>.from(json["list"]!.map((x) => SearchList.fromJson(x))),
        links: json["_links"] == null ? null : Links.fromJson(json["_links"]),
        meta: json["_meta"] == null ? null : Meta.fromJson(json["_meta"]),
        copyrights: json["copyrights"],
      );

  Map<String, dynamic> toJson() => {
        "list": list == null ? [] : List<dynamic>.from(list!.map((x) => x.toJson())),
        "_links": links?.toJson(),
        "_meta": meta?.toJson(),
        "copyrights": copyrights,
      };
}

class SearchList {
  int? id;
  String? fullName;
  bool? isSelected;
  bool? grpValue;

  SearchList({
    this.id,
    this.fullName,
    this.isSelected = false,
    this.grpValue = false,
  });

  factory SearchList.fromJson(Map<String, dynamic> json) => SearchList(
        id: json["id"],
        fullName: json["full_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "full_name": fullName,
      };
}

///recent search res model
RecentSearchListResModel recentSearchListResModelFromJson(String str) => RecentSearchListResModel.fromJson(json.decode(str));

String recentSearchListResModelToJson(RecentSearchListResModel data) => json.encode(data.toJson());

class RecentSearchListResModel {
  List<RecentSearchList>? list;
  Links? links;
  Meta? meta;
  String? copyrights;

  RecentSearchListResModel({
    this.list,
    this.links,
    this.meta,
    this.copyrights,
  });

  factory RecentSearchListResModel.fromJson(Map<String, dynamic> json) => RecentSearchListResModel(
        list: json["list"] == null ? [] : List<RecentSearchList>.from(json["list"]!.map((x) => RecentSearchList.fromJson(x))),
        links: json["_links"] == null ? null : Links.fromJson(json["_links"]),
        meta: json["_meta"] == null ? null : Meta.fromJson(json["_meta"]),
        copyrights: json["copyrights"],
      );

  Map<String, dynamic> toJson() => {
        "list": list == null ? [] : List<dynamic>.from(list!.map((x) => x.toJson())),
        "_links": links?.toJson(),
        "_meta": meta?.toJson(),
        "copyrights": copyrights,
      };
}

class RecentSearchList {
  int? id;
  String? title;
  int? stateId;
  int? typeId;
  int? providerId;

  RecentSearchList({
    this.id,
    this.title,
    this.stateId,
    this.typeId,
    this.providerId,
  });

  factory RecentSearchList.fromJson(Map<String, dynamic> json) => RecentSearchList(
        id: json["id"],
        title: json["title"],
        stateId: json["state_id"],
        typeId: json["type_id"],
        providerId: json["provider_search_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "state_id": stateId,
        "type_id": typeId,
        "provider_search_id": providerId,
      };
}
