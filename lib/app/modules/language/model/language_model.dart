class LanguageTypeModel {
  dynamic languageTitle;
  dynamic languageType;
  dynamic image;

  LanguageTypeModel({this.languageTitle, this.languageType, this.image});

  factory LanguageTypeModel.fromJson(Map<String, dynamic> json) {
    return LanguageTypeModel(
      languageTitle: json['languageTitle'],
      languageType: json['languageType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'languageTitle': languageTitle,
      'languageType': languageType,
    };
  }
}
