import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'package:unicons/unicons.dart';

import '../../../widgets/common_widgets.dart';
import '../../../widgets/constants.dart';
import '../controllers/order_details_controller.dart';
import '../widgets/change_status_bottom_sheet.dart';

class OrderDetailsView extends GetView<OrderDetailsController> {
  const OrderDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderDetailsController>(
      init: OrderDetailsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.orderDetails.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: InkWell(
                onTap: () => Get.bottomSheet(
                  ChangeOrderStatusBottomSheet(),
                  backgroundColor: AcnooAppColors.kWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                ),
                child: Container(
                  padding: REdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AcnooAppColors.kLine,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      Text(
                        LangKeys.changeStatus.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 12.spMax,
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kWhite,
                        ),
                      ),
                      RSizedBox(width: 6),
                      Icon(
                        UniconsLine.angle_down,
                        size: 16.sp,
                        color: AcnooAppColors.kWhite,
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Heading
                Padding(
                  padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text.rich(
                            TextSpan(
                              text: '${LangKeys.orderId.tr}:  ',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                              children: [
                                TextSpan(
                                  text: '#2156254',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.spMax,
                                    fontWeight: FontWeight.w500,
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            LangKeys.pending.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k05,
                            ),
                          )
                        ],
                      ),
                      RSizedBox.vertical(2),
                      Text(
                        '12 May, 2022',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                      RSizedBox.vertical(20),
                    ],
                  ),
                ),

                //Order Timeline
                //TODO:Fix the timeline status based on the order status
                Center(
                  child: RSizedBox(
                    height: 48,
                    width: context.width + 28,
                    child: Row(
                      children: List.generate(
                        controller.orderStatus.length,
                        (index) => TimelineTile(
                          axis: TimelineAxis.horizontal,
                          isFirst: index == 0,
                          isLast: index == 3,
                          alignment: TimelineAlign.start,
                          afterLineStyle: LineStyle(
                              color: AcnooAppColors.kPrimary, thickness: 1),
                          beforeLineStyle: LineStyle(
                              color: AcnooAppColors.kPrimary, thickness: 1),
                          hasIndicator: true,
                          indicatorStyle: IndicatorStyle(
                            indicator: Container(
                              height: 20.h,
                              width: 20.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AcnooAppColors.kPrimary,
                                border: index > 1
                                    ? Border.all(
                                        color: AcnooAppColors.kbg,
                                        width: 4.5,
                                      )
                                    : null,
                              ),
                              child: controller.selectedStatus.value ==
                                      controller.orderStatus[index]
                                  ? Icon(
                                      MdiIcons.check,
                                      size: 15.sp,
                                      color: AcnooAppColors.kWhite,
                                    )
                                  : null,
                            ),
                          ),
                          endChild: Padding(
                            padding: REdgeInsets.symmetric(horizontal: 8),
                            child: IndexedStack(
                              index: index,
                              children: List.generate(
                                controller.orderStatus.length,
                                (index) => Text(
                                  controller.orderStatus[index],
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13.spMax,
                                      color: AcnooAppColors.k03),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                //Order Details
                Padding(
                  padding: REdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Ordered Items
                      Text(
                        'Items (2)',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      RSizedBox.vertical(12),
                      ...List.generate(
                        2,
                        (index) => Padding(
                          //TODO:Fix padding with realtime products from api
                          padding:
                              REdgeInsets.only(bottom: index == 1 ? 0 : 16),
                          child: OrderedItemCard(),
                        ),
                      ),
                      RSizedBox.vertical(24),

                      //Order Summary
                      Text(
                        LangKeys.orderSummary.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      RSizedBox.vertical(12),

                      Container(
                        padding: REdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: AcnooAppColors.kLine),
                          ),
                        ),
                        child: Column(
                          children: [
                            //Subtotal
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LangKeys.subtotal.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                                Text(
                                  '${AcnooUtils.businessCurrency}70.00',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                              ],
                            ),
                            RSizedBox.vertical(16),

                            //Delivery Fee
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LangKeys.deliveryFee.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                                Text(
                                  '- ${AcnooUtils.businessCurrency}6.00',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                              ],
                            ),
                            RSizedBox.vertical(16),

                            //VAT
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LangKeys.vat.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                                Text(
                                  '${AcnooUtils.businessCurrency}0.00',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                              ],
                            ),
                            RSizedBox.vertical(16),

                            //Total Amount
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LangKeys.totalAmount.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${AcnooUtils.businessCurrency}76.00',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      RSizedBox.vertical(24),

                      //Delivery Information
                      Text(
                        LangKeys.deliveryInformation.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      RSizedBox.vertical(12),
                      ...controller.deliveryInfo.entries.map(
                        (e) => AcnooInfoRow(
                          title: e.key,
                          value: e.value,
                          width: 170,
                        ),
                      ),
                      RSizedBox.vertical(24),

                      //Order Status
                      Text(
                        LangKeys.orderStatus.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      RSizedBox.vertical(12),
                      ...controller.orderStatusOverview().entries.map(
                            (e) => AcnooInfoRow(
                              title: e.key,
                              value: e.value,
                              width: 170,
                              valueTextStyle:
                                  AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: switch (e.key) {
                                  'Status' => FontWeight.w500,
                                  'Payment Status' => FontWeight.w500,
                                  _ => null
                                },
                                color: switch (e.key) {
                                  'Status' => switch (e.value) {
                                      'Confirmed' => AcnooAppColors.kPrimary,
                                      'Delivered' => AcnooAppColors.k09,
                                      'Canceled' => AcnooAppColors.k06,
                                      _ => AcnooAppColors.k05,
                                    },
                                  'Payment Status' => switch (e.value) {
                                      'Paid' => AcnooAppColors.k09,
                                      _ => AcnooAppColors.k06,
                                    },
                                  _ => null
                                },
                              ),
                            ),
                          ),
                      RSizedBox.vertical(24),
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

class OrderedItemCard extends StatelessWidget {
  const OrderedItemCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AcnooAppColors.kLine),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Watch',
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16.spMax,
              fontWeight: FontWeight.w500,
            ),
          ),
          RSizedBox.vertical(5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(
                TextSpan(
                  text: '${LangKeys.color.tr}: ',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                  children: [
                    TextSpan(
                      text: 'Black',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k02,
                      ),
                    ),
                  ],
                ),
              ),
              Text.rich(
                TextSpan(
                  text: '${LangKeys.size.tr}: ',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                  children: [
                    TextSpan(
                      text: 'Small',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k02,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          RSizedBox.vertical(5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(
                TextSpan(
                  text: '${LangKeys.price.tr}: ',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                  children: [
                    TextSpan(
                      text: '${AcnooUtils.businessCurrency}50.00',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k02,
                      ),
                    ),
                  ],
                ),
              ),
              Text.rich(
                TextSpan(
                  text: '${LangKeys.qty.tr}: ',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                  children: [
                    TextSpan(
                      text: '1',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k02,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
