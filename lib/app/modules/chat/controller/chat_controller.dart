import 'dart:isolate';

import 'package:intl/intl.dart';
import 'package:platform20/app/modules/chat/model/message_list_response_model.dart';

import '../../../../export.dart';

class ChatController extends GetxController {
  int page = 0;
  MessageListResponseModel messageListResponseModel = MessageListResponseModel();
  RxList<MessageListDataModel> messageList = <MessageListDataModel>[].obs;
  ScrollController scrollController = ScrollController();
  late Isolate? isolate;
  Timer? timer;
  RxString noShowData = ''.obs;
  RxBool isDisplayBackButton =  false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    _getArg();

    hitMessageListApiCall();

    super.onReady();
  }
  _getArg() {
    print("Get.arguments ${Get.arguments}");
    if (Get.arguments != null) {
      isDisplayBackButton.value =  Get.arguments["isDisplayBackButton"] ??false;
    }
  }

  Future<void> startIsolate() async {
    try {
      isolate = await Isolate.spawn(messageListData(), DateTime.now().toIso8601String());
    } catch (e) {}
  }

  messageListData() {
    timer = Timer.periodic(Duration(seconds: 3), (timer) {
      hitMessageListApiCall();
    });
  }

  void stopIsolate() {
    try {
      timer?.cancel();
      isolate?.kill();
      isolate = null;
    } catch (e) {}
  }

  @override
  void dispose() {
    stopIsolate();
    super.dispose();
  }

  @override
  void onClose() {
    stopIsolate();
    super.onClose();
  }

  paginateItemList() {
    scrollController.addListener(() {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
        if (page < messageListResponseModel.mMeta!.pageCount!) {
          page++;
          hitMessageListApiCall();
        }
      }
    });
  }

  hitMessageListApiCall() async {
    try {
      if (await PreferenceManger().getAuthToken() != null) {
        final response = DioClient().get("/api/chat/user-list", queryParameters: {'page': 0}, skipAuth: false);
        messageListResponseModel = MessageListResponseModel.fromJson(await response);
        messageList.value = messageListResponseModel.list ?? [];
      }
    } catch (e, str) {
      Future.error(NetworkExceptions.getDioException(e, str, "/api/chat/user-list"));
      showInSnackBar(message: NetworkExceptions.messageData);
    }
  }

  String formatLastMessageTime(String lastMessageTime) {
    if (lastMessageTime.isEmpty) {
      return '';
    }
    DateTime lastMessageDateTime;
    try {
      lastMessageDateTime = DateTime.parse(lastMessageTime);
    } catch (e) {
      return '';
    }
    DateTime today = DateTime.now();
    String formattedTime = DateFormat.jm().format(lastMessageDateTime);
    if (lastMessageDateTime.year == today.year && lastMessageDateTime.month == today.month && lastMessageDateTime.day == today.day) {
      return '$formattedTime';
    } else {
      // Format for displaying day name and time
      String formattedDate = DateFormat('E').format(lastMessageDateTime);
      return '$formattedDate  $formattedTime';
    }
  }
}
