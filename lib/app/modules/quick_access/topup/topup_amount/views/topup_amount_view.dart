import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../widget/operator_selector.dart';
import '../../widget/topup_tile_widget.dart';
import '../controllers/topup_amount_controller.dart';

class TopupAmountView extends GetView<TopupAmountController> {
  const TopupAmountView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    List<Widget> tabChildren = [
      AmountTab(),
      InternetTab(),
    ];
    return GetBuilder<TopupAmountController>(
      init: TopupAmountController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Top Up'),
          actions: [
            Row(
              children: [
                Obx(() => CustomBalanceWidget(
                    balance: controller.topUpBalance.value)),
                Container(
                  height: 32.h,
                  width: 32.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AcnooAppColors.kWhite),
                  ),
                  child: PopupMenuButton(
                    child: Icon(MdiIcons.dotsVertical),
                    offset: Offset(0, 40),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4)),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(
                              IconlyLight.document,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                            RSizedBox.horizontal(8),
                            Text(
                              'Statements',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 16.spMax),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(
                              IconlyLight.wallet,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                            RSizedBox.horizontal(8),
                            Text(
                              'Add Balance',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 16.spMax),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(
                              IconlyLight.ticket,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                            RSizedBox.horizontal(8),
                            Text(
                              'Update NID',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 16.spMax),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).marginOnly(right: 16.w),
              ],
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.fromLTRB(24, 18, 24, 16),
            child: Container(
              decoration: BoxDecoration(
                color: AcnooAppColors.kWhite,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 2.5,
                    spreadRadius: 0.5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: context.width,
                    padding: REdgeInsets.fromLTRB(16, 12, 0, 8),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AcnooAppColors.kLine,
                        ),
                      ),
                    ),
                    child: Text(
                      'For',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  ListTile(
                    leading: AcnooInitialsAvatar(fullName: 'Shaidul Islam'),
                    title: Text('Shaidul Islam'),
                    horizontalTitleGap: 10,
                    subtitle: Text('01655671613'),
                    trailing: RSizedBox(
                      height: 40,
                      width: 40,
                      child: InkWell(
                        onTap: () => Get.bottomSheet(
                          SelectOperatorBottomSheet(
                            ontap: (value) {
                              Get.close(1);
                              controller.selectedOperator.value = value;
                            },
                          ),
                          backgroundColor: AcnooAppColors.kWhite,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(30),
                            ),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Obx(
                              () => Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image:
                                      controller.selectedOperator.value == null
                                          ? null
                                          : DecorationImage(
                                              fit: BoxFit.contain,
                                              image: AssetImage(
                                                controller.selectedOperator
                                                    .value!.value,
                                              ),
                                            ),
                                  border: Border.all(
                                    color: AcnooAppColors.kPrimary,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                height: 16.h,
                                width: 16.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AcnooAppColors.kPrimary,
                                ),
                                child: Icon(
                                  IconlyBold.edit,
                                  color: AcnooAppColors.kWhite,
                                  size: 8.5.spMax,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          child: Padding(
            padding: REdgeInsets.fromLTRB(24, 0, 24, 12),
            child: Container(
              decoration: BoxDecoration(
                color: AcnooAppColors.kWhite,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 2.5,
                    spreadRadius: 0.5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //Tabbar
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AcnooAppColors.kLine,
                        ),
                      ),
                    ),
                    child: TabBar(
                      controller: controller.tabController,
                      labelColor: AcnooAppColors.kPrimary,
                      unselectedLabelColor: AcnooAppColors.k03,
                      isScrollable: true,
                      tabs:
                          controller.tabItems.map((e) => Tab(text: e)).toList(),
                    ),
                  ),

                  Flexible(
                    child: tabChildren[controller.tabController.index],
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

class AmountTab extends StatelessWidget {
  const AmountTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class InternetTab extends StatelessWidget {
  const InternetTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: REdgeInsets.all(16),
      itemCount: 20,
      itemBuilder: (context, index) => Padding(
        padding: REdgeInsets.only(bottom: 12),
        child: TopupTileWidget(
          title: '15 GB',
          price: 200,
          duration: '15 Days',
          hasCashback: index < 4,
          cashbackAmount: 10,
        ),
      ),
    );
  }
}
