import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';
import '../../Home/controllers/home_controller_provider.dart';
import '../controllers/service_screen_controller_provider.dart';
import '../models/service_list_res_model.dart';

class ServiceScreenProvider extends GetView<ServiceScreenControllerProvider> {
  const ServiceScreenProvider({super.key});

  @override
  Widget build(BuildContext context) {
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
            centerTitle: true,
            appBarTitleWidget: TextView(
              text: keyServices.tr,
              textAlign: TextAlign.center,
              textStyle: TextStyle(
                fontSize: font_17,
                fontWeight: FontWeight.w600,
                fontFamily: 'PublicSans',
                color: appColor,
              ),
            ).marginOnly(top: margin_10),
            isBackIcon: true,
            actionWidget: GestureDetector(
              onTap: () {
                if(Get.find<HomeControllerProvider>().userDetailDataModel.value.activePlan == false){
                  Get.dialog(
                    SubscriptionPlanDialog(),
                    barrierDismissible: false,
                  );
                }else{
                  Get.toNamed(AppRoutes.addServiceScreenProvider);
                }

              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade800,
                ),
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: font_26,
                ),
              ).marginOnly(right: margin_10, top: margin_10),
            ),
            onTap: (){
              Get.offAllNamed(AppRoutes.mainScreenProvider, arguments: {'fromLogin':false});
            },
          ),
          Expanded(
            child: Obx(
              () => controller.serviceList.isEmpty
                  ? noDataToShow(inputText: keyNoServiceAddYet.tr)
                  : ListView.separated(
                      controller: controller.scrollController,
                      padding: EdgeInsets.only(
                        left: margin_15,
                        right: margin_15,
                        bottom: height_150,
                        top: margin_15,
                      ),
                      itemCount: controller.serviceList.length,
                      itemBuilder: (context, index) {
                        var service = controller.serviceList[index];
                        return customWidget(service: service);
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(
                          height: height_15,
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    )
        // floatingActionButton: _floatingBtn(),
        );
  }

  customWidget({required ServiceList service}) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoutes.serviceDetailProvider, arguments: {
          'serviceDetail': service,
        });
      },
      child: Container(
        width: Get.width,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: colorGrey),
          borderRadius: BorderRadius.circular(radius_10),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              NetworkImageWidget(
                // imageFitType: BoxFit.cover,
                imageurl: service.images?.first.url,
                imageWidth: height_65,
                radiusAll: radius_10,
                imageHeight: height_65,
              ).paddingOnly(left: margin_10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: service.title ?? "",
                      maxLine: 1,
                      textAlign: TextAlign.start,
                      textStyle: textStyleBody1().copyWith(color: appColor, fontSize: font_15, fontWeight: FontWeight.w600),
                    ),
                    TextView(
                      maxLine: 1,
                      textAlign: TextAlign.start,
                      text: 'Duration : ${formatDuration(int.parse(service.duration.toString()))}' ,
                      textStyle: textStyleBody1().copyWith(
                        fontSize: font_14,
                        fontWeight: FontWeight.w400,
                        color: appColor,
                      ),
                    ).paddingSymmetric(vertical: margin_3),
                    TextView(
                      maxLine: 1,
                      textAlign: TextAlign.start,
                      text: '${statusCurrencySymbol(currency: service.currency)}${service.price ?? 0}',
                      textStyle: textStyleBody1().copyWith(
                        fontSize: font_14,
                        color: colorGreen,
                      ),
                    )
                  ],
                ).paddingOnly(left: margin_10, top: margin_10, bottom: margin_10),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _floatingBtn() => GestureDetector(
        onTap: () {
          Get.toNamed(AppRoutes.addServiceScreenProvider);
        },
        child: Container(
          decoration: BoxDecoration(
            color: colorAppColors,
            borderRadius: BorderRadius.circular(radius_4),
          ),
          margin: EdgeInsets.only(bottom: margin_70),
          height: height_50,
          width: height_50,
          child: Icon(Icons.add, color: Colors.black),
        ),
      );
}
