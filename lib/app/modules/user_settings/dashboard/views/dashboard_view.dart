import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<DashboardController>(
      init: DashboardController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          leading: ((Get.arguments?['fromSettings'] as bool?) ?? false)
              ? null
              : const SizedBox(),
          leadingWidth: ((Get.arguments?['fromSettings'] as bool?) ?? false)
              ? null
              : 20.w,
          title: Text(LangKeys.dashBoard),
        ),
        body: AcnooScaffoldContainer(
          topBar: AcnooTopbarFilter(
              onSelectDate: (fromDate, toDate) {
                controller.fromDate = fromDate;
                controller.toDate = toDate;
                controller.overviewData();
                // controller.update();
              },
              selectedFilter: LangKeys.monthly //"Monthly",
              ),
          child: RefreshIndicator.adaptive(
            onRefresh: () async => await controller.overviewData(),
            child: SingleChildScrollView(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: RSizedBox(
                      height: 300,
                      child: Row(
                        children: [
                          Stack(
                            alignment: Alignment.topRight,
                            children: [
                              SfCartesianChart(
                                legend: const Legend(
                                  isVisible: false,
                                  opacity: 0.7,
                                ),
                                title: ChartTitle(
                                  text: LangKeys.salesOverview.tr,
                                  alignment: ChartAlignment.near,
                                ),
                                plotAreaBorderWidth: 0,
                                primaryXAxis: CategoryAxis(
                                    majorGridLines: MajorGridLines(width: 0),
                                    labelPlacement: LabelPlacement.onTicks),
                                primaryYAxis: NumericAxis(
                                    labelFormat: '{value}',
                                    axisLine: AxisLine(width: 0),
                                    majorTickLines: MajorTickLines(size: 0)),
                                series: <CartesianSeries<SplineAreaData,
                                    String>>[
                                  SplineAreaSeries<SplineAreaData, String>(
                                    dataSource: controller.splineAreaData,
                                    color:
                                        const Color.fromRGBO(75, 135, 185, 0.6),
                                    borderColor:
                                        const Color.fromRGBO(75, 135, 185, 1),
                                    name: 'Month',
                                    xValueMapper: (SplineAreaData sales, _) =>
                                        sales.year,
                                    yValueMapper: (SplineAreaData sales, _) =>
                                        sales.y1.toDouble(),
                                  )
                                ],
                                tooltipBehavior: TooltipBehavior(
                                    enable: true,
                                    activationMode: ActivationMode.singleTap,
                                    shouldAlwaysShow: true),
                              ),
                              // DropdownButtonHideUnderline(
                              //   child: DropdownButton2(
                              //     style: AcnooTextStyle.kSubtitleText.copyWith(
                              //         fontSize: 14, color: AcnooAppColors.k03),
                              //     dropdownStyleData: DropdownStyleData(
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(5),
                              //       ),
                              //     ),
                              //     customButton: Container(
                              //       padding:
                              //           const EdgeInsets.symmetric(vertical: 16),
                              //       width: 122,
                              //       child: Row(
                              //         mainAxisAlignment: MainAxisAlignment.end,
                              //         children: [
                              //           Text(
                              //             controller.selectedSalesGraphFilter,
                              //             textAlign: TextAlign.end,
                              //             style: AcnooTextStyle.kSubtitleText
                              //                 .copyWith(
                              //               fontSize: 14,
                              //               fontWeight: FontWeight.w500,
                              //             ),
                              //           ),
                              //           const RSizedBox(width: 6),
                              //           Icon(
                              //             UniconsLine.angle_down,
                              //             color: AcnooAppColors.k03,
                              //           )
                              //         ],
                              //       ),
                              //     ),
                              //     value: controller.selectedSalesGraphFilter,
                              //     items: controller.graphFilters
                              //         .map(
                              //           (e) => DropdownMenuItem(
                              //             child: Text(e),
                              //             value: e,
                              //           ),
                              //         )
                              //         .toList(),
                              //     onChanged: (value) async {
                              //       controller.selectedSalesGraphFilter = value!;
                              //       await controller.overviewData(value);
                              //     },
                              //   ),
                              // )
                            ],
                          ),
                          const RSizedBox(width: 10),
                          Stack(
                            alignment: Alignment.topRight,
                            children: [
                              SfCartesianChart(
                                legend: const Legend(
                                    isVisible: false, opacity: 0.7),
                                title: ChartTitle(
                                  text: LangKeys.purchaseOverview.tr,
                                  alignment: ChartAlignment.near,
                                ),
                                plotAreaBorderWidth: 0,
                                primaryXAxis: CategoryAxis(
                                  majorGridLines: MajorGridLines(width: 0),
                                  labelPlacement: LabelPlacement.onTicks,
                                ),
                                primaryYAxis: NumericAxis(
                                    labelFormat: '{value}',
                                    axisLine: AxisLine(width: 0),
                                    majorTickLines: MajorTickLines(size: 0)),
                                series: <CartesianSeries<SplineAreaData,
                                    String>>[
                                  SplineAreaSeries<SplineAreaData, String>(
                                    dataSource:
                                        controller.splineAreaPurchaseData,
                                    color:
                                        const Color.fromRGBO(75, 135, 185, 0.6),
                                    borderColor:
                                        const Color.fromRGBO(75, 135, 185, 1),
                                    name: 'Month',
                                    xValueMapper: (SplineAreaData sales, _) =>
                                        sales.year,
                                    yValueMapper: (SplineAreaData sales, _) =>
                                        sales.y1.toDouble(),
                                  )
                                ],
                                tooltipBehavior: TooltipBehavior(
                                    enable: true,
                                    activationMode: ActivationMode.singleTap,
                                    shouldAlwaysShow: true),
                              ),
                              // DropdownButtonHideUnderline(
                              //   child: DropdownButton2(
                              //     style: AcnooTextStyle.kSubtitleText.copyWith(
                              //         fontSize: 14, color: AcnooAppColors.k03),
                              //     dropdownStyleData: DropdownStyleData(
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(5),
                              //       ),
                              //     ),
                              //     customButton: Container(
                              //       padding:
                              //           const EdgeInsets.symmetric(vertical: 16),
                              //       width: 122,
                              //       child: Row(
                              //         mainAxisAlignment: MainAxisAlignment.end,
                              //         children: [
                              //           Text(
                              //             controller.selectedPurchaseGraphFilter,
                              //             textAlign: TextAlign.end,
                              //             style: AcnooTextStyle.kSubtitleText
                              //                 .copyWith(
                              //               fontSize: 14,
                              //               fontWeight: FontWeight.w500,
                              //             ),
                              //           ),
                              //           const RSizedBox(width: 6),
                              //           Icon(
                              //             UniconsLine.angle_down,
                              //             color: AcnooAppColors.k03,
                              //           )
                              //         ],
                              //       ),
                              //     ),
                              //     value: controller.selectedPurchaseGraphFilter,
                              //     items: controller.graphFilters
                              //         .map(
                              //           (e) => DropdownMenuItem(
                              //             child: Text(e),
                              //             value: e,
                              //           ),
                              //         )
                              //         .toList(),
                              //     onChanged: (value) async {
                              //       controller.selectedPurchaseGraphFilter =
                              //           value!;
                              //       await controller.purchaseGraphData(value);
                              //       controller.update();
                              //     },
                              //   ),
                              // )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  //Total Item & Category
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // 'Total Items & Category',
                        LangKeys.totalItemAndCategory.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const RSizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OverviewContainer(
                              bgColor: const Color(0xffD6F1E0),
                              amount: controller
                                      .overviewModel.value.dataa?.product ??
                                  0,
                              title: LangKeys.totalItems.tr, //'Total Items',
                              showCurrency: false,
                            ),
                          ),
                          const RSizedBox(width: 10),
                          Expanded(
                            child: OverviewContainer(
                              bgColor: const Color(0xffFFE7CB),
                              amount: controller.overviewModel.value.dataa
                                      ?.productcategory ??
                                  0,
                              title:
                                  LangKeys.itemCategory.tr, //'Item Category',
                              showCurrency: false,
                            ),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),
                    ],
                  ),

                  //Stock Value
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            // 'Stock Value',
                            LangKeys.stockValue.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      // const RSizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OverviewContainer(
                              bgColor: const Color(0xffB9FDEC),
                              // amount: controller.itemOverviewModel.data
                              //         ?.productInfo?.firstOrNull?.totalSalePrice ??
                              //     0,
                              amount: controller.overviewModel.value.dataa
                                      ?.productinfo?.totalPurchasePrice ??
                                  0,
                              title: LangKeys.stockValue.tr, //'Stock value',
                            ),
                          ),
                          const RSizedBox(width: 10),
                          Expanded(
                            child: OverviewContainer(
                              bgColor: Color(0xffFFD6E2),
                              // amount: int.parse(controller.itemOverviewModel.data
                              //         ?.productInfo?.firstOrNull?.totalQuantity ??
                              //     "0"),
                              amount: controller.overviewModel.value.dataa
                                      ?.lowstockitem ??
                                  0,
                              showCurrency: false,
                              title: LangKeys.lowStock.tr, //'Low stock',
                            ),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),
                    ],
                  ),

                  //Sales Overview
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            // 'Sales Overview',
                            LangKeys.salesOverview.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      // const RSizedBox(height: 16),
                      OverviewContainer(
                        amount: controller.overviewModel.value.dataa?.saleinfo
                                ?.firstOrNull?.grandTotal ??
                            0,
                        title: LangKeys.totalSales, //'Total Sales',
                      ),
                      const RSizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OverviewContainer(
                                amount: controller.overviewModel.value.dataa
                                        ?.saleinfo?.firstOrNull?.paidTotal ??
                                    0,
                                title: LangKeys.paidSale.tr //'Paid Sale',
                                ),
                          ),
                          const RSizedBox(width: 10),
                          Expanded(
                            child: OverviewContainer(
                              amount: controller.overviewModel.value.dataa
                                      ?.saleinfo?.firstOrNull?.dueTotal ??
                                  0,
                              title: LangKeys.dueSale.tr, //'Due Sale',
                            ),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),
                    ],
                  ),

                  //Purchase Overview
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            // 'Purchase Overview',
                            LangKeys.purchaseOverview.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      // const RSizedBox(height: 16),
                      OverviewContainer(
                          bgColor: Color(0xffD6F1E0),
                          amount: controller.overviewModel.value.dataa
                                  ?.purchaseinfo?.firstOrNull?.totalAmount ??
                              0,
                          title: LangKeys.totalPurchase.tr //'Total Purchase',
                          ),
                      const RSizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OverviewContainer(
                                bgColor: const Color(0xffD6F1E0),
                                amount: controller
                                        .overviewModel
                                        .value
                                        .dataa
                                        ?.purchaseinfo
                                        ?.firstOrNull
                                        ?.paidTotal ??
                                    0,
                                title:
                                    LangKeys.paidPurchase.tr //'Paid Purchase',
                                ),
                          ),
                          const RSizedBox(width: 10),
                          Expanded(
                            child: OverviewContainer(
                              bgColor: const Color(0xffD6F1E0),
                              amount: controller.overviewModel.value.dataa
                                      ?.purchaseinfo?.firstOrNull?.dueTotal ??
                                  0,
                              title: LangKeys.duePurchase.tr, //'Due Purchase',
                            ),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),
                    ],
                  ),

                  //Loss / Profit Overview
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            // 'Profit & Loss Overview',
                            LangKeys.profitAndLossOverview.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      // const RSizedBox(height: 16),
                      OverviewContainer(
                          bgColor: Color(0xffC5FDBF),
                          amount: controller
                                  .overviewModel.value.dataa?.grossTotal ??
                              0,
                          title: LangKeys.grossProfit.tr //'Gross Profit',
                          ),
                      const RSizedBox(height: 10),

                      Row(
                        children: [
                          Expanded(
                            child: OverviewContainer(
                                bgColor: Color(0xffFFE7CB),
                                amount: controller
                                        .overviewModel
                                        .value
                                        .dataa
                                        ?.lossprofit
                                        ?.firstOrNull
                                        ?.totalProfit ??
                                    0,
                                title: LangKeys.totalProfit.tr //'Total Profit',
                                ),
                          ),
                          const RSizedBox(width: 10),
                          Expanded(
                            child: OverviewContainer(
                                bgColor: const Color(0xffFFDEDE),
                                amount: controller.overviewModel.value.dataa
                                        ?.lossprofit?.firstOrNull?.totalLoss ??
                                    0,
                                title: LangKeys.totalLoss.tr //'Total Loss',
                                ),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),
                    ],
                  ),

                  //Expense & Income Overview
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            // 'Expense & Income',
                            LangKeys.expenseAndIncome.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      // const RSizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OverviewContainer(
                              bgColor: const Color(0xffFFE7CB),
                              amount: controller
                                      .overviewModel
                                      .value
                                      .dataa
                                      ?.incomeexpense
                                      ?.firstOrNull
                                      ?.expenseinfo ??
                                  0,
                              title:
                                  LangKeys.totalExpense.tr, //'Total Expense',
                            ),
                          ),
                          const RSizedBox(width: 10),
                          Expanded(
                            child: OverviewContainer(
                              bgColor: const Color(0xffD6F1E0),
                              amount: controller
                                      .overviewModel
                                      .value
                                      .dataa
                                      ?.incomeexpense
                                      ?.firstOrNull
                                      ?.incomeinfo ??
                                  0,
                              title: LangKeys.totalIncome.tr, //'Total Income',
                            ),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),
                    ],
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

/// Private class for storing the spline area chart datapoints.
class SplineAreaData {
  SplineAreaData(this.year, this.y1);
  final String year;
  final double y1;
}
