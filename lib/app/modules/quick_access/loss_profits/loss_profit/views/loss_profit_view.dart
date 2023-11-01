import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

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
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then(
                          (value) => controller.fromDateController.text =
                              DateFormat('dd MMM yyyy').format(value!),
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
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then(
                          (value) => controller.toDateController.text =
                              DateFormat('dd MMM yyyy').format(value!),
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
                  value1: '\$500',
                  title1: 'Total Sale',
                  value2: '\$200',
                  title2: 'Total Due',
                )
              ],
            ),
          ),
          child: ListView.builder(
            padding: REdgeInsets.only(bottom: 80),
            itemCount: 15,
            itemBuilder: (context, index) => TransactionInfoWidget(
              status: index % 2 == 0 ? 'Paid' : 'Unpaid',
              customerName: controller.customerList[index].fullName,
              totalAmount: 2000,
              paidAmount: 1500,
              dueAmount: 500,
              transactionID: 'TR600${index + 1}',
              dateTime: DateTime.now(),
              onTap: () => Get.toNamed(
                '/loss-profit-info',
                arguments: {'customer': controller.customerList[index]},
              ),
            ),
          ),
        ),
      ),
    );
  }
}
