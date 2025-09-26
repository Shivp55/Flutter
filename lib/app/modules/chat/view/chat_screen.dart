import 'package:intl/intl.dart';

import '../../../../export.dart';
import '../../../core/utils/time_ago.dart';
import '../../../core/widgets/new_app_bar.dart';
import '../controller/chat_controller.dart';

class ChatScreen extends GetView<ChatController> {
  final controller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    /// commented code will be use in future

    return Scaffold(
        body: Container(
      width: Get.width,
      height: Get.height,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(
                ic_background,
              ))),
      child: SingleChildScrollView(
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Obx((){
              return   NewAppBar(
                isBackIcon: controller.isDisplayBackButton.value == true ? true : false,
                centerTitle: true,
                onTap: () {
                  Get.back(result: true);
                },
                appBarTitleText: "Messaging",
              );
            }),
              if (controller.messageList.length == 0)
                Center(
                  child: TextView(
                    text: keyNoData.tr,
                    textStyle: textStyleBody1()
                        .copyWith(color: appColor, fontSize: font_14),
                  ),
                ).paddingOnly(top: Get.height * .4)
              else
                ListView.builder(
                  padding: EdgeInsets.zero,
                  controller: controller.scrollController,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: controller.messageList.length,
                  itemBuilder: (BuildContext context, int index) {
                    final messageData = controller.messageList[index];
                    print("messageData.unreadMessageCount ${messageData.unreadMessageCount.toString()}");
                    return InkWell(
                        onTap: () async {
                          var data = await Get.toNamed(AppRoutes.msgChatScreen,
                              arguments: {
                                "toId": controller.messageList[index].id,
                                "toName":
                                    controller.messageList[index].fullName,
                                "toProfile":
                                    controller.messageList[index].profileFile,
                              });

                          if (data != null) {
                            controller.hitMessageListApiCall();
                          }
                        },
                        child: messageData.lastMessage != "No Message" ?Container(
                          padding: EdgeInsets.all(margin_10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(radius_10),
                            color: Colors.transparent,
                            border: Border.all(color: Colors.grey.shade600),
                          ),
                          child: Row(
                            children: [
                              NetworkImageWidget(
                                imageurl: messageData.profileFile ?? "",
                                imageHeight: height_60,
                                imageWidth: width_70,
                                radiusAll: radius_10,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextView(
                                              text: messageData.fullName ?? "",
                                              maxLine: 1,
                                              textAlign: TextAlign.start,
                                              textStyle: textStyleBody1()
                                                  .copyWith(color: appColor)),
                                        ),
                              TextView(
                                text: controller.messageList[index]
                                    .lastMessageTime != false ?utcToLocalLatest(
                                  controller.messageList[index]
                                      .lastMessageTime ??
                                      '',
                                  TimeAgo().hourMinuteForMatter,
                                ) ??
                                    "":"",
                                        // TextView(
                                        //     text: utcToLocalLatest(
                                        //           controller.messageList[index]
                                        //                   .lastMessageTime ??
                                        //               '',
                                        //           TimeAgo().hourMinuteForMatter,
                                        //         ) ??
                                        //         "",
                                            textStyle: textStyleBody1()
                                                .copyWith(
                                                    fontSize: font_12,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: appColor)),
                                      ],
                                    ),
                                    Row(children: [
                                      TextView(
                                          textAlign: TextAlign.start,
                                          maxLine: 2,
                                          text:
                                          "${messageData.lastMessage ?? ""}${(messageData.lastMessage?.length ?? 0) > 30 ? '........' : ''}",
                                          textStyle: textStyleBody1().copyWith(
                                              color: Colors.black,
                                              fontSize: font_14,
                                              fontWeight: FontWeight.w400)),

                                      Spacer(),
                                      messageData.unreadMessageCount.toString() != 0.toString()  ?
                                      Container(
                                        padding: EdgeInsets.all(6.0),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: colorAppColor,
                                        ),
                                        child: Center(
                                          child: TextView(
                                              textAlign: TextAlign.start,
                                              maxLine: 2,
                                              text:
                                              "${messageData.unreadMessageCount ?? ""}",
                                              textStyle: textStyleBody1().copyWith(
                                                  color: Colors.black,
                                                  fontSize: font_14,
                                                  fontWeight: FontWeight.w400)),
                                        ),
                                      ): SizedBox()

                                    ],)
                                  ],
                                ).paddingOnly(left: margin_8),
                              ),
                            ],
                          ),
                        ).paddingOnly(bottom: margin_15):SizedBox());
                  },
                ),
            ],
          ).paddingSymmetric(vertical: margin_0, horizontal: margin_15),
        ),
      ),
    ));
  }

  String formatDateFromString(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString);
      final DateFormat dateFormat = DateFormat('dd MMM yyyy');
      // final DateFormat dateFormat = DateFormat('dd MMM YYYY'ี);
      return dateFormat.format(dateTime);
    } catch (e) {
      print("Error parsing date: $e");
      return "Invalid Date";
    }
  }


}
