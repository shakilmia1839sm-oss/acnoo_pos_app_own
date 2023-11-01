import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/constants.dart';
import '../../widget/operator_selector.dart';
import '../controllers/topup_type_controller.dart';

class TopupTypeView extends GetView<TopupTypeController> {
  const TopupTypeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<TopupTypeController>(
      init: TopupTypeController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Top Up')),

        //Action Button
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () => Get.toNamed('/confirm-topup', arguments: {
              'operator': controller.selectedOperator.value,
              'rechargeAmount': controller.rechargeAmount,
              'topUpType': controller.selectedTopUpTypes.value,
              'newTopUpBalance':
                  (controller.topUpBalance - controller.rechargeAmount).abs(),
            }),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Next'),
          ),
        ),

        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.all(24),
            child: DecoratedBox(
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
              child: ListTile(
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
                          controller.update();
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
                              image: controller.selectedOperator.value == null
                                  ? null
                                  : DecorationImage(
                                      fit: BoxFit.contain,
                                      image: AssetImage(
                                        controller
                                            .selectedOperator.value!.value,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Overview
                  Container(
                    padding:
                        REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    height: 76,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AcnooAppColors.kLine),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //Recharge Amount
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Recharge',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            ),
                            RSizedBox.vertical(4),
                            Text(
                              '৳${controller.rechargeAmount}',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        VerticalDivider(
                          thickness: 1.5,
                        ),

                        //New Balance
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'New Balnace',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            ),
                            RSizedBox.vertical(4),
                            Text(
                              '৳${((controller.topUpBalance - controller.rechargeAmount).abs()).toStringAsFixed(2)}',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding:
                        REdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //Package Details
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  FeatherIcons.smartphone,
                                  size: 20.spMax,
                                  color: AcnooAppColors.kPrimary,
                                ),
                                RSizedBox.horizontal(8),
                                RSizedBox(
                                  width: 180,
                                  child: Text(
                                    '90 mins + 45p/min',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16.spMax,
                                      color: AcnooAppColors.kParagraphColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(
                                  MdiIcons.clockOutline,
                                  size: 20.spMax,
                                  color: AcnooAppColors.k05,
                                ),
                                RSizedBox.horizontal(8),
                                Text(
                                  '15 Days',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.spMax,
                                    color: AcnooAppColors.kParagraphColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        RSizedBox.vertical(12),

                        //Cashback offers
                        Row(
                          children: [
                            Icon(
                              IconlyLight.star,
                              size: 16.spMax,
                              color: AcnooAppColors.k09,
                            ),
                            RSizedBox.horizontal(8),
                            Text(
                              '10 Tk Cashback',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            )
                          ],
                        ),
                        RSizedBox.vertical(16),

                        //Recharge type
                        Text(
                          'Select Type',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        RSizedBox.vertical(8),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              ...List.generate(
                                controller.selectedOperator.value!.key ==
                                        'Grameenphone'
                                    ? controller.topUpTypes.length
                                    : controller.topUpTypes.length - 1,
                                (index) => Padding(
                                  padding: REdgeInsets.only(right: 12),
                                  child: InkWell(
                                    onTap: () {
                                      controller.selectedTopUpTypes.value =
                                          controller.topUpTypes[index];
                                      controller.update();
                                    },
                                    child: Container(
                                      padding: REdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: controller
                                                    .selectedTopUpTypes.value ==
                                                controller.topUpTypes[index]
                                            ? AcnooAppColors.kPrimary
                                            : null,
                                        borderRadius: BorderRadius.circular(48),
                                        border: Border.all(
                                            color: AcnooAppColors.kPrimary),
                                      ),
                                      child: Text(
                                        controller.topUpTypes[index],
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 16.spMax,
                                          color: controller.selectedTopUpTypes
                                                      .value ==
                                                  controller.topUpTypes[index]
                                              ? AcnooAppColors.kWhite
                                              : AcnooAppColors.kPrimary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
