/*
 * @copyright : ToXSL Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of ToXSL Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/app/service_provider_app/services/models/service_type_list_res_model.dart';

import '../../../export.dart';

class DropDownWidget extends StatelessWidget {
  final String? hint;
  final String? tvHeading;
  final FocusNode? focusNode;
  final ServiceTypeList? itemSelected;
  final List<DropdownMenuItem<ServiceTypeList>>? dropdownMenuItems;
  final String? Function(ServiceTypeList?)? validate;
  final Color? color;
  final Color? containerClr;
  final EdgeInsets? contentPadding;
  final Color? borderSide;
  final double? radius;
  final icon;
  final onTap;
  final padding;
  final Function(ServiceTypeList?)? onChanged;
  final RxBool isFocused = false.obs;

  DropDownWidget({
    Key? key,
    this.hint,
    this.tvHeading,
    this.focusNode,
    this.itemSelected,
    this.onTap,
    this.dropdownMenuItems,
    this.validate,
    this.radius,
    this.contentPadding,
    this.color,
    this.icon,
    this.onChanged,
    this.borderSide,
    this.containerClr,
    this.padding,
  }) {
    isFocused.value = focusNode?.hasFocus == true;
    focusNode?.addListener(() {
      isFocused.value = focusNode?.hasFocus == true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        tvHeading == ''
            ? SizedBox()
            : Row(
                mainAxisAlignment: MainAxisAlignment.start, // Align items horizontally, modify as needed
                crossAxisAlignment: CrossAxisAlignment.center, // Align vertically, modify as needed
                children: [
                  textFieldTitle(tvHeading ?? "", color: appColor),
                  TextView(
                    text: '*',
                    textAlign: TextAlign.center,
                    textStyle: textStyleBodyLarge().copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: font_14,
                      color: Colors.red,
                    ),
                  ),
                ],
              ).paddingOnly(bottom: margin_6),
        ButtonTheme(
          alignedDropdown: true,
          child: Container(
            // decoration: BoxDecoration(color: containerClr ?? colorGrey, borderRadius: BorderRadius.circular(radius ?? radius_10)),
            child: Theme(
              data: ThemeData(canvasColor: colorGrey),
              child: DropdownButtonFormField(
                onTap: onTap ?? () {},
                borderRadius: BorderRadius.circular(radius ?? radius_10),
                padding: padding ?? null,
                focusNode: focusNode,
                validator: validate,
                isDense: true,
                dropdownColor: colorGrey,
                decoration: dropDownDecoration(
                  contentPadding: contentPadding,
                ),
                style: Theme.of(Get.context!).textTheme.headlineLarge!.copyWith(
                      fontSize: font_16,
                      fontWeight: FontWeight.w500,
                      color: appColor,
                      fontFamily: 'PublicSans',
                    ),
                hint: TextView(
                  text: hint ?? "Select Item",
                  textStyle: textStyleBodyLarge().copyWith(color: appColor),
                ),
                isExpanded: true,
                icon: icon ??
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: colorAppColors,
                      size: height_25,
                    ),
                iconSize: margin_18,
                iconEnabledColor: color ?? Colors.grey,
                value: itemSelected,
                items: dropdownMenuItems,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                menuMaxHeight: Get.height * 0.5,
                onChanged: onChanged,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

InputDecoration dropDownDecoration({contentPadding}) => InputDecoration(
    errorStyle: textStyleBody1().copyWith(color: Colors.red.shade300, fontSize: font_10),
    contentPadding: contentPadding ?? EdgeInsets.symmetric(vertical: margin_15, horizontal: margin_12),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade600),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade600),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade600),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade600),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade600),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius_7),
      borderSide: BorderSide(color: Colors.grey.shade600),
    ));
