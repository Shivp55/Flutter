import 'package:platform20/app/core/widgets/common_widget.dart';
import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/modules/home/controllers/freelancers_list_controller.dart';

import '../../../../export.dart';

class FreelancersListScreen extends GetView<FreelancersListController> {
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
            appBarTitleText: 'Freelancers',
            centerTitle: true,
            isBackIcon: true,
          ),

          Expanded(
            child: Obx(() {
              return controller.services.length == 0
                  ? Center(child: noDataToShow(inputText: 'No Freelancer found').paddingOnly(top: margin_25))
                  : ListView.separated(
                      controller: controller.scrollController,
                      padding: EdgeInsets.symmetric(horizontal: margin_15),
                      itemCount: controller.services.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return CommonWidget(
                          itemIndex: index,
                          controller: controller,
                          onTapp: () {
                            Get.toNamed(AppRoutes.freelancerDetails, arguments: {'freelancerId': controller.services[index].id});
                          },
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox();
                      },
                    ).paddingOnly(top: margin_15);
            }),
          ),
        ],
      ),
    ));
  }
}
