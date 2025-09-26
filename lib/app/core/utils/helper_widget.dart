import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import 'package:platform20/app/core/utils/time_ago.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../export.dart';
import '../values/app_global_values.dart';

int backPressCounter = 0;

SizedBox emptySizeBox() => const SizedBox(
      height: 0.0,
      width: 0.0,
    );

Center resultNotFound({message}) => Center(
      child: Text(
        message ?? keyNoResultFound.tr,
        style: textStyleBody2(),
      ),
    );

Widget customAppBar({
  title,
  subTitle = '',
  showBack = true,
  name = '',
  profile = '',
  suffixIcon,
  profileFile,
  onTap,
  onSuffixTap,
}) {
  return Container(
    width: Get.width,
    decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [
          Color(0xff252525),
          Color(0xff8B8B8B),
        ]),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(radius_20),
          bottomRight: Radius.circular(radius_20),
        )),
    child: Column(
      children: [
        Container(
          height: subTitle != '' ? height_20 : height_40,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            showBack
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: onTap ??
                          () {
                            Get.back();
                          },
                      child: Icon(
                        Icons.arrow_back_ios,
                        size: font_18,
                        color: Colors.black,
                      ),
                    ),
                  ).marginOnly(left: margin_15, top: margin_3)
                : emptySizeBox(),
            Flexible(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextView(
                      text: title ?? "",
                      textAlign: TextAlign.center,
                      textStyle: TextStyle(fontFamily: 'PublicSans', fontSize: font_17, fontWeight: FontWeight.w500, color: Colors.black),
                    ),
                    SizedBox(
                      height: height_5,
                    ),
                    subTitle == ''
                        ? emptySizeBox()
                        : TextView(
                            text: subTitle ?? "",
                            textStyle: textStyleBodyMedium().copyWith(fontSize: font_13),
                          ),
                    profileFile == null
                        ? emptySizeBox()
                        : Container(
                            height: height_90,
                            width: height_90,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(radius_100),
                              child: NetworkImageWidget(
                                imageurl: profileFile,
                                imageHeight: Get.height * .1,
                                imageWidth: Get.height * .1,
                                radiusAll: Get.height * .1,
                                imageFitType: BoxFit.cover,
                              ).paddingAll(margin_2),
                            ),
                          ).paddingOnly(top: margin_30),
                    SizedBox(
                      height: height_10,
                    ),
                    name == ''
                        ? emptySizeBox()
                        : TextView(
                            text: name ?? "",
                            textStyle: textStyleBodyMedium().copyWith(fontSize: font_16, fontWeight: FontWeight.normal, color: Colors.black),
                          ).paddingOnly(bottom: margin_15)
                    //.marginOnly(left: subTitle == '' ?   margin_70 : margin_90, bottom: subTitle == '' ? margin_5 : margin_10)
                  ],
                ).marginOnly(right: suffixIcon == null ? margin_20 : margin_0),
              ),
            ),
            suffixIcon == null
                ? emptySizeBox()
                : GestureDetector(
                    onTap: onSuffixTap,
                    child: Container(
                        decoration: BoxDecoration(color: colorAppColor, shape: BoxShape.circle),
                        child: AssetImageWidget(
                          imageUrl: suffixIcon,
                          imageWidth: height_25,
                          imageHeight: height_25,
                        )).marginOnly(right: margin_15),
                  ),
          ],
        ),
      ],
    ),
  );
}

Widget authHeader({textt, onTapp}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      GestureDetector(
        onTap: onTapp ??
            () {
              Get.offAllNamed(AppRoutes.chooseRole);
            },
        child: Icon(
          color: Colors.white,
          Icons.arrow_back_ios,
          size: font_18,
        ),
      ).marginOnly(left: margin_15),
      Spacer(),
      TextView(
        text: textt,
        textStyle: textStyleBodyLarge().copyWith(
          fontWeight: FontWeight.w600,
          fontSize: font_24,
          fontFamily: FontFamily.publicSans,
          color: Colors.white,
        ),
      ).marginOnly(right: margin_45),
      Spacer(),
    ],
  ).marginOnly(top: margin_30);
}

loadingWidget() => Center(
        child: CircularProgressIndicator(
      color: colorAppColor,
      backgroundColor: Colors.white,
    ));

utcToLocalReviewsDate(var date) {
  DateTime dateTime = DateFormat("yyyy-MM-dd hh:mm:ss").parse(date, true).toLocal();
  var df = DateFormat('dd MMMM yyyy').format(dateTime);
  return df;
}

utcToLocalReviewsTime(var date) {
  DateTime dateTime = DateFormat("yyyy-MM-dd hh:mm:ss").parse(date, true).toLocal();
  var df = DateFormat('hh:mm:ss a').format(dateTime);
  return df;
}
utcToLocalTime(var date) {
  DateTime dateTime = DateFormat("yyyy-MM-dd hh:mm:ss").parse(date, true).toLocal();
  var df = DateFormat('hh:mm:ss').format(dateTime);
  return df;
}

utcToLocalReviewsDateTime(var date) {
  DateTime dateTime = DateFormat("yyyy-MM-dd hh:mm:ss").parse(date, true).toLocal();
  var df = DateFormat('dd MMMM yyyy hh:mm:ss a').format(dateTime);
  return df;
}

utcToLocalLatestNewsDate(var date) {
  DateTime dateTime = DateFormat("yyyy-MM-dd hh:mm:ss").parse(date, true).toLocal();
  var df = DateFormat('EEEE, dd MMM yyyy').format(dateTime);
  return df;
}

utcToLocalyesLatestNewsDate(var date) {
  DateTime dateTime = DateFormat("yyyy-MM-dd hh:mm:ss").parse(date, true).toLocal();
  var df = DateFormat('dd MMM yyyy,').format(dateTime);
  return df;
}

utCtoGMT(var dates) {
  var date = DateFormat("yyyy-MM-dd").format(DateTime.parse(dates).toUtc());
  return date;
}

var selectedFormattedDate = DateFormat("yyyy-MM-dd").format(DateTime.now());

timeNow(var date) {
  DateTime dateTime = DateFormat("yyyy-MM-dd hh:mm:ss").parse(date, true).toLocal();
  var df = TimeAgo.timeAgoSinceDate(dateTime.toString());
  return df;
}

extension StringExtensions on String {
  String capitalized() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}

convertTimeToLocal({dateString, dateFormat}) {
  if (dateString != null && dateString != "") {
    var strToDateTime = DateTime.parse('${dateString}Z');
    final convertLocal = strToDateTime.toLocal();
    DateFormat newFormat = DateFormat(dateFormat ?? "MM.dd.yyyy");
    return newFormat.format(convertLocal);
  }
}

String formatTime(Duration duration) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final hours = twoDigits(duration.inHours);
  final minutes = twoDigits(duration.inMinutes.remainder(60));
  final seconds = twoDigits(duration.inSeconds.remainder(60));

  return [
    if (duration.inHours > 0) hours,
    minutes,
    seconds,
  ].join(':');
}

Widget getInkWell({child, onTap}) {
  return GestureDetector(
    onTap: onTap ?? () {},
    child: child,
  );
}

Widget launchCopyRightsUrl(){
  return         GestureDetector(
    onTap: (){
      //launchURL();
    },
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '©',
          style: TextStyle(fontSize: 22, color: Colors.black),
        ),

        Text(
          ' Platform you FZC',
          style: TextStyle(fontSize: 16, color: Colors.black),
        ),
      ],
    ).paddingOnly(bottom: 10,right: 20,left: 20),
  );
}
launchURL() async {
  String urlString = 'https://www.protectmywork.com/search_registered_work.php?share=27905270325S01567e4f3e7d31f60.88673383';

  try {
    if (await canLaunch(urlString)) {
      await launch(urlString);
    } else {

      print('Could not launch URL');

    }
  } catch (e) {
    print('Error launching URL: $e');

  }
}

utcToLocalLatest(var date, var format) {
  DateTime dateTime = DateFormat("yyyy-MM-dd HH:mm:ss").parse(date.toString(), true).toLocal();
  var df = DateFormat(format).format(dateTime);
  return df;
}

Widget noDataToShow({inputText, color, fontSize}) {
  return Center(
    child: TextView(
      text: inputText ?? keyNoData.tr,
      textStyle: textStyleBody1().copyWith(color: color ?? appColor, fontSize: fontSize ?? font_14),
    ),
  );
}

Future<bool> onWillPop() {
  debugPrint(backPressCounter.toString());
  if (backPressCounter < 1) {
    showInSnackBar(message: keyPressToExitApp.tr);
    backPressCounter++;
    Future.delayed(Duration(milliseconds: 1500), () {
      backPressCounter--;
    });
    return Future.value(false);
  } else {
    if (GetPlatform.isAndroid) {
      SystemNavigator.pop();
    }
    return Future.value(true);
  }
}

countWords({required string}) {
  final List l = string.split(' ');
  return l.length;
}

Future<MultipartFile?> convertToMultipart(String image) async {
  MultipartFile? multipartImage;
  if (image != null && image != "" && !image.contains("http")) {
    multipartImage = await MultipartFile.fromFile(image, filename: image.split("/").toString());
  }
  return multipartImage;
}

Future<List<MultipartFile>?> convertListToMultipart(List<String>? imageList) async {
  List<MultipartFile> multiPartList = [];
  if (imageList!.isNotEmpty) {
    for (int i = 0; i < imageList.length; i++) {
      if (!imageList[i].contains("http")) {
        multiPartList.add(
          await MultipartFile.fromFile(imageList[i], filename: imageList[i].split("/").last.toString()),
        );
      }
    }
  }
  return multiPartList;
}

bottomSheetWidget({builder, icon, Function()? onTap, bool? buttonVisible}) {
  showModalBottomSheet<void>(
      isScrollControlled: true,
      isDismissible: false,
      barrierColor: Colors.black54,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      context: Get.context!,
      builder: (BuildContext context) {
        return SingleChildScrollView(
          child: Column(
            children: [
              buttonVisible != null
                  ? emptySizeBox()
                  : InkWell(
                      onTap: onTap,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: icon,
                      ).marginOnly(right: 10, bottom: 10)),
              SizedBox(
                height: height_5,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(radius_30), topRight: Radius.circular(radius_30)),
                  color: Colors.white,
                ),
                child: builder,
              ),
            ],
          ),
        );
      });
}

calendarWidget(
    {void Function(DateRangePickerSelectionChangedArgs)? onSelectionChanged, Widget Function(BuildContext, DateRangePickerCellDetails)? cellBuilder, PickerDateRange? value}) {
  return Container(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 20.0,
        ),
      ],
    ),
    child: Center(
      child: SfDateRangePicker(
        headerHeight: height_70,
        view: DateRangePickerView.month,
        selectionMode: DateRangePickerSelectionMode.range,
        monthCellStyle: DateRangePickerMonthCellStyle(
          textStyle: TextStyle(
            color: Colors.black,
          ),
        ),
        selectionTextStyle: TextStyle(
          color: Colors.white,
        ),
        startRangeSelectionColor: colorAppColors,
        endRangeSelectionColor: colorAppColors,
        rangeSelectionColor: textFieldBgClr,
        cellBuilder: cellBuilder,
        todayHighlightColor: Colors.black,
        rangeTextStyle: TextStyle(
          color: Colors.black,
          fontSize: font_15,
        ),
        headerStyle: DateRangePickerHeaderStyle(
          backgroundColor: colorAppColors,
          textAlign: TextAlign.center,
          textStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: font_25),
        ),
        backgroundColor: Colors.white,
        selectionShape: DateRangePickerSelectionShape.rectangle,
        onSelectionChanged: onSelectionChanged,
        initialSelectedRange: value /* PickerDateRange(DateTime.now().subtract(const Duration(days: 4)), DateTime.now().add(const Duration(days: 3)))*/,
      ),
    ),
  );
}

String formatDuration(int minutes) {
  print("minutesminutes :${minutes}");
  if (minutes < 60) {
    print("sdshdjks");
    return '$minutes mins';
  } else {
    print("kdjhcjks");
    final hrs = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) {
      print("skjhcjkdh");
      return '$hrs hr';
    } else {
      print("sjbsdc");
      return '$hrs hr $mins mins';
    }
  }
}

void showInSnackBar({required String message, time}) {
  scaffoldMessengerState.currentState?.activate();
  if (Get.isSnackbarOpen == true) Get.closeAllSnackbars();
  Get.snackbar(keyAppName.tr, message,
      barBlur: radius_50,
      backgroundColor: colorAppColors,
      snackPosition: SnackPosition.BOTTOM,
      colorText: Colors.white,
      duration: Duration(milliseconds: time?? 1500),
      margin: EdgeInsets.symmetric(horizontal: margin_10, vertical: margin_20));
}

/*
calendarView() {
  return Container(
    height: height_300,
    decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 2,
            offset: Offset(
              1,
              1,
            ),
          ),
          BoxShadow(
            color: Colors.black12,
            blurRadius: 2,
            offset: Offset(
              1,
              1,
            ),
          ),
        ],
        borderRadius: BorderRadius.circular(10)),
    child: SfCalendar(
      dataSource: MeetingDataSource(
        _getDataSource(),
      ),
      controllers: _calendarController,
      cellBorderColor: Colors.transparent,
      initialSelectedDate: DateTime.now(),
      todayHighlightColor: colorAppColors,
      minDate: DateTime(2019, 10, 10, 9, 0, 0),
      headerStyle: CalendarHeaderStyle(
          textAlign: TextAlign.center,
          backgroundColor: colorAppColors,
          textStyle: TextStyle(fontSize: 25, fontStyle: FontStyle.normal, letterSpacing: 5, color: Colors.white, fontWeight: FontWeight.w500)),
      viewHeaderStyle: ViewHeaderStyle(
        backgroundColor: textFieldBgClr,
        dayTextStyle: TextStyle(
          color: colorAppColors,
          fontSize: 20,
        ),
        dateTextStyle: TextStyle(
          color: colorAppColors,
          fontSize: 25,
        ),
      ),
      view: CalendarView.month,
      monthViewSettings: const MonthViewSettings(
        appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
      ),
    ),
  ).paddingAll(10);
}

final CalendarController _calendarController = CalendarController();
*/

/*
List<Meeting> _getDataSource() {
  final List<Meeting> meetings = <Meeting>[];
  final DateTime today = DateTime.now();
  final DateTime startTime = DateTime(today.year, today.month, today.day, 9, 0, 0);
  final DateTime endTime = startTime.add(const Duration(hours: 2));
  meetings.add(Meeting('Conference', startTime, endTime, const Color(0xFF0F8644), false));
  return meetings;
}

class MeetingDataSource extends CalendarDataSource {
  MeetingDataSource(List<Meeting> source) {
    appointments = source;
  }

  @override
  DateTime getStartTime(int index) {
    return appointments![index].from;
  }

  @override
  DateTime getEndTime(int index) {
    return appointments![index].to;
  }

  @override
  String getSubject(int index) {
    return appointments![index].eventName;
  }

  @override
  Color getColor(int index) {
    return appointments![index].background;
  }

  @override
  bool isAllDay(int index) {
    return appointments![index].isAllDay;
  }
}

class Meeting {
  Meeting(this.eventName, this.from, this.to, this.background, this.isAllDay);

  String eventName;
  DateTime from;
  DateTime to;
  Color background;
  bool isAllDay;
}
*/

Future<ChooseRoleModel> getUserRole() async {
  PreferenceManger preferenceManger = Get.find<PreferenceManger>();
  ChooseRoleModel selectedUserRole = ChooseRoleModel();
  await preferenceManger.getRole().then((value) {
    try {
      selectedUserRole = value as ChooseRoleModel;
    } catch (e) {
      selectedUserRole = ChooseRoleModel.fromJson(value);
    }
  });
  return selectedUserRole;
}

Widget titleAndSeeAllWidget({title, seeAllOnTap, showSeeAll = true}) => Row(
      children: [
        TextView(
          text: "${title ?? ""}",
          textStyle: textStyleTitle().copyWith(fontFamily: FontFamily.publicSans, fontWeight: FontWeight.bold, fontSize: font_17, color: appColor),
        ),
        Spacer(),
        if (showSeeAll)
          GestureDetector(
            onTap: seeAllOnTap,
            child: TextView(
              text: "${keySeeAll.tr}",
              textStyle: textStyleTitle().copyWith(
                color: colorGreen,
                fontFamily: FontFamily.publicSans,
              ),
            ),
          ),
      ],
    ).marginSymmetric(vertical: margin_10);

Widget titleTxt({required title, verticalMargin, txtColor}) => TextView(
      textAlign: TextAlign.start,
      text: "$title",
      textStyle: textStyleTitle().copyWith(
        fontFamily: FontFamily.publicSans,
        color: txtColor ?? appColor,
        fontWeight: FontWeight.w600,
        fontSize: font_16,
      ),
    ).paddingSymmetric(vertical: verticalMargin ?? margin_10);

Widget textFieldTitle(tvHeading, {fontSize, fontWeight, color, textAlign}) => TextView(
      text: tvHeading ?? '',
      textAlign: textAlign ?? TextAlign.center,
      textStyle: textStyleBodyLarge().copyWith(
        fontWeight: fontWeight ?? FontWeight.w500,
        fontSize: fontSize ?? font_14,
        color: color ?? Colors.white,
        fontFamily: FontFamily.publicSans,
      ),
    );

Widget commonListTitle2({
  required leadingImg,
  imgHeight,
  title,
  subtitle,
  shift,
  textClr,
  Widget? trailingWidget,
}) =>
    Container(
      decoration: BoxDecoration(border: Border.all(color: colorGrey), borderRadius: BorderRadius.circular(radius_15), color: Colors.transparent),
      child: Stack(
        children: [
          NetworkImageWidget(
            imageurl: leadingImg,
            imageWidth: imgHeight ?? height_190,
            imageHeight: imgHeight ?? height_190,
            imageFitType: BoxFit.cover,
            radiusAll: radius_15,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextView(
                      text: "${title ?? ""}",
                      textAlign: TextAlign.start,
                      maxLine: 1,
                      textStyle: textStyleTitle().copyWith(
                        fontFamily: FontFamily.publicSans,
                        fontSize: font_15,
                        fontWeight: FontWeight.bold,
                        color: textClr ?? colorWhite,
                      ),
                    ),
                    if (shift != null)
                      TextView(
                        text: "${shift ?? ""}",
                        textStyle: textStyleTitle().copyWith(
                          fontFamily: FontFamily.publicSans,
                          fontSize: font_15,
                          fontWeight: FontWeight.bold,
                          color: textClr ?? Colors.white,
                        ),
                      ),
                  ],
                ),
                TextView(
                  text: "${subtitle ?? ""}",
                  textStyle: textStyleTitle().copyWith(
                    fontFamily: FontFamily.publicSans,
                    fontSize: font_12,
                    color: textClr ?? colorWhite,
                  ),
                ),
                trailingWidget ??
                    Icon(
                      Icons.navigate_next,
                      color: Colors.black,
                    ),
              ],
            ).marginSymmetric(horizontal: margin_10),
          ),
          /*trailingWidget ??
              Icon(
                Icons.navigate_next,
                color: Colors.black,
              ),*/
        ],
      ),
    );

Widget commonListTitle({required leadingImg, imgHeight, title, subtitle, shift, textClr, idClr, Widget? trailingWidget}) => Row(
      children: [
        NetworkImageWidget(
          imageurl: leadingImg,
          imageWidth: imgHeight ?? height_50,
          imageHeight: imgHeight ?? height_50,
          imageFitType: BoxFit.contain,
          radiusAll: radius_10,
        ),
        SizedBox(
          width: width_10,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                  text: "${title ?? ""}",
                  textAlign: TextAlign.start,
                  maxLine: 1,
                  textStyle: textStyleTitle().copyWith(fontFamily: FontFamily.publicSans, fontSize: font_15, fontWeight: FontWeight.bold, color: textClr ?? Colors.black)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextView(
                    text: "${subtitle ?? ""}",
                    textStyle: textStyleTitle().copyWith(
                      fontFamily: FontFamily.publicSans,
                      fontSize: font_12,
                      color: idClr ?? Colors.black,
                    ),
                  ),
                ],
              ),

              ///clock
              if (shift != null)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextView(
                      text: "${shift ?? ""}",
                      textStyle: textStyleTitle().copyWith(
                        fontFamily: FontFamily.publicSans,
                        fontSize: font_12,
                        color: idClr ?? Colors.black,
                      ),
                    ),
                  ],
                )
            ],
          ),
        ),
        trailingWidget ??
            Icon(
              Icons.navigate_next,
              color: Colors.black,
            ),
      ],
    );

dayWithId({required int dayId}) {
  switch (dayId) {
    case 1:
      return 'Mon';
    case 2:
      return "Tue";
    case 3:
      return "Wed";
    case 4:
      return "Thu";
    case 5:
      return "Fri";
    case 6:
      return "Sat";
    case 7:
      return "Sun";
    default:
      return "";
  }
}

getDayIdWithDayName({required String day}) {
  switch (day) {
    case "Monday":
      return 1;
    case "Tuesday":
      return 2;
    case "Wednesday":
      return 3;
    case "Thursday":
      return 4;
    case "Friday":
      return 5;
    case "Saturday":
      return 6;
    case "Sunday":
      return 7;
  }
}

statusTxt({int? stateId}) {
  switch (stateId) {
    case STATE_INPROGRESS:
      return 'In Progress';
    case STATE_COMPLETED:
      return "Completed";
    case STATE_REJECTED:
      return "Cancelled";
    case STATE_ACCEPTED:
      return "Scheduled";
    case STATE_PENDING:
      return "Pending";
    case STATE_RESCHEDULED:
      return "Rescheduled";
    case STATE_CANCELLED:
      return "Cancelled";
    default:
      return "Missed";
  }
}

statusCurrencySymbol({String? currency}) {
  print("currency $currency");
  switch (currency) {
    case 'EUR':
      return CURRENCY_SYMBOL_EUR;
    case 'USD':
      return CURRENCY_SYMBOL_USD;
    case 'POUND':
      return CURRENCY_SYMBOL_POUND;
    case 'GBP':
      return CURRENCY_SYMBOL_POUND;
    default:
      return CURRENCY_SYMBOL_AED;
  }
}

statusTextColor({int? stateId}) {
  switch (stateId) {
    case STATE_INPROGRESS:
      return upcomingClr;
    case STATE_COMPLETED:
      return colorGreen;
    case STATE_REJECTED:
      return redColor;
    case STATE_ACCEPTED:
      return Color(0xffFF5900);
    case STATE_PENDING:
      return Color(0xffFF5900);
    case STATE_RESCHEDULED:
      return Color(0xffD6A73B);
    default:
      return Color(0xffF3287A);
  }
}

getGender({required int id}) {
  switch (id) {
    case 1:
      return "Male";
    case 2:
      return "Female";
    case 3:
      return "Other";
  }
}

String getShift(DateTime dateTime) {
  int hour = dateTime.hour;

  if (hour >= 6 && hour < 12) {
    return "Morning";
  } else if (hour >= 12 && hour < 17) {
    return "Afternoon";
  } else {
    return "Evening";
  }
}


bool checkGreaterTime(String time1, String time2) {
  DateFormat dateFormat = DateFormat("hh:mm a");
  DateTime dateTime1 = dateFormat.parse(time1);
  DateTime dateTime2 = dateFormat.parse(time2);

  if (dateTime1.isAfter(dateTime2)) {
    return false;
  } else if (dateTime2.isAfter(dateTime1)) {
    return true;
    print("Time 2 is greater: $time2");
  } else {
    return false;
    print("Times are equal");
  }
}

InputDecoration dropDownDecoration() => InputDecoration(
    errorStyle: textStyleBody1().copyWith(color: Colors.red.shade300, fontSize: font_10),
    contentPadding: EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_12),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ));

int calculateTimeDifferenceInMinutes(String time1, String time2) {
  DateFormat dateFormat = DateFormat("hh:mm a");
  DateTime dateTime1 = dateFormat.parse(time1);
  DateTime dateTime2 = dateFormat.parse(time2);
  Duration duration = dateTime2.difference(dateTime1);
  return duration.inMinutes;
}

int calculateAge(String dateOfBirth) {
  DateTime birthDate = DateTime.parse(dateOfBirth);

  DateTime currentDate = DateTime.now();

  int years = currentDate.year - birthDate.year;

  if (currentDate.month < birthDate.month || (currentDate.month == birthDate.month && currentDate.day < birthDate.day)) {
    years--;
  }

  return years;
}

reuseAbleDropDown({RxList<String>? items, RxString? selectedValue,Color dropDownColor = appColor}) {
  return ButtonTheme(
    splashColor: Colors.transparent,
    alignedDropdown: true,
    child: SizedBox(
      width: Get.width,
      child: DropdownButtonHideUnderline(
        child: Obx(
              () => DropdownButton2<String>(
            isExpanded: true,
            iconStyleData: IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down,color: colorAppColors2, size: height_25).marginOnly(right: 5),
            ),
            style: textStyleSubTitle2().copyWith(color: Colors.black, fontSize: font_18),
            dropdownStyleData: DropdownStyleData(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(radius_10),
              ),
            ),
            hint: Text(
              'Select Currency'.tr,
              style: textStyleBody1().copyWith(
                fontSize: font_14,
                fontFamily: 'EncodeSans',
                color: Colors.black,
                fontWeight: FontWeight.normal,
              ),
            ),
            items: items?.map((String item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                item ,
                style: Theme.of(Get.context!).textTheme.bodyMedium!.copyWith(
                  fontSize: font_13,
                  fontWeight: FontWeight.normal,
                  color: dropDownColor,
                ),
              ),
            )).toList(),
            value: selectedValue?.value.isEmpty ?? true ? null : selectedValue?.value,
            onChanged: (String? value) {
              selectedValue?.value = value ?? "";
            },
            buttonStyleData: ButtonStyleData(
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(radius_8),
              ),
              padding: EdgeInsets.symmetric(horizontal: margin_0, vertical: margin_0),
            ),
          ),
        ),
      ),
    ),
  ).paddingOnly(bottom: margin_15);
}

String formatSlotTime(DateTime dateTime) {
  return DateFormat.jm().format(dateTime.toLocal());
}

Widget ratingsView({rating}) {
  return Stack(
    children: [
      AssetImageWidget(
        imageUrl: iconsIcStar1,
        imageHeight: height_17,
        imageWidth: height_17,
        color: starColor,
      ),
      RatingBar.builder(
        initialRating: double.parse(rating.toString()) / 5,
        minRating: 0,
        direction: Axis.horizontal,
        itemSize: margin_16,
        unratedColor: Colors.white,
        itemCount: 1,
        allowHalfRating: true,
        ignoreGestures: true,
        updateOnDrag: false,
        itemBuilder: (context, _) => AssetImageWidget(
          imageUrl: iconsIcStar1,
          color: starColor,
        ).paddingOnly(left: margin_18, bottom: margin_18),
        onRatingUpdate: (rating) {},
      ).paddingOnly(top: margin_3, bottom: margin_4),
    ],
  );
}
