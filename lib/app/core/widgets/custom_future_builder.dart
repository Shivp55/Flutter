/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/export.dart';

class CustomFutureBuilder extends StatelessWidget {
  const CustomFutureBuilder({Key? key, this.future, required this.responseModel, required this.widget}) : super(key: key);
  final Future? future;
  final responseModel;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: future,
      builder: (context, result) {
        log.e(result);

        switch (result.connectionState) {
          case ConnectionState.waiting:
            return Center(
              child: CircularProgressIndicator(),
            );
          case ConnectionState.active:
            return Container();
          case ConnectionState.done:
            {
              if (result.hasData) {
                return responseModel?.list != null && responseModel?.list?.length != 0
                    ? widget
                    : Center(
                        child: Container(
                        margin: EdgeInsets.only(top: 40.0, bottom: 40.0),
                        child: Text('No Data Found'.tr,
                            style: textStyleBody2().copyWith(
                            fontFamily: 'PublicSans',
                            fontWeight: FontWeight.w400,
                            fontSize: font_16,
                            color: Colors.white)),
                      ));
              } else {
                return Center(
                    child: Container(
                  margin: EdgeInsets.only(top: 40.0, bottom: 40.0),
                  child: Text('No Data Found'.tr,
                      style: textStyleBody2().copyWith(
                      fontFamily: 'PublicSans',
                      fontWeight: FontWeight.w400,
                      fontSize: font_16,
                      color: Colors.white)),
                ));
              }
            }
          case ConnectionState.none:
            return Container();
          default:
            return Container();
        }
      },
    );
  }
}
