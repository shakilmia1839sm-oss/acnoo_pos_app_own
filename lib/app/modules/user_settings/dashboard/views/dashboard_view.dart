import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/constants.dart';
import '../../../home/modules/home_screen/widgets/dashboard_overview.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      init: DashboardController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          leading: ((Get.arguments?['fromSettings'] as bool?) ?? false)
              ? null
              : SizedBox(),
          leadingWidth:
              ((Get.arguments?['fromSettings'] as bool?) ?? false) ? null : 20,
          title: Text('Dashboard'),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              children: [
                SfCartesianChart(
                  legend: const Legend(isVisible: true, opacity: 0.7),
                  title: ChartTitle(text: 'Sales Overview'),
                  plotAreaBorderWidth: 0,
                  primaryXAxis: NumericAxis(
                      interval: 1,
                      majorGridLines: MajorGridLines(width: 0),
                      edgeLabelPlacement: EdgeLabelPlacement.shift),
                  primaryYAxis: NumericAxis(
                      labelFormat: '{value}',
                      axisLine: AxisLine(width: 0),
                      majorTickLines: MajorTickLines(size: 0)),
                  series: <CartesianSeries<_SplineAreaData, double>>[
                    SplineAreaSeries<_SplineAreaData, double>(
                      dataSource: <_SplineAreaData>[
                        _SplineAreaData(2010, 10.53),
                        _SplineAreaData(2011, 9.5),
                        _SplineAreaData(2012, 10),
                        _SplineAreaData(2013, 9.4),
                        _SplineAreaData(2014, 5.8),
                        _SplineAreaData(2015, 4.9),
                        _SplineAreaData(2016, 4.5),
                        _SplineAreaData(2017, 3.6),
                        _SplineAreaData(2018, 3.43),
                      ],
                      color: const Color.fromRGBO(75, 135, 185, 0.6),
                      borderColor: const Color.fromRGBO(75, 135, 185, 1),
                      name: 'Month',
                      xValueMapper: (_SplineAreaData sales, _) => sales.year,
                      yValueMapper: (_SplineAreaData sales, _) => sales.y1,
                    )
                  ],
                  tooltipBehavior: TooltipBehavior(
                      enable: true,
                      activationMode: ActivationMode.singleTap,
                      shouldAlwaysShow: true),
                ),

                //Total Item & Category
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Items & Category',
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffD6F1E0),
                            amount:
                                controller.itemOverviewModel.data?.product ?? 0,
                            title: 'Total Items',
                            showDollaSign: false,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffFFE7CB),
                            amount: controller
                                    .itemOverviewModel.data?.productCategory ??
                                0,
                            title: 'Item Category',
                            showDollaSign: false,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),

                //Stock Value
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Stock Value',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    // SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffB9FDEC),
                            amount: controller.itemOverviewModel.data
                                    ?.productInfo?.first.totalSalePrice ??
                                0,
                            title: 'Stock value',
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffFFD6E2),
                            amount: int.parse(controller.itemOverviewModel.data
                                    ?.productInfo?.first.totalQuantity ??
                                "0"),
                            showDollaSign: false,
                            title: 'Low stock',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),

                //Sales Overview
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Sales Overview',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18, fontWeight: FontWeight.w500),
                        ),

                        //Filter Dropdown
                        DropdownButtonHideUnderline(
                          child: DropdownButton2(
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14, color: AcnooAppColors.k03),
                            dropdownStyleData: DropdownStyleData(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            customButton: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              width: 122,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    controller.selectedSalesFilter,
                                    textAlign: TextAlign.end,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    UniconsLine.angle_down,
                                    color: AcnooAppColors.k03,
                                  )
                                ],
                              ),
                            ),
                            value: controller.selectedSalesFilter,
                            items: controller.filters
                                .map(
                                  (e) => DropdownMenuItem(
                                    child: Text(e),
                                    value: e,
                                  ),
                                )
                                .toList(),
                            onChanged: (value) async {
                              controller.selectedSalesFilter = value!;
                              await controller.saleOverviewData(value);
                              controller.update();
                            },
                          ),
                        )
                      ],
                    ),
                    // SizedBox(height: 16),
                    OverviewContainer(
                      amount: controller.salesOverviewModel.data?.saleInfo
                              ?.first.grandTotal ??
                          0,
                      title: 'Total Sales',
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            amount: controller.salesOverviewModel.data?.saleInfo
                                    ?.first.paidTotal ??
                                0,
                            title: 'Paid Sale',
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            amount: controller.salesOverviewModel.data?.saleInfo
                                    ?.first.dueTotal ??
                                0,
                            title: 'Due Sale',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),

                //Purchase Overview
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Purchase Overview',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18, fontWeight: FontWeight.w500),
                        ),

                        //Filter Dropdown
                        DropdownButtonHideUnderline(
                          child: DropdownButton2(
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14, color: AcnooAppColors.k03),
                            dropdownStyleData: DropdownStyleData(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            customButton: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              width: 122,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    controller.selectedPurchaseFilter,
                                    textAlign: TextAlign.end,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    UniconsLine.angle_down,
                                    color: AcnooAppColors.k03,
                                  )
                                ],
                              ),
                            ),
                            value: controller.selectedPurchaseFilter,
                            items: controller.filters
                                .map(
                                  (e) => DropdownMenuItem(
                                    child: Text(e),
                                    value: e,
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              controller.selectedPurchaseFilter = value!;
                              controller.purchaseOverviewData(value);
                              controller.update();
                            },
                          ),
                        )
                      ],
                    ),
                    // SizedBox(height: 16),
                    OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: controller.purchaseOverviewModel.data
                              ?.purchaseInfo?.first.totalAmount ??
                          0,
                      title: 'Total Purchase',
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffD6F1E0),
                            amount: controller.purchaseOverviewModel.data
                                    ?.purchaseInfo?.first.paidTotal ??
                                0,
                            title: 'Paid Purchase',
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffD6F1E0),
                            amount: controller.purchaseOverviewModel.data
                                    ?.purchaseInfo?.first.dueTotal ??
                                0,
                            title: 'Due Purchase',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),

                //Loss / Profit Overview
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Loss / Profit Overview',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18, fontWeight: FontWeight.w500),
                        ),

                        //Filter Dropdown
                        DropdownButtonHideUnderline(
                          child: DropdownButton2(
                            buttonStyleData:
                                ButtonStyleData(padding: EdgeInsets.zero),
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14, color: AcnooAppColors.k03),
                            dropdownStyleData: DropdownStyleData(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            customButton: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              width: 122,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    controller.selectedlossProfitFilter,
                                    textAlign: TextAlign.end,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    UniconsLine.angle_down,
                                    color: AcnooAppColors.k03,
                                  )
                                ],
                              ),
                            ),
                            value: controller.selectedlossProfitFilter,
                            items: controller.filters
                                .map(
                                  (e) => DropdownMenuItem(
                                    child: Text(e),
                                    value: e,
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              controller.selectedlossProfitFilter = value!;
                              controller.lossProfitOverviewData(value);
                              controller.update();
                            },
                          ),
                        )
                      ],
                    ),
                    // SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffFFE7CB),
                            amount: controller.lossProfitOverviewModel.data
                                    ?.lossProfitInfo?.first.totalProfit ??
                                0,
                            title: 'Total Profit',
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffFFDEDE),
                            amount: controller.lossProfitOverviewModel.data
                                    ?.lossProfitInfo?.first.totalLoss ??
                                0,
                            title: 'Total Loss',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),

                //Expense & Income Overview
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Expense & Income',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18, fontWeight: FontWeight.w500),
                        ),

                        //Filter Dropdown
                        DropdownButtonHideUnderline(
                          child: DropdownButton2(
                            buttonStyleData:
                                ButtonStyleData(padding: EdgeInsets.zero),
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14, color: AcnooAppColors.k03),
                            dropdownStyleData: DropdownStyleData(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            customButton: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              width: 122,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    controller.selectedIncomeExpenseFilter,
                                    textAlign: TextAlign.end,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    UniconsLine.angle_down,
                                    color: AcnooAppColors.k03,
                                  )
                                ],
                              ),
                            ),
                            value: controller.selectedIncomeExpenseFilter,
                            items: controller.filters
                                .map(
                                  (e) => DropdownMenuItem(
                                    child: Text(e),
                                    value: e,
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              controller.selectedIncomeExpenseFilter = value!;
                              controller.incomeExpenseOverviewData(value);
                              controller.update();
                            },
                          ),
                        )
                      ],
                    ),
                    // SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffFFE7CB),
                            amount: controller.incomeExpenseOverviewModel.data
                                    ?.expenseInfo ??
                                0,
                            title: 'Total Expense',
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            bgColor: Color(0xffD6F1E0),
                            amount: controller.incomeExpenseOverviewModel.data
                                    ?.incomeInfo ??
                                0,
                            title: 'Total Income',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Private class for storing the spline area chart datapoints.
class _SplineAreaData {
  _SplineAreaData(this.year, this.y1);
  final double year;
  final double y1;
}
