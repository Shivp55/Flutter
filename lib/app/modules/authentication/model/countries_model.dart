// To parse this JSON data, do
//
//     final countriesListModel = countriesListModelFromJson(jsonString);

import 'dart:convert';

List<CountriesListModel> countriesListModelFromJson(String str) => List<CountriesListModel>.from(json.decode(str).map((x) => CountriesListModel.fromJson(x)));

String countriesListModelToJson(List<CountriesListModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CountriesListModel {
  String? country;
  List<String>? languages;

  CountriesListModel({
    this.country,
    this.languages,
  });

  factory CountriesListModel.fromJson(Map<String, dynamic> json) => CountriesListModel(
    country: json["country"],
    languages: json["languages"] == null ? [] : List<String>.from(json["languages"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "country": country,
    "languages": languages == null ? [] : List<dynamic>.from(languages!.map((x) => x)),
  };
}
