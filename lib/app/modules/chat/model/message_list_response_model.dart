import '../../../service_provider_app/bankAccount/model/add_bank_account_listing_model.dart';
import '../../bookings/model/booking_list_model.dart';

class MessageListResponseModel {
  List<MessageListDataModel>? list;
  Links? lLinks;
  Meta? mMeta;
  dynamic copyrights;

  MessageListResponseModel({this.list, this.lLinks, this.mMeta, this.copyrights});

  MessageListResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <MessageListDataModel>[];
      json['list'].forEach((v) {
        list!.add(new MessageListDataModel.fromJson(v));
      });
    }
    lLinks = json['_links'] != null ? new Links.fromJson(json['_links']) : null;
    mMeta = json['_meta'] != null ? new Meta.fromJson(json['_meta']) : null;
    copyrights = json['copyrights'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    if (this.lLinks != null) {
      data['_links'] = this.lLinks!.toJson();
    }
    if (this.mMeta != null) {
      data['_meta'] = this.mMeta!.toJson();
    }
    data['copyrights'] = this.copyrights;
    return data;
  }
}

class MessageListDataModel {
  dynamic id;
  dynamic fullName;
  dynamic email;
  dynamic dateOfBirth;
  dynamic gender;
  dynamic profileFile;
  dynamic roleId;
  dynamic stateId;
  dynamic lastMessage;
  dynamic lastMessageReadStatus;
  dynamic lastMessageId;
  dynamic fromSend;
  dynamic isOnline;
  dynamic lastMessageTime;
  dynamic unreadMessageCount;

  MessageListDataModel(
      {this.id,
      this.fullName,
      this.email,
      this.dateOfBirth,
      this.gender,
      this.profileFile,
      this.roleId,
      this.stateId,
      this.lastMessage,
      this.lastMessageReadStatus,
      this.lastMessageId,
      this.fromSend,
      this.isOnline,
      this.lastMessageTime,
      this.unreadMessageCount});

  MessageListDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    email = json['email'];
    dateOfBirth = json['date_of_birth'];
    gender = json['gender'];
    profileFile = json['profile_file'];
    roleId = json['role_id'];
    stateId = json['state_id'];
    lastMessage = json['last_message'];
    lastMessageReadStatus = json['last_message_read_status'];
    lastMessageId = json['last_message_id'];
    fromSend = json['from_send'];
    isOnline = json['is_online'];
    lastMessageTime = json['last_message_time'];
    unreadMessageCount = json['unread_message_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['date_of_birth'] = this.dateOfBirth;
    data['gender'] = this.gender;
    data['profile_file'] = this.profileFile;
    data['role_id'] = this.roleId;
    data['state_id'] = this.stateId;
    data['last_message'] = this.lastMessage;
    data['last_message_read_status'] = this.lastMessageReadStatus;
    data['last_message_id'] = this.lastMessageId;
    data['from_send'] = this.fromSend;
    data['is_online'] = this.isOnline;
    data['last_message_time'] = this.lastMessageTime;
    data['unread_message_count'] = this.unreadMessageCount;
    return data;
  }
}
