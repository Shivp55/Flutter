import 'package:platform20/app/core/widgets/new_app_bar.dart';
import 'package:platform20/app/service_provider_app/Home/controllers/home_controller_provider.dart';

import '../../../../export.dart';

class SeeAllPatientRequest extends GetView<HomeControllerProvider> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          NewAppBar(
            centerTitle: true,
            appBarTitleText: keyCustomerRequest.tr,
            isBackIcon: true,
          ),
          Expanded(
            child: Obx(
              () => controller.pendingList.length == 0
                  ? noDataToShow()
                  : ListView.separated(
                      controller: controller.scrollController,
                      padding: EdgeInsets.zero,
                      itemCount: controller.pendingList.length,
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        var booking = controller.pendingList[index];
                        return InkWell(
                          onTap: () async {
                            var data = await Get.toNamed(AppRoutes.bookingDetailScreenProvider, arguments: {"booking": booking.id});
                            if (data != null) {
                              controller.hitPatientRequestApi();
                              controller.hitBookingListApi();
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(margin_15),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: radius_2, spreadRadius: radius_1)],
                                borderRadius: BorderRadius.circular(radius_10)),
                            child: commonListTitle(
                              leadingImg: booking.profileFile,
                              title: booking.fullName ?? "",
                              subtitle: utcToLocalLatestNewsDate(booking.date.toString()) ?? "",
                              shift: '${statusCurrencySymbol(currency: booking.currency) ??""}${booking.price}',
                              trailingWidget: Column(
                                children: [
                                  customButton(
                                    title: keyAccept.tr,
                                    txtColor: colorWhite,
                                    color: colorGreen,
                                    onTap: () {
                                      controller.hitAcceptRejectApi(bookingId: booking.id, stateId: STATE_ACCEPTED);
                                    },
                                  ),
                                  customButton(
                                    title: 'Decline',
                                    onTap: () {
                                      controller.hitAcceptRejectApi(bookingId: booking.id, stateId: STATE_REJECTED);
                                    },
                                    txtColor: colorWhite,
                                    color: Colors.red,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(
                          height: height_10,
                        );
                      },
                    ).marginSymmetric(horizontal: margin_15, vertical: margin_20),
            ),
          ),
        ],
      ),
    );
  }

  customButton({title, color, txtColor, onTap}) {
    return MaterialButtonWidget(
      onPressed: onTap,
      buttonText: title,
      minWidth: width_50,
      padding: 0,
      buttonColor: color,
      textColor: txtColor ?? Colors.black,
      elevation: elvation_0,
      padding2: EdgeInsets.symmetric(horizontal: margin_15),
      buttonRadius: radius_10,
    );
  }
}
