import 'package:action_slider/action_slider.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
import '../controllers/confirm_topup_controller.dart';

class ConfirmTopupView extends GetView<ConfirmTopupController> {
  const ConfirmTopupView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Confirm To Top UP')),
      bottomNavigationBar: Container(
        padding: REdgeInsets.all(24),
        color: AcnooAppColors.kWhite,
        child: ActionSlider.standard(
          height: 56.h,
          boxShadow: [],
          backgroundColor: AcnooAppColors.kPrimary,
          toggleColor: AcnooAppColors.kWhite,
          icon: Icon(UniconsLine.arrow_right, color: AcnooAppColors.kPrimary),
          child: Text(
            'Swipe to Pay',
            style: AcnooTextStyle.kHeadingText
                .copyWith(fontSize: 20.sp, color: AcnooAppColors.kWhite),
          ),
          action: (actionController) =>
              Get.offAllNamed('/topup-loading', arguments: {
            'operator': controller.operator,
            'rechargeAmount': controller.rechargeAmount,
            'topUpType': controller.topUpType,
            'newTopUpBalance': controller.newTopUpBalance,
          }),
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
              trailing: Container(
                height: 40.h,
                width: 40.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    fit: BoxFit.contain,
                    image: AssetImage(
                      controller.operator.value,
                    ),
                  ),
                  border: Border.all(
                    color: AcnooAppColors.kPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 20),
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
                Container(
                  padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                            '৳${controller.newTopUpBalance}',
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
                Container(
                  padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  height: 76,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //Recharge Type
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Type',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          ),
                          RSizedBox.vertical(4),
                          Text(
                            controller.topUpType,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Center(
                        child: VerticalDivider(
                          thickness: 1.5,
                        ),
                      ),

                      //Mobile Operator
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mobile Operator',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          ),
                          RSizedBox.vertical(4),
                          Text(
                            controller.operator.key,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
