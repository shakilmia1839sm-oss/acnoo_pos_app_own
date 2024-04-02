// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';

import '../controllers/manage_store_order_controller.dart';

class ManageStoreOrderView extends GetView<ManageStoreOrderController> {
  const ManageStoreOrderView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mange Orders'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(vertical: 16, horizontal: 20),
            child: DropdownButton2(
              underline: SizedBox(),
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                color: AcnooAppColors.k02,
              ),
              customButton: Container(
                padding: REdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AcnooAppColors.kLine,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Obx(
                      () => Text(
                        controller.selectedFilterFrequency.value,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 12.spMax,
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kWhite,
                        ),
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
              dropdownStyleData: DropdownStyleData(width: 110.w),
              items: controller.filterFrequency
                  .map(
                    (e) => DropdownMenuItem(
                      child: Text(e),
                      value: e,
                    ),
                  )
                  .toList(),
              onChanged: (value) =>
                  controller.selectedFilterFrequency.value = value!,
            ),
          )
        ],
      ),
      body: AcnooScaffoldContainer(
        topBar: DecoratedBox(
          decoration: BoxDecoration(
            color: AcnooAppColors.kbg,
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine),
            ),
          ),
          child: TabBar(
            controller: controller.tabController,
            isScrollable: true,
            labelColor: AcnooAppColors.kPrimary,
            unselectedLabelColor: AcnooAppColors.k03,
            tabs: List.generate(
              controller.tabTitle.length,
              (index) => Tab(
                text: controller.tabTitle[index],
              ),
            ),
          ),
        ),
        child: ListView.builder(
          padding: REdgeInsets.symmetric(horizontal: 20),
          itemCount: 15,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
            child: OrderCard(
              onTap: () => Get.toNamed('/order-details'),
              orderStatus: index == 0
                  ? OrderStatus.Pending
                  : index % 4 == 0
                      ? OrderStatus.Delivered
                      : index % 3 == 0
                          ? OrderStatus.Confirmed
                          : OrderStatus.Canceled,
            ),
          ),
        ),
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  const OrderCard({Key? key, required this.orderStatus, this.onTap})
      : super(key: key);
  final OrderStatus orderStatus;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AcnooAppColors.kLine),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order ID: #2156254',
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
                    text: 'Item',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.spMax,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                    children: [
                      TextSpan(
                        text: '(2)',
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
                    text: 'Total Amount ',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.spMax,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                    children: [
                      TextSpan(
                        text: '${AcnooUtils.businessCurrency}76.00',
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
                Text(
                  '12 May, 2022',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                Text(
                  switch (orderStatus) {
                    OrderStatus.Pending => 'Pending',
                    OrderStatus.Confirmed => 'Confirmed',
                    OrderStatus.Delivered => 'Delivered',
                    OrderStatus.Canceled => 'Canceled',
                  },
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    fontWeight: FontWeight.w500,
                    color: switch (orderStatus) {
                      OrderStatus.Pending => AcnooAppColors.k05,
                      OrderStatus.Confirmed => AcnooAppColors.kPrimary,
                      OrderStatus.Delivered => AcnooAppColors.k09,
                      OrderStatus.Canceled => AcnooAppColors.k06,
                    },
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

enum OrderStatus { Pending, Confirmed, Delivered, Canceled }
