import 'dart:convert';

BookingDetailResModel bookingDetailResModelFromJson(String str) =>
    BookingDetailResModel.fromJson(json.decode(str));

String bookingDetailResModelToJson(BookingDetailResModel data) =>
    json.encode(data.toJson());

class BookingDetailResModel {
  BookingDetail? detail;
  String? copyrights;

  BookingDetailResModel({
    this.detail,
    this.copyrights,
  });

  factory BookingDetailResModel.fromJson(Map<String, dynamic> json) =>
      BookingDetailResModel(
        detail: json["detail"] == null
            ? null
            : BookingDetail.fromJson(json["detail"]),
        copyrights: json["copyrights"],
      );

  Map<String, dynamic> toJson() => {
        "detail": detail?.toJson(),
        "copyrights": copyrights,
      };
}

class BookingDetail {
  int? id;
  String? title;
  String? appointmentNo;
  String? serviceId;
  String? serviceName;
  String? deposit;
  String? providerName;
  String? providerProfile;
  int? providerId;
  String? startTime;
  String? reminder;
  String? endTime;
  dynamic bookingServiceType;
  DateTime? date;
  String? fullName;
  String? address;
  dynamic duration;
  String? city;
  String? country;
  String? latitude;
  String? longitude;
  dynamic description;
  String? price;
  dynamic currency;
  String?  currencySymbol;
  String? totalPrice;
  String? commission;
  int? stateId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;
  bool? isRating;
  bool? isReportSubmit;
  CreatedBy? createdBy;
  String? providerRating;
  String? profileFile;
  List<UploadReport>? uploadReport;
  SubmitReport? submitReport;

  BookingDetail({
    this.id,
    this.title,
    this.deposit,
    this.appointmentNo,
    this.serviceId,
    this.serviceName,
    this.providerName,
    this.providerProfile,
    this.providerId,
    this.startTime,
    this.duration,
    this.endTime,
    this.reminder,
    this.date,
    this.fullName,
    this.address,
    this.city,
    this.country,
    this.latitude,
    this.longitude,
    this.description,
    this.price,
    this.totalPrice,
    this.commission,
    this.stateId,
    this.bookingServiceType,
    this.typeId,
    this.createdOn,
    this.createdById,
    this.isRating,
    this.isReportSubmit,
    this.createdBy,
    this.providerRating,
    this.profileFile,
    this.uploadReport,
    this.submitReport,this.currency,this.currencySymbol
  });

  factory BookingDetail.fromJson(Map<String, dynamic> json) => BookingDetail(
        id: json["id"],
        title: json["title"],
        appointmentNo: json["appointment_id"],
        serviceId: json["service_id"],
        providerName: json["provider_name"],
        providerProfile: json["provider_profile_file"],
        serviceName: json["service_name"],
        providerId: json["provider_id"],
        reminder: json["reminder"],
        startTime: json["start_time"],
        endTime: json["end_time"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        fullName: json["full_name"],
        address: json["address"],
        city: json["city"],
        duration: json["service_duration"],
        country: json["country"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        bookingServiceType: json["booking_service_type"],
        description: json["description"],
        price: json["price"],
        totalPrice: json["total_price"],
        commission: json["commission_price"],
        stateId: json["state_id"],
        deposit: json["deposit"],
        typeId: json["type_id"],
        currency: json["currency"],
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
        isRating: json["is_rating"],
        isReportSubmit: json["is_submit_reported"],
        createdBy: json["createdBy"] == null
            ? null
            : CreatedBy.fromJson(json["createdBy"]),
        providerRating: double.parse("${json["provider_rating"] ?? "0"}")
            .toStringAsFixed(1),
        profileFile: json["profile_file"],
        uploadReport: json["uploadReport"] == null
            ? []
            : List<UploadReport>.from(
                json["uploadReport"]!.map((x) => UploadReport.fromJson(x))),
        submitReport: json["submit_report"] == null
            ? null
            : SubmitReport.fromJson(json["submit_report"]),

      currencySymbol:json["currency_symbol"]
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "appointment_id": appointmentNo,
        "service_id": serviceId,
        "provider_name": providerName,
        "provider_profile_file": providerProfile,
        "service_name": serviceName,
        "provider_id": providerId,
        "start_time": startTime,
        "reminder": reminder,
        "end_time": endTime,
        "service_duration": duration,
        "date": date?.toIso8601String(),
        "full_name": fullName,
        "address": address,
        "booking_service_type": bookingServiceType,
        "city": city,
        "country": country,
        "latitude": latitude,
        "longitude": longitude,
        "description": description,
        "price": price,
        "total_price": totalPrice,
        "commission_price": commission,
        "state_id": stateId,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "created_by_id": createdById,
        "is_rating": isRating,
        "is_submit_reported": isReportSubmit,
        "createdBy": createdBy?.toJson(),
        "provider_rating": providerRating,
        "profile_file": profileFile,
    "currency_symbol":currencySymbol,
        "uploadReport": uploadReport == null
            ? []
            : List<dynamic>.from(uploadReport!.map((x) => x.toJson())),
        "submit_report": submitReport?.toJson(),"currency":currency
      };
}

class CreatedBy {
  int? id;
  String? firstName;
  String? lastName;
  String? fullName;
  String? email;
  String? dateOfBirth;
  int? gender;
  String? contactNo;
  String? address;
  String? location;
  String? latitude;
  String? longitude;
  int? weight;
  String? bloodGroup;
  String? countryCode;
  String? language;
  String? profileFile;
  String? country;
  String? avgRating;
  DateTime? createdOn;

  CreatedBy({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.dateOfBirth,
    this.gender,
    this.contactNo,
    this.address,
    this.location,
    this.latitude,
    this.longitude,
    this.weight,
    this.bloodGroup,
    this.countryCode,
    this.language,
    this.profileFile,
    this.country,
    this.avgRating,
    this.createdOn,
  });

  factory CreatedBy.fromJson(Map<String, dynamic> json) => CreatedBy(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        fullName: json["full_name"],
        email: json["email"],
        dateOfBirth: json["date_of_birth"],
        gender: json["gender"],
        contactNo: json["contact_no"],
        address: json["address"],
        location: json["location"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        weight: json["weight"],
        bloodGroup: json["blood_group"],
        countryCode: json["country_code"],
        language: json["language"],
        profileFile: json["profile_file"],
        country: json["country"],
        avgRating:
            double.parse("${json["avg_rating"] ?? "0"}").toStringAsFixed(1),
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "full_name": fullName,
        "email": email,
        "date_of_birth": dateOfBirth,
        "gender": gender,
        "contact_no": contactNo,
        "address": address,
        "location": location,
        "latitude": latitude,
        "longitude": longitude,
        "weight": weight,
        "blood_group": bloodGroup,
        "country_code": countryCode,
        "language": language,
        "profile_file": profileFile,
        "country": country,
        "avg_rating": avgRating,
        "created_on": createdOn?.toIso8601String(),
      };
}

class SubmitReport {
  int? id;
  String? name;
  int? patientId;
  int? bookingId;
  DateTime? dateOfBirth;
  int? age;
  String? nationality;
  String? bloodPressure;
  String? pulse;
  String? temperature;
  String? skin;
  String? conclusion;
  int? stateId;
  int? typeId;

  SubmitReport({
    this.id,
    this.name,
    this.patientId,
    this.bookingId,
    this.dateOfBirth,
    this.age,
    this.nationality,
    this.bloodPressure,
    this.pulse,
    this.temperature,
    this.skin,
    this.conclusion,
    this.stateId,
    this.typeId,
  });

  factory SubmitReport.fromJson(Map<String, dynamic> json) => SubmitReport(
        id: json["id"],
        name: json["name"],
        patientId: json["patient_id"],
        bookingId: json["booking_id"],
        dateOfBirth: json["date_of_birth"] == null
            ? null
            : DateTime.parse(json["date_of_birth"]),
        age: json["age"],
        nationality: json["nationality"],
        bloodPressure: json["blood_pressure"],
        pulse: json["pulse"],
        temperature: json["temperature"],
        skin: json["skin"],
        conclusion: json["conclusion"],
        stateId: json["state_id"],
        typeId: json["type_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "patient_id": patientId,
        "booking_id": bookingId,
        "date_of_birth":
            "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}",
        "age": age,
        "nationality": nationality,
        "blood_pressure": bloodPressure,
        "pulse": pulse,
        "temperature": temperature,
        "skin": skin,
        "conclusion": conclusion,
        "state_id": stateId,
        "type_id": typeId,
      };
}

class UploadReport {
  int? id;
  String? name;
  int? size;
  String? key;
  String? url;
  String? modelType;
  int? modelId;
  int? projectId;
  int? typeId;
  DateTime? createdOn;
  int? createdById;

  UploadReport({
    this.id,
    this.name,
    this.size,
    this.key,
    this.url,
    this.modelType,
    this.modelId,
    this.projectId,
    this.typeId,
    this.createdOn,
    this.createdById,
  });

  factory UploadReport.fromJson(Map<String, dynamic> json) => UploadReport(
        id: json["id"],
        name: json["name"],
        size: json["size"],
        key: json["key"],
        url: json["url"],
        modelType: json["model_type"],
        modelId: json["model_id"],
        projectId: json["project_id"],
        typeId: json["type_id"],
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
        createdById: json["created_by_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "size": size,
        "key": key,
        "url": url,
        "model_type": modelType,
        "model_id": modelId,
        "project_id": projectId,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "created_by_id": createdById,
      };
}
