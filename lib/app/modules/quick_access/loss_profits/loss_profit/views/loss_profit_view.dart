import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../data/business/sales/loss_profit_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/loss_profit_controller.dart';

class LossProfitView extends GetView<LossProfitController> {
  const LossProfitView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LossProfitController>(
      init: LossProfitController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Loss/Profit Details'),
        ),

        //Action Button
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {},
          label: Text('+ New Sales'),
        ),

        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.fromLTRB(20, 24, 20, 8),
            child: Column(
              children: [
                //Filters
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller.fromDateController,
                        readOnly: true,
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 14.spMax),
                        decoration: InputDecoration(
                          labelText: 'From Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () => showDatePicker(
                          context: context,
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then(
                          (value) {
                            controller.fromDateController.text =
                                DateFormat('dd/MM/yyyy').format(value!);
                            controller.pagingController.refresh();
                          },
                        ),
                      ),
                    ),
                    RSizedBox(width: 12),

                    //To Date Selector
                    Expanded(
                      child: TextFormField(
                        controller: controller.toDateController,
                        readOnly: true,
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 14.spMax),
                        decoration: InputDecoration(
                          labelText: 'To Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () => showDatePicker(
                          context: context,
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then(
                          (value) { controller.toDateController.text =
                              DateFormat('dd/MM/yyyy').format(value!);
                          controller.pagingController.refresh();}
                        ),
                      ),
                    ),
                    RSizedBox(width: 12),

                    //Frequency Selector
                    Expanded(
                      child: DropdownButton2(
                        underline: SizedBox(),
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.k03,
                        ),
                        dropdownStyleData: DropdownStyleData(width: 100),
                        customButton: InputDecorator(
                          decoration: InputDecoration(
                            label: Text(
                              'Daily',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 20.sp,
                                color: AcnooAppColors.k02,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(controller.selectedFilterByFrequency.value),
                              Icon(
                                UniconsLine.angle_down,
                                size: 16.spMax,
                                color: AcnooAppColors.k03,
                              )
                            ],
                          ),
                        ),
                        items: controller.filterByFrequency
                            .map((e) =>
                                DropdownMenuItem(child: Text(e), value: e))
                            .toList(),
                        onChanged: (value) {
                          controller.selectedFilterByFrequency.value = value!;
                          controller.update();
                        },
                      ),
                    ),
                  ],
                ),
                RSizedBox(height: 24),

                //Transaction Overview
                LargeOverviewCard(
                  value1: '\$${controller.lossProfitModel.value.data?.data?.overallTotalProfit ?? "0"}',
                  title1: 'Total Profit',
                  value2: '\$${controller.lossProfitModel.value.data?.data?.overallTotalLoss ?? "0"}',
                  title2: 'Total Loss',
                )
              ],
            ),
          ),
          child: PagedListView(
            pagingController: controller.pagingController,
            padding: EdgeInsets.only(bottom: 80),
            keyboardDismissBehavior:
            ScrollViewKeyboardDismissBehavior.onDrag,
            builderDelegate: PagedChildBuilderDelegate<LossProfit>(
              itemBuilder: (context, item, index) => TransactionInfoWidget(
                status: index % 2 == 0 ? 'Paid' : 'Unpaid',
                customerName: item.party?.name,
                totalAmount: item.grandTotal,
                paidAmount: item.paidAmount,
                dueAmount: item.dueAmount,
                transactionID: item.invoice,
                dateTime: DateTime.now(),
                onTap: () => Get.toNamed(
                  '/loss-profit-info',
                  arguments: {'customer': controller.customerList[index]},
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
