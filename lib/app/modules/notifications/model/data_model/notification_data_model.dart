class NotificationDataModel {
  dynamic id;
  dynamic title;
  dynamic description;
  dynamic modelId;
  dynamic modelType;
  dynamic isRead;
  dynamic stateId;
  dynamic typeId;
  dynamic createdOn;
  dynamic toUserId;
  dynamic createdById;

  NotificationDataModel({
    this.id,
    this.title,
    this.description,
    this.modelId,
    this.modelType,
    this.isRead,
    this.stateId,
    this.typeId,
    this.createdOn,
    this.toUserId,
    this.createdById,
  });

  factory NotificationDataModel.fromJson(Map<String, dynamic> json) =>
      NotificationDataModel(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        modelId: json["model_id"],
        modelType: json["model_type"],
        isRead: json["is_read"],
        stateId: json["state_id"],
        typeId: json["type_id"],
        createdOn: json["created_on"] == null
            ? null
            : DateTime.parse(json["created_on"]),
        toUserId: json["to_user_id"],
        createdById: json["created_by_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "model_id": modelId,
        "model_type": modelType,
        "is_read": isRead,
        "state_id": stateId,
        "type_id": typeId,
        "created_on": createdOn?.toIso8601String(),
        "to_user_id": toUserId,
        "created_by_id": createdById,
      };
}
