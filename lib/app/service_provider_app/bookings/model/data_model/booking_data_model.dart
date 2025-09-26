class BookingDataModel {
  dynamic id;
  dynamic fullName;
  dynamic date;
  dynamic time;
  dynamic profileFile;
  dynamic createdOn;
  dynamic type;
  dynamic status;

  BookingDataModel(
      {this.id,
      this.fullName,
      this.date,
      this.time,
      this.profileFile,
      this.createdOn,
      this.type,
      this.status});

  BookingDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    date = json['Date'];
    time = json['Time'];
    profileFile = json['profile_file'];
    createdOn = json['created_on'];
    type = json['type'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['Date'] = this.date;
    data['Time'] = this.time;
    data['profile_file'] = this.profileFile;
    data['created_on'] = this.createdOn;
    data['type'] = this.type;
    data['status'] = this.status;
    return data;
  }
}
