import 'dart:math';

import 'package:flutter_chat_bubble/chat_bubble.dart';
import 'package:intl/intl.dart';

import '../../../../export.dart';
import '../controller/messages_chat_controller.dart';

class MessagesChatScreen extends StatefulWidget {
  @override
  _MessagesChatScreenState createState() => _MessagesChatScreenState();
}

class _MessagesChatScreenState extends State {
  var controller = Get.put(MessagesChatController());
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(milliseconds: 100), (Timer timer) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        if (fromNotification == true) {
          if (roleType == 2) {
            Get.offAllNamed(AppRoutes.mainScreen);
          } else {
            Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':false});
          }
          fromNotification = false;
        } else {
          Get.back(result: true);
        }
        return Future.value(false);
      },
      child: Scaffold(
          resizeToAvoidBottomInset: false,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: sendMessage(),
          appBar: AppBar(
            backgroundColor: colorGrey,
            leading: IconButton(
                onPressed: () {
                  if (fromNotification == true) {
                    if (roleType == 2) {
                      Get.offAllNamed(AppRoutes.mainScreen);
                    } else {
                      Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':false});
                    }
                    fromNotification = false;
                  } else {
                    Get.back(result: true);
                  }
                },
                icon: const Icon(Icons.arrow_back, color: appColor)),
            centerTitle: true,
            title: Text(
              controller.userName,
              style: const TextStyle(color: appColor),
            ),
          ),
          body: Container(
            width: Get.width,
            height: Get.height,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(
                      ic_background,
                    ))),
            child: Column(
              children: [

                Expanded(child: chatList()),
                // sendMessage(),
              ],
            ),
          )),
    );
  }

  image() {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(shape: BoxShape.circle),
          height: height_35,
          width: 50,
          child: NetworkImageWidget(
            imageurl: controller.userProfile,
            imageHeight: height_50,
            imageWidth: width_50,
            radiusAll: radius_40,
          ).paddingOnly(),
        ),
      ],
    );
  }

  Widget chatList() {
    return Obx(
      () => controller.chatList.isNotEmpty
          ? ListView.builder(
              padding: EdgeInsets.only(
                  top: margin_15,
                  left: margin_15,
                  right: margin_15,
                  bottom:  WidgetsBinding.instance.window.viewInsets.bottom > 0.0
                      ?  Platform.isIOS ? max(
                          WidgetsBinding.instance.window.viewInsets.bottom / 2 +
                              margin_80,
                          0.0) : max(
                      WidgetsBinding.instance.window.viewInsets.bottom / 2 +
                          margin_0,
                      0.0)
                      : Platform.isIOS ? margin_120:margin_90),
              controller: controller.scrollController,
              reverse: true,
              itemCount: controller.chatList.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _timeDivider(index),
                      controller.chatList[index].fromId.toString() ==
                              controller.toID.toString()
                          ? leftSideMessageList(index)
                          : rightSideMessageList(index),
                    ]);
              },
            )
          : controller.isLoadingMsg.value
              ? const Center(
                  child: CircularProgressIndicator(
                    color: colorAppColors,
                  ),
                )
              : noDataToShow(inputText: "No chat found"),
    );
  }

  leftSideMessageList(index) {
    final chatData = controller.chatList[index];
    String createdOn = controller.chatList[index].createdOn;
    DateFormat dateFormat = DateFormat('hh:mm a dd MMM yyyy');
    DateTime createdOnDateTime = dateFormat.parse(createdOn);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NetworkImageWidget(
          imageurl: chatData.fromUserProfileFile,
          imageHeight: height_25,
          imageWidth: height_25,
          radiusAll: radius_40,
        ).paddingOnly(top: margin_10),
        SizedBox(width: width_5),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              (controller.chatList[index].message.toString().contains(".pdf") ||
                      controller.chatList[index].message
                          .toString()
                          .contains(".doc") ||
                      controller.chatList[index].message
                          .toString()
                          .contains(".docx"))
                  ? GestureDetector(
                      onTap: () async {
                        controller.downloadAndShow(
                            url: controller.chatList.value[index].message
                                .toString());
                      },
                      child: ChatBubble(
                        clipper: ChatBubbleClipper10(
                            type: BubbleType.receiverBubble),
                        alignment: Alignment.topLeft,
                        margin:
                            EdgeInsets.only(top: height_15, right: margin_25),
                        backGroundColor:  const Color(0xffE4E4E4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            AssetImageWidget(
                              // radiusAll: radius_8,
                              imageHeight: height_100,
                              imageWidth: height_100,
                              imageUrl: iconFile,
                            ),
                            _dateText(createdOnDateTime)
                          ],
                        ),
                      ),
                    )
                  : controller.chatList.value[index].message
                              .toString()
                              .contains(".jpg") ||
                          controller.chatList.value[index].message
                              .toString()
                              .contains(".jpeg") ||
                          controller.chatList.value[index].message
                              .toString()
                              .contains(".png")
                      ? GestureDetector(
                          onTap: () async {
                            controller.downloadAndShow(
                                url: controller.chatList.value[index].message
                                    .toString());
                          },
                          child: ChatBubble(
                            clipper: ChatBubbleClipper10(
                                type: BubbleType.receiverBubble),
                            alignment: Alignment.topLeft,
                            margin: EdgeInsets.only(
                                top: height_15, right: margin_25),
                            backGroundColor: const Color(0xffE4E4E4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                NetworkImageWidget(
                                  radiusAll: radius_8,
                                  imageurl: controller
                                      .chatList.value[index].message
                                      .toString(),
                                  imageFitType: BoxFit.fill,
                                  imageWidth: width_90,
                                  imageHeight: height_80,
                                ),
                                _dateText(createdOnDateTime)
                              ],
                            ),
                          ),
                        )
                      : ChatBubble(
                          clipper: ChatBubbleClipper10(
                              type: BubbleType.receiverBubble),
                          alignment: Alignment.topLeft,
                          margin:
                              EdgeInsets.only(top: height_15, right: margin_25),
                          backGroundColor: const Color(0xffE4E4E4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _textWidget(chatData.message),
                              _dateText(createdOnDateTime),
                            ],
                          ),
                        ),
            ],
          ),
        ),
      ],
    );
  }

  _dateText(date, {int? isRead = 0, bool? showTick = false}) => IntrinsicWidth(
        child: Row(
          children: [
            TextView(
              // text: DateFormat.jm().format(date),
              text:
                  utcToLocalLatest(DateTime.parse(date.toString()), "hh:mm a"),
              textStyle: TextStyle(
                fontFamily: 'PublicSans',
                fontSize: font_10,
                color: Colors.black,
              ),
            ),
            SizedBox(width: width_5),
            if (showTick!)
              AssetImageWidget(
                imageUrl: iconCheckMark,
                color: isRead == 0 ? Colors.grey : colorAppColors,
                imageHeight: height_13,
                imageWidth: height_13,
              )
          ],
        ),
      );

  rightSideMessageList(index) {
    final chatData = controller.chatList[index];
    String createdOn = controller.chatList[index].createdOn;
    DateFormat dateFormat = DateFormat('hh:mm a dd MMM yyyy');
    DateTime createdOnDateTime = dateFormat.parse(createdOn);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        (controller.chatList[index].message.toString().contains(".pdf") ||
                controller.chatList[index].message
                    .toString()
                    .contains(".doc") ||
                controller.chatList[index].message.toString().contains(".docx"))
            ? GestureDetector(
                onTap: () async {
                  if (controller.chatList[index].message
                          .toString()
                          .contains(".doc") ||
                      controller.chatList[index].message
                          .toString()
                          .contains(".docx"))
                    launchUrl(Uri.parse(
                        controller.chatList.value[index].message.toString()));
                  else
                    controller.downloadAndShow(
                        url: controller.chatList.value[index].message
                            .toString());
                },
                child: ChatBubble(
                  clipper: ChatBubbleClipper10(type: BubbleType.sendBubble),
                  alignment: Alignment.topRight,
                  margin: EdgeInsets.only(top: height_15, left: margin_25),
                  backGroundColor: const Color(0xffE0F2DE),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AssetImageWidget(
                        // radiusAll: radius_8,
                        imageHeight: height_100,
                        imageWidth: height_100,
                        imageUrl: iconFile,
                      ),
                      _dateText(createdOnDateTime,
                          isRead: chatData.isRead, showTick: true)
                    ],
                  ),
                ),
              )
            : GetUtils.isImage(
                    controller.chatList.value[index].message.toString())
                ? GestureDetector(
                    onTap: () async {
                      controller.downloadAndShow(
                          url: controller.chatList.value[index].message
                              .toString());
                    },
                    child: ChatBubble(
                      clipper: ChatBubbleClipper10(type: BubbleType.sendBubble),
                      alignment: Alignment.topRight,
                      margin: EdgeInsets.only(top: height_15, left: margin_25),
                      backGroundColor: const Color(0xffE0F2DE),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          NetworkImageWidget(
                            radiusAll: radius_8,
                            imageurl: controller.chatList.value[index].message
                                .toString(),
                            imageFitType: BoxFit.fill,
                            imageWidth: width_100,
                            imageHeight: height_100,
                          ),
                          _dateText(createdOnDateTime,
                              isRead: chatData.isRead, showTick: true)
                        ],
                      ),
                    ),
                  )
                : ChatBubble(
                    clipper: ChatBubbleClipper10(type: BubbleType.sendBubble),
                    alignment: Alignment.topRight,
                    margin: EdgeInsets.only(top: height_15, left: margin_25),
                    backGroundColor: const Color(0xffE0F2DE),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _textWidget(chatData.message),
                        _dateText(createdOnDateTime,
                            isRead: chatData.isRead, showTick: true),
                      ],
                    ),
                  ),
      ],
    );
  }

  Widget _textWidget(text) => GestureDetector(
        onTap: text.toString().contains("http")
            ? () {
                launchUrl(Uri.parse(text));
              }
            : null,
        child: ReadMoreTextWidget(
          text,
          trimLines: 5,
          style: textStyleBody1().copyWith(
            decoration: text.toString().contains("http")
                ? TextDecoration.underline
                : null,
            decorationColor: Colors.blue,
            fontWeight: text.toString().contains("http")
                ? FontWeight.bold
                : FontWeight.w400,
            fontSize: font_15,
            color:
                text.toString().contains("http") ? Colors.blue : Colors.black,
          ),
        ),
      );

  _timeDivider(int index) {
    return index == controller.chatList.length - 1
        ? _timeHeader(index)
        : index < controller.chatList.length &&
                DateFormat().add_MEd().format(DateTime.parse(
                        controller.chatList[index].sendOn.toString())) !=
                    DateFormat().add_MEd().format(DateTime.parse(
                        controller.chatList[index + 1].sendOn.toString()))
            ? _timeHeader(index)
            : const SizedBox();
  }

  Widget _timeHeader(index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            height: 1.3,
            margin: const EdgeInsets.only(right: 15),
            color: Colors.grey.shade200,
          ),
        ),
        TextView(
          text: controller.getDateHeader(index, controller.chatList),
          textStyle: textStyleBody1().copyWith(
            fontWeight: FontWeight.w500,
            fontSize: font_14,
            color: Colors.black,
          ),
        ),
        Expanded(
          child: Container(
            height: 1.3,
            margin: const EdgeInsets.only(left: 15),
            color: Colors.grey.shade200,
          ),
        ),
      ],
    ).paddingOnly(top: margin_20);
  }

  sendMessage() {
    return Container(
      margin: EdgeInsets.only(
        top: margin_10,
        left: margin_10,
        right: margin_10,
        bottom:  WidgetsBinding.instance.window.viewInsets.bottom > 0.0
            ? max(
            Platform.isIOS ? WidgetsBinding.instance.window.viewInsets.bottom / 2 -
                    margin_20 :WidgetsBinding.instance.window.viewInsets.bottom / 2 -
                margin_80,
                0.0)
            : margin_0,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius_10),
        border: Border.all(
          color: Colors.grey.shade500,
        ),
      ),
      child: Row(
        children: [
          Expanded(
              child: TextFormField(
            // minLines: 1,
            maxLines: 1,
            onChanged: (value) {
              if (value == " ") {
                controller.chatTextController.text = "";
              }
            },
            controller: controller.chatTextController,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(margin_12),
              hintText: "Enter here...",
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
            ),
          )),

          ///for future use to send img
          /* InkWell(
            onTap: () {
              controller.updateImageFile(
                imageFromGallery(),
              );
            },
            child: Icon(
              Icons.photo,
              size: 25,
              color: Colors.grey.shade400,
            ).paddingOnly(right: margin_8),
          ),*/

          ///for send docs
          GestureDetector(
            onTap: () {
              controller.openFilePicker();
            },
            child: AssetImageWidget(
              imageUrl: iconAttach,
              imageHeight: height_18,
              color: colorAppColor,
              imageWidth: height_18,
            ),
          ),
          SizedBox(width: width_15),

          ///for send btn
          GestureDetector(
            onTap: () {
              if (controller.chatTextController.text.isNotEmpty) {
                if (controller.isSendMessage.value == true) {
                  controller.isSendMessage.value = false;
                  controller.hitSendMessageApiCall(0);
                  controller.chatList.refresh();
                }
              } else {
                toast("Message cannot be empty");
              }
            },
            child: AssetImageWidget(
              imageUrl: iconSend,
              imageHeight: height_18,
              imageWidth: height_18,
              color: colorAppColor,
            ),
          ),

          SizedBox(width: width_15)
        ],
      ),
    );
  }
}
