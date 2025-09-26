import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/service_provider_app/bank/controller/reports_controller.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../export.dart';

class ReportsScreen extends StatelessWidget {
  var controller = Get.put(ReportsController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReportsController>(builder: (controller) {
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
          child: Column(
            children: [
              NewAppBar(
                appBarTitleText: 'Reports & Analytics',
                isBackIcon: true,
                centerTitle: true,
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    totalRevenue(),
                    TextView(
                      text: 'Appointment History',
                      textAlign: TextAlign.start,
                      textStyle: TextStyle(
                        fontFamily: FontFamily.publicSans,
                        fontSize: font_16,
                        fontWeight: FontWeight.w600,
                        color: appColor,
                      ),
                    ),
                    SizedBox(
                      height: height_10,
                    ),
                    appointmentChart(),
                    SizedBox(
                      height: height_20,
                    ),
                    TextView(
                      text: 'Customer Interaction',
                      textAlign: TextAlign.start,
                      textStyle: TextStyle(
                        fontFamily: FontFamily.publicSans,
                        fontSize: font_16,
                        color: appColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: height_10,
                    ),
                    customerChart()
                  ],
                ).paddingSymmetric(horizontal: margin_20).marginOnly(bottom: margin_20),
              ),
            ],
          ),
        ),
      );
    });
  }

  totalRevenue() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: margin_35, horizontal: margin_20),
      margin: EdgeInsets.only(bottom: margin_20),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius_8), color: colorAppColors2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(text: keyTotalRevenue.tr, textStyle: ttextStyle(fontSize: font_16, color: Colors.white)),
          TextView(
            text: "${controller.currencySymbol}" + "${controller.totalRevenue ?? "0.0"}",
            textStyle: ttextStyle(fontSize: font_28, color: Colors.white),
          ),
        ],
      ),
    ).paddingOnly(top: margin_20);
  }

  appointmentChart() {
    return Container(
      padding: EdgeInsets.all(margin_10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(radius_10)),
      height: Get.height * .3,
      child: SfCartesianChart(
        backgroundColor: Colors.white,
        plotAreaBorderColor: Colors.transparent,
        borderColor: Colors.transparent,
        primaryXAxis: CategoryAxis(
          majorTickLines: MajorTickLines(width: 0),
          majorGridLines: MajorGridLines(width: 0),
        ),
        primaryYAxis: NumericAxis(
          borderColor: Colors.red,
          majorTickLines: MajorTickLines(width: 1),
          majorGridLines: MajorGridLines(width: 0),
        ),
        series: [
          ColumnSeries<RevenueData, String>(
            dataSource: controller.revenueData,
            xValueMapper: (RevenueData data, _) => data.monthName,
            yValueMapper: (RevenueData data, _) => data.amount,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius_3),
              topRight: Radius.circular(radius_3),
            ),
            color: Colors.red,
            dataLabelSettings: DataLabelSettings(isVisible: false),
          )

        ],
      ),
    );
  }

  customerChart() {
    return Container(
      padding: EdgeInsets.all(margin_10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(radius_10)),
      height: Get.height * .3,
      child: SfCartesianChart(
        backgroundColor: Colors.white,
        plotAreaBorderColor: Colors.transparent,
        borderColor: Colors.transparent,
        primaryXAxis: CategoryAxis(
          majorTickLines: MajorTickLines(width: 0),
          majorGridLines: MajorGridLines(width: 0),
        ),
        primaryYAxis: NumericAxis(
          borderColor: Colors.red,
          majorTickLines: MajorTickLines(width: 1),
          majorGridLines: MajorGridLines(width: 0),
        ),
        series: [
          ColumnSeries<RevenueData, String>(
            dataSource: controller.customerData,
            xValueMapper: (RevenueData data, _) => data.monthName,
            yValueMapper: (RevenueData data, _) => data.amount,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius_3),
              topRight: Radius.circular(radius_3),
            ),
            color: Colors.red,
            dataLabelSettings: DataLabelSettings(isVisible: false),
          ),
        ],
      ),
    );
  }

  ttextStyle({fontSize, color, fontWeight}) {
    return textStyleBody1().copyWith(fontFamily: FontFamily.publicSans, fontSize: fontSize ?? font_15, color: color ?? colorAppColor, fontWeight: fontWeight ?? null);
  }
}

class RevenueData {
  RevenueData(this.monthName, this.amount);

  final String monthName;
  final dynamic amount;

  @override
  String toString() {
    return 'RevenueData(monthName: $monthName, amount: $amount)';
  }
}
