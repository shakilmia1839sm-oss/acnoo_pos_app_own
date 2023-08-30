import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/subscription_controller.dart';

class SubscriptionView extends GetView<SubscriptionController> {
  const SubscriptionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubscriptionController>(
      init: SubscriptionController(),
      builder: (controller) => Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          automaticallyImplyLeading: controller.fromSettings,
          title: Text('Purchase Premium Plan'),
          actions: [
            !controller.fromSettings
                ? IconButton(
                    onPressed: () => Get.offAllNamed('/home'),
                    icon: Icon(Icons.close),
                  )
                : SizedBox()
          ],
        ),

        //Buy Now Button
        bottomNavigationBar: Container(
          color: AcnooAppColors.kWhite,
          padding: REdgeInsets.fromLTRB(24, 0, 24, 24),
          child: TextButton(
            //TODO:Add Navigation to payment screen
            onPressed: () => Get.toNamed('/'),
            style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                textStyle: MaterialStateProperty.all(
                    TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold))),
            child: Text('Buy Now'),
          ),
        ),

        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              Container(
                width: context.width,
                decoration: BoxDecoration(
                  color: AcnooAppColors.kbg,
                  border: Border(
                    bottom: BorderSide(color: AcnooAppColors.kLine),
                  ),
                ),
                child: TabBar(
                  controller: controller.tabController,
                  labelColor: AcnooAppColors.kPrimary,
                  unselectedLabelColor: AcnooAppColors.k03,
                  isScrollable: true,
                  tabs: controller.tabTitles
                      .map((e) => Tab(
                            text: e,
                          ))
                      .toList(),
                ),
              ),
              Container(
                padding: REdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(
                  color: AcnooAppColors.kbg,
                  border: Border(
                    bottom: BorderSide(color: AcnooAppColors.kLine),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Duration: ${controller.selectedPackageDuration.value}',
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 16.spMax),
                    ),
                    InkWell(
                      onTap: () => Get.dialog(
                        AcnooSubDurationPopup(),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Change',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              color: AcnooAppColors.k06,
                            ),
                          ),
                          RSizedBox.horizontal(8),
                          Icon(
                            MdiIcons.clockOutline,
                            size: 16.spMax,
                            color: AcnooAppColors.k06,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
          child: Padding(
            padding: REdgeInsets.all(10),
            child: Container(
              clipBehavior: Clip.antiAlias,
              width: 394,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AcnooAppColors.kLine,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Column(
                children: [
                  Container(
                    padding: REdgeInsets.fromLTRB(16, 16, 18, 16),
                    decoration: BoxDecoration(color: AcnooAppColors.kbg),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Features',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax, fontWeight: FontWeight.w500),
                        ),
                        RSizedBox.horizontal(50),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                'Free',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    fontWeight: FontWeight.w500),
                              ),
                              RSizedBox.horizontal(14),
                              Text(
                                'Standard',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    fontWeight: FontWeight.w500),
                              ),
                              RSizedBox.horizontal(14),
                              Text(
                                'Advanced',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        REdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      children: [
                        Text(
                          'Sync data across devices',
                        ),
                        Text('40'),
                        Icon(MdiIcons.checkCircleOutline),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AcnooSubDurationPopup extends GetView<SubscriptionController> {
  const AcnooSubDurationPopup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: REdgeInsets.all(24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.5),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Duration',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 20.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                InkWell(
                  onTap: () => Get.close(1),
                  child: Container(
                    height: 32.h,
                    width: 32.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AcnooAppColors.kbg,
                    ),
                    child: Icon(Icons.close),
                  ),
                )
              ],
            ),
          ),
          ...List.generate(
            controller.packageDuration.length,
            (index) => Padding(
              padding: REdgeInsets.fromLTRB(16, index == 0 ? 16 : 0, 16, 16),
              child: InkWell(
                onTap: () {
                  controller.selectedPackageDuration.value =
                      controller.packageDuration[index];
                  controller.update();
                },
                child: Container(
                  padding: REdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AcnooAppColors.kLine),
                    ),
                  ),
                  child: Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.packageDuration[index],
                        ),
                        controller.selectedPackageDuration.value ==
                                controller.packageDuration[index]
                            ? Icon(
                                MdiIcons.check,
                                color: AcnooAppColors.k09,
                              )
                            : SizedBox()
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
