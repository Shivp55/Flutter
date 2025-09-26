import 'package:platform20/export.dart';

class CategoryViewWidget extends StatelessWidget {
  final onTap;
  CategoryDataModel? categoryDataModel;

  CategoryViewWidget({this.categoryDataModel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: onTap ?? () {},
      child: SizedBox(
          height: height_120,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              NetworkImageWidget(
                radiusAll: radius_100,
                imageurl: categoryDataModel?.serviceImage ?? "",
                imageHeight: height_30,
                imageWidth: width_30,
              ).marginAll(margin_10),
              SizedBox(
                width: width_70,
                child: TextView(
                    maxLine: 2,
                    text: categoryDataModel?.title ?? '',
                    textStyle: textStyleBodyMedium().copyWith(
                        color: Colors.white,
                        fontSize: font_13,
                        fontWeight: FontWeight.w500)),
              ).marginOnly(top: margin_2)
            ],
          )),
    );
  }
}
