class ReportsAnalyticsResponseModel {
  dynamic sat;
  dynamic sun;
  dynamic mon;
  dynamic tue;
  dynamic wed;
  dynamic thu;
  dynamic fri;
  dynamic copyrights;

  ReportsAnalyticsResponseModel(
      {this.sat,
      this.sun,
      this.mon,
      this.tue,
      this.wed,
      this.thu,
      this.fri,
      this.copyrights});

  ReportsAnalyticsResponseModel.fromJson(Map<String, dynamic> json) {
    sat = json['Sat'];
    sun = json['Sun'];
    mon = json['Mon'];
    tue = json['Tue'];
    wed = json['Wed'];
    thu = json['Thu'];
    fri = json['Fri'];
    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Sat'] = this.sat;
    data['Sun'] = this.sun;
    data['Mon'] = this.mon;
    data['Tue'] = this.tue;
    data['Wed'] = this.wed;
    data['Thu'] = this.thu;
    data['Fri'] = this.fri;
    data['copyrights'] = this.copyrights;
    return data;
  }
}
