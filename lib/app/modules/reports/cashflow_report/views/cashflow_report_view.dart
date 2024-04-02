import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/cashflow_report_controller.dart';

class CashflowReportView extends GetView<CashflowReportController> {
  const CashflowReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cashflow Report'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      // color: AcnooAppColors.kWhite.withOpacity(0.22),
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/sheet_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child:
                        Image.asset('assets/images/acnoo_assets/pdf_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/printer_icon.png'),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      body: AcnooScaffoldContainer(
        topBar: Column(
          children: [
            //Filters
            Padding(
              padding: REdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Row(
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
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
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
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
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
                          .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedFilterByFrequency.value = value!;
                        controller.update();
                      },
                    ),
                  ),
                ],
              ),
            ),

            //Overview Card
            Container(
              padding: REdgeInsets.symmetric(vertical: 12),
              color: AcnooAppColors.kbg3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        '${AcnooUtils.businessCurrency}400,000.00',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                          color: AcnooAppColors.k09,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Money In',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 54.h,
                    width: 2.5,
                    margin: REdgeInsets.symmetric(horizontal: 20),
                    color: AcnooAppColors.kLine,
                  ),
                  Column(
                    children: [
                      Text(
                        '${AcnooUtils.businessCurrency}50,000.00',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                          color: AcnooAppColors.k05,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Money Out',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            TabBar(
              controller: controller.tabController,
              labelColor: AcnooAppColors.kPrimary,
              unselectedLabelColor: AcnooAppColors.k03,
              tabs: [Tab(text: 'Money In'), Tab(text: 'Money Out')],
            )
          ],
        ),
        child: TabBarView(
          controller: controller.tabController,
          children: [
            ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) => Padding(
                // padding: REdgeInsets.fromLTRB(24, index == 0 ? 16 : 0, 24, 16),
                padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),

                child: CashFlowCard(
                  productName: 'Running Sports',
                  amount: 200,
                  flowType: FlowType.moneyIn,
                  taxType: 'Without Tax',
                  date: DateTime.now(),
                ),
              ),
            ),
            ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) => Padding(
                // padding: REdgeInsets.fromLTRB(24, index == 0 ? 16 : 0, 24, 16),
                padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
                child: CashFlowCard(
                  productName: 'Running Sports',
                  amount: 200,
                  flowType: FlowType.moneyOut,
                  taxType: 'Without Tax',
                  date: DateTime.now(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CashFlowCard extends StatelessWidget {
  const CashFlowCard({
    Key? key,
    required this.productName,
    required this.amount,
    required this.taxType,
    required this.flowType,
    required this.date,
  }) : super(key: key);
  final String productName;
  final int amount;
  final DateTime date;
  final String taxType;
  final FlowType flowType;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AcnooAppColors.kWhite,

        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
        // borderRadius: BorderRadius.circular(8),
        // boxShadow: [
        //   BoxShadow(
        //     color: AcnooAppColors.k03.withOpacity(0.5),
        //     blurRadius: 1.5,
        //     blurStyle: BlurStyle.outer,
        //     spreadRadius: 0.5,
        //   )
        // ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                productName,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
              RSizedBox.vertical(2),
              Text(
                DateFormat('dd MMM yyyy').format(date),
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12.spMax,
                  color: AcnooAppColors.kParagraphColor,
                ),
              )
            ],
          ),
          RSizedBox.vertical(14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(
                TextSpan(
                  text: 'Tax Type\n',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                  children: [
                    TextSpan(
                      text: taxType,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k02,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    switch (flowType) {
                      FlowType.moneyOut => 'Money Out',
                      _ => 'Money In'
                    },
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 13.spMax,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                  Text(
                    '${AcnooUtils.businessCurrency}$amount',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.spMax,
                    ),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}

enum FlowType { moneyIn, moneyOut }
