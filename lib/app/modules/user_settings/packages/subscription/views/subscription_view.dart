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
          titleSpacing: controller.fromSettings ? 0 : 24.w,
          title: Text('Purchase Premium Plan'),
          actions: [
            controller.fromSettings
                ? SizedBox()
                : IconButton(
                    onPressed: () => Get.offAllNamed('/home'),
                    icon: Icon(Icons.close),
                  )
          ],
        ),

        //Buy Now Button
        bottomNavigationBar: Container(
          color: AcnooAppColors.kWhite,
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
          child: SingleChildScrollView(
            child: Padding(
              padding: REdgeInsets.all(10),
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AcnooAppColors.kLine,
                    strokeAlign: BorderSide.strokeAlignOutside,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  children: [
                    //Features
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor: MaterialStateColor.resolveWith(
                          (states) => AcnooAppColors.kbg,
                        ),
                        columns: [
                          DataColumn(
                            label: Text('Features'),
                          ),
                          DataColumn(
                            label: Text('Free'),
                          ),
                          DataColumn(
                            label: Text('Standard'),
                          ),
                          DataColumn(
                            label: Text('Advance'),
                          ),
                        ],
                        rows: [
                          DataRow(
                            cells: [
                              DataCell(
                                Text('Sync data across devices'),
                              ),
                              DataCell(
                                Text('40'),
                              ),
                              DataCell(
                                Icon(
                                  MdiIcons.checkCircleOutline,
                                  color: AcnooAppColors.k09,
                                ),
                              ),
                              DataCell(
                                Icon(
                                  MdiIcons.closeCircleOutline,
                                  color: AcnooAppColors.k06,
                                ),
                              ),
                            ],
                          ),
                          DataRow(
                            cells: [
                              DataCell(
                                Text('Create multiple Branch'),
                              ),
                              DataCell(
                                Text('2'),
                              ),
                              DataCell(
                                Text('3'),
                              ),
                              DataCell(
                                Text('Unlimited'),
                              ),
                            ],
                          ),
                          ...List.generate(
                            7,
                            (index) => DataRow(
                              cells: [
                                DataCell(
                                  Text('Online Store'),
                                ),
                                DataCell(
                                  Icon(
                                    MdiIcons.closeCircleOutline,
                                    color: AcnooAppColors.k06,
                                  ),
                                ),
                                DataCell(
                                  Icon(
                                    MdiIcons.checkCircleOutline,
                                    color: AcnooAppColors.k09,
                                  ),
                                ),
                                DataCell(
                                  Icon(
                                    MdiIcons.checkCircleOutline,
                                    color: AcnooAppColors.k09,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),

                    //Packages with price button
                    Row(
                      children: List.generate(
                        controller.packages.length,
                        (index) => Expanded(
                          child: Padding(
                            padding: REdgeInsets.all(8),
                            child: InkWell(
                              onTap: () {
                                controller.selectedPackage.value =
                                    controller.packages.entries.toList()[index];
                                controller.update();
                              },
                              child: Container(
                                padding: REdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: controller
                                              .selectedPackage.value.key !=
                                          controller.packages.entries
                                              .toList()[index]
                                              .key
                                      ? Border.all(color: AcnooAppColors.kLine)
                                      : null,
                                  image: controller.selectedPackage.value.key ==
                                          controller.packages.entries
                                              .toList()[index]
                                              .key
                                      ? DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                            'assets/images/acnoo_assets/gradient_bg.png',
                                          ),
                                        )
                                      : null,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Image.asset(
                                        'assets/images/acnoo_assets/premium_crown.png',
                                        color: controller.selectedPackage.value
                                                    .key ==
                                                controller.packages.entries
                                                    .toList()[index]
                                                    .key
                                            ? AcnooAppColors.kWhite
                                            : AcnooAppColors.kParagraphColor,
                                        height: 28.h,
                                        width: 20.w,
                                        fit: BoxFit.fitWidth,
                                      ),
                                    ),
                                    RSizedBox.horizontal(8),
                                    Text.rich(
                                      TextSpan(
                                        text:
                                            '${controller.packages.keys.toList()[index]}\n',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 18.spMax,
                                          fontWeight: FontWeight.w600,
                                          color: controller.selectedPackage
                                                      .value.key ==
                                                  controller.packages.entries
                                                      .toList()[index]
                                                      .key
                                              ? AcnooAppColors.kWhite
                                              : null,
                                        ),
                                        children: [
                                          TextSpan(
                                            text:
                                                '${AcnooUtils.businessCurrency}${controller.packages.values.toList()[index]['discountPrice']} ',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 18.spMax,
                                              fontWeight: FontWeight.w600,
                                              color: controller.selectedPackage
                                                          .value.key ==
                                                      controller
                                                          .packages.entries
                                                          .toList()[index]
                                                          .key
                                                  ? AcnooAppColors.kWhite
                                                  : AcnooAppColors
                                                      .kParagraphColor,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                                '${AcnooUtils.businessCurrency}${controller.packages.values.toList()[index]['price']} ',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 14.spMax,
                                              color: controller.selectedPackage
                                                          .value.key ==
                                                      controller
                                                          .packages.entries
                                                          .toList()[index]
                                                          .key
                                                  ? AcnooAppColors.kWhite
                                                  : AcnooAppColors.k03,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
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
