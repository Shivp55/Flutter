/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import '../../../export.dart';

toast(message, {int seconds = 1}) => Get.snackbar(
      keyAppName.tr,
      '$message',
      borderRadius: 6.0,
      animationDuration: Duration(seconds: seconds),
      backgroundColor: colorAppColors,
      margin: EdgeInsets.symmetric(horizontal: margin_10),
      colorText: Colors.white,
    );
