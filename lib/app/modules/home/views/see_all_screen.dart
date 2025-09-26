import 'package:platform20/app/core/widgets/new_app_bar.dart';

import '../../../../export.dart';
import '../../../core/widgets/common_widget.dart';
import '../controllers/see_all_controller.dart';

class SeeAllScreen extends GetView<SeeAllController> {


  var controller = Get.put(SeeAllController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: Get.width,
      height: Get.height,
      decoration: const BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(
                ic_background,
              ))),
      child: Column(
        children: [
          // Obx(() => ),
          NewAppBar(
            appBarTitleText: keyServices.tr,
            centerTitle: true,
            isBackIcon: controller.isBackButtonIcon.value ??false,
          ),
          Expanded(
            child: Obx(() {
              return controller.services.length == 0
                  ? Center(
                      child: noDataToShow(inputText: 'No service found')
                          .paddingOnly(top: margin_25))
                  : ListView.separated(
                      controller: controller.scrollController,
                      padding: EdgeInsets.symmetric(horizontal: margin_15),
                      itemCount: controller.services.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return CommonServicesWidget(
                          itemIndex: index,
                          controller: controller,
                          onTapp: (){
                           if(controller.isDetail == true){
                              Get.toNamed(
                                  AppRoutes.serviceDetailsScreenRoute,
                                  arguments: {
                                    "id": controller.services[index].id,
                                    "dataModel":
                                    (controller.services)[index],
                                  });
                            }else{
                              Get.toNamed(AppRoutes.freelancersList,arguments: {'title':controller.services[index].title});
                             }

                          },
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox();
                      },
                    );
            }),
          ),
        ],
      ),
    ));
  }
}
