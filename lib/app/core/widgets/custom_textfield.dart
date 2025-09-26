/*
 * @copyright : Toxsl Technologies Pvt. Ltd. < www.toxsl.com >
 * @author     : Shiv Charan Panjeta < shiv@toxsl.com >
 * All Rights Reserved.
 * Proprietary and confidential :  All information contained herein is, and remains
 * the property of Toxsl Technologies Pvt. Ltd. and its partners.
 * Unauthorized copying of this file, via any medium is strictly prohibited.
 */

import 'package:platform20/export.dart';

class TextFieldWidget extends StatelessWidget {
  final String? hint;
  final String? labelText;
  final String? tvHeading;
  final tvHeadingStyle;
  final tvHeadingFont;
  final tvHeadingFontWeight;
  final double? height;
  final double? width;
  final double? radius;
  final double? font;
  final Color? color;
  final Color? courserColor;
  final validate;
  final showStar;
  final hintStyle;
  final headingColors;
  final Color? styleColor;
  final EdgeInsets? contentPadding;
  final TextInputType? inputType;
  final TextEditingController? textController;
  final FocusNode? focusNode;
  final Function(String value)? onFieldSubmitted;
  final Function()? onTap;
  final TextInputAction? inputAction;
  final bool? hideBorder;
  final Widget? suffixIcon;
  final Widget? prefixIcon, prefix;
  final int? maxline;
  final decoration;
  final int? minLine;
  final int? maxLength;
  final TextCapitalization? textCapitalization;
  final bool readOnly;
  final bool? shadow;
  final bool? obscureText;
  final bool? isOutined;
  final Function(String value)? onChange;
  final inputFormatter;
  final errorColor;
  final prefixIconConstraints;

  const TextFieldWidget({
    this.hint,
    this.labelText,
    this.tvHeading,
    this.tvHeadingStyle,
    this.font,
    this.headingColors,
    this.tvHeadingFontWeight,
    this.inputType,
    this.textController,
    this.hintStyle,
    this.styleColor,
    this.textCapitalization,
    this.tvHeadingFont,
    this.courserColor,
    this.prefix,
    this.validate,
    this.onChange,
    this.decoration,
    this.radius,
    this.focusNode,
    this.readOnly = false,
    this.showStar = false,
    this.shadow = true,
    this.onFieldSubmitted,
    this.inputAction,
    this.height,
    this.width,
    this.contentPadding,
    this.isOutined = false,
    this.maxline = 1,
    this.minLine = 1,
    this.maxLength,
    this.color,
    this.hideBorder = false,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText,
    this.onTap,
    this.inputFormatter,
    this.errorColor,
    this.prefixIconConstraints,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        tvHeading == '' || tvHeading == null
            ? SizedBox()
            : Row(children: [
                textFieldTitle(
                  tvHeading ?? '',
                  fontSize: tvHeadingFont,
                  textAlign: TextAlign.start,
                  fontWeight: tvHeadingFontWeight,
                  color: headingColors ?? Colors.white,
                ),
                showStar == false
                    ? SizedBox()
                    : TextView(
                        text: '*',
                        textAlign: TextAlign.center,
                        textStyle: textStyleBodyLarge().copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: font_14,
                          fontFamily: FontFamily.publicSans,
                          color: Colors.red,
                        ),
                      ),
              ]).paddingOnly(bottom: margin_5),
        TextFormField(
            readOnly: readOnly,
            textCapitalization: textCapitalization ?? TextCapitalization.none,
            onTap: onTap,
            obscureText: obscureText ?? false,
            controller: textController,
            focusNode: focusNode,
            keyboardType: inputType,
            maxLength: maxLength,
            onChanged: onChange,
            cursorColor: courserColor ?? colorAppColors2,
            inputFormatters: inputFormatter ??
                [
                  FilteringTextInputFormatter(RegExp('(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])'), allow: false),
                ],
            autovalidateMode: AutovalidateMode.onUserInteraction,
            maxLines: maxline,
            minLines: minLine,
            textInputAction: inputAction,
            onFieldSubmitted: onFieldSubmitted,
            validator: validate,
            style: Theme.of(Get.context!)
                .textTheme
                .headlineLarge!
                .copyWith(fontFamily: FontFamily.publicSans, fontSize: font ?? font_14, fontWeight: FontWeight.w500, color: styleColor ?? Colors.white),
            decoration: inputDecoration()),
      ],
    );
  }

  inputDecoration() => InputDecoration(
      counterText: "",
      errorMaxLines: 3,
      prefix: prefix,
      errorStyle: Theme.of(Get.context!).textTheme.bodyLarge!.copyWith(fontSize: font_10, fontWeight: FontWeight.w400, color: errorColor ?? Colors.red),
      isDense: true,
      filled: true,
      contentPadding: contentPadding ?? EdgeInsets.all(margin_16),
      prefixIcon: prefixIcon,
     // prefixIconConstraints: prefixIconConstraints ?? null,
      suffixIcon: isOutined == true ? null : suffixIcon,
      hintText: hint,
      hintStyle: hintStyle ??
          textStyleBody1().copyWith(
            fontSize: font_14,
            fontFamily: FontFamily.publicSans,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
      labelText: labelText,
      fillColor: color ?? Colors.transparent,
      border: decoration ??
          DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? margin_10),
                borderSide: hideBorder == false ? BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1) : BorderSide.none),
            shadow: BoxShadow(
              color: shadow == true ? Colors.transparent : Colors.grey.shade500,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
      focusedErrorBorder: decoration ??
          DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? margin_10),
                borderSide: hideBorder == false ? BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1) : BorderSide.none),
            shadow: BoxShadow(
              color: shadow == true ? Colors.transparent : Colors.grey.shade500,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
      errorBorder: decoration ??
          DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? margin_10),
                borderSide: hideBorder == false ? BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1) : BorderSide.none),
            shadow: BoxShadow(
              color: shadow == true ? Colors.transparent : Colors.grey.shade500,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
      focusedBorder: decoration ??
          DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? margin_10),
                borderSide: hideBorder == false ? BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1) : BorderSide.none),
            shadow: BoxShadow(
              color: shadow == true ? Colors.transparent : Colors.grey.shade500,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ),
      enabledBorder: decoration ??
          DecoratedInputBorder(
            child: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? margin_10),
                borderSide: hideBorder == false ? BorderSide(color: Colors.grey.shade500, style: BorderStyle.solid, width: width_1) : BorderSide.none),
            shadow: BoxShadow(
              color: shadow == true ? Colors.transparent : Colors.grey.shade500,
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ));
}

class DecoratedInputBorder extends InputBorder {
  DecoratedInputBorder({
    required this.child,
    required this.shadow,
  }) : super(borderSide: child.borderSide);

  final InputBorder child;

  final BoxShadow? shadow;

  @override
  bool get isOutline => child.isOutline;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => child.getInnerPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => child.getOuterPath(rect, textDirection: textDirection);

  @override
  EdgeInsetsGeometry get dimensions => child.dimensions;

  @override
  InputBorder copyWith({BorderSide? borderSide, InputBorder? child, BoxShadow? shadow, bool? isOutline}) {
    return DecoratedInputBorder(
      child: (child ?? this.child).copyWith(borderSide: borderSide),
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  ShapeBorder scale(double t) {
    final scalledChild = child.scale(t);

    return DecoratedInputBorder(
      child: scalledChild is InputBorder ? scalledChild : child,
      shadow: BoxShadow.lerp(null, shadow, t),
    );
  }

  @override
  void paint(Canvas canvas, Rect rect, {double? gapStart, double gapExtent = 0.0, double gapPercentage = 0.0, TextDirection? textDirection}) {
    final clipPath = Path()
      ..addRect(const Rect.fromLTWH(-5000, -5000, 10000, 10000))
      ..addPath(getInnerPath(rect), Offset.zero)
      ..fillType = PathFillType.evenOdd;
    canvas.clipPath(clipPath);

    final Paint paint = shadow!.toPaint();
    final Rect bounds = rect.shift(shadow!.offset).inflate(shadow!.spreadRadius);

    canvas.drawPath(getOuterPath(bounds), paint);

    child.paint(canvas, rect, gapStart: gapStart, gapExtent: gapExtent, gapPercentage: gapPercentage, textDirection: textDirection);
  }

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) return false;
    return other is DecoratedInputBorder && other.borderSide == borderSide && other.child == child && other.shadow == shadow;
  }


}
