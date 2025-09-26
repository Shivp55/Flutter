import '../../../export.dart';

class NewAppBar extends StatelessWidget {
  final String? appBarTitleText;
  final actionWidget;
  final bottomPadding;
  final Color? bgColor;
  final appBarTitleWidget;
  final leadingIcon;
  final topMargin;
  final bool? isDrawerIcon;
  final bool? isBackIcon;
  final bool? centerTitle;
  final bool? iconWhite;
  final systemOverlayStyle;
  final void Function()? onTap;

  NewAppBar({
    Key? key,
    this.appBarTitleText,
    this.onTap,
    this.actionWidget,
    this.bottomPadding,
    this.topMargin,
    this.isDrawerIcon = false,
    this.appBarTitleWidget,
    this.systemOverlayStyle,
    this.leadingIcon,
    this.isBackIcon = true,
    this.centerTitle = false,
    this.bgColor,
    this.iconWhite = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: InkWell(
            splashColor: Colors.transparent,
            child: isBackIcon == false
                ? emptySizeBox()
                : isDrawerIcon == false
                ? Icon(
              Icons.arrow_back_ios,
              size: height_20,
              color: appColor,
            ).paddingOnly(top: 0, left: margin_15)
                : AssetImageWidget(
              imageHeight: height_45,
              imageWidth: height_45,
              imageUrl: iconMenu,
            ).paddingOnly(left: margin_10),
            onTap: onTap ??
                    () {
                  Get.back(result: true);
                },
          ),
        ),
        appBarTitleWidget != null
            ? Expanded(child: appBarTitleWidget)
            : (appBarTitleText != "" || appBarTitleText != null
                ? Expanded(
                    child: Center(
                      child: TextView(
                        text: appBarTitleText ?? "",
                        textStyle: TextStyle(
                            fontFamily: FontFamily.publicSans,
                            fontSize: font_18,
                            fontWeight: FontWeight.w600,
                            color: appColor),
                      ),
                    ),
                  )
                : SizedBox(
                    height: 0,
                    width: 0,
                  )),
        actionWidget!=null?actionWidget:isBackIcon == false ?emptySizeBox() :Icon(Icons.arrow_back,color: Colors.transparent,).marginOnly(right: margin_10)
      ],
    ).paddingOnly(
        bottom: margin_10,
        top: topMargin ?? Platform.isAndroid ? margin_50 : margin_60,
        left: margin_0,
        right: margin_0);
  }
}
