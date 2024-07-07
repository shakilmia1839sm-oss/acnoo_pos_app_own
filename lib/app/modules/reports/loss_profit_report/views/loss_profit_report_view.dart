import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../data/business/sales/sale_loss_profit_model.dart' as slp;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/loss_profit_report_controller.dart';

class LossProfitReportView extends StatelessWidget {
  const LossProfitReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<LossProfitReportController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Profit & Loss Report'),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(
                    onTap: controller.getPdfReturnPurchaseReportExcel,
                  ),
                  const RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(
                    onTap: controller.getPdfLossProfitReport,
                  ),

                  /*
                  const RSizedBox(width: 16),
                  ReportGenBtn.printerIcon(
                    onTap: controller.getPdfLossProfitReport,
                  ),
                  */
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              //Filters
              AcnooTopbarFilter(
                onSelectDate: (fromDate, toDate) {
                  controller.fromDate = fromDate;
                  controller.toDate = toDate;
                  controller.pagingController.refresh();
                },
              ),

              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.totalProfit.value,
                        title: 'Total Profit',
                        bgColor: Color(0xffD7FFEE),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.totalLoss.value.abs(),
                        title: 'Total Loss',
                        bgColor: Color(0xffFFD9D9),
                      ),
                    ),
                  ],
                ).marginOnly(
                  left: _screenXPadding.w,
                  right: _screenXPadding.w,
                  top: _screenYPadding.h,
                ),
              ),

              //Search Field
              Padding(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 12),
                child: AcnooSearchInputField(
                  controller: controller.searchController,
                  showFilterSuffix: false,
                  onChanged: (_) => controller.pagingController.refresh(),
                ),
              ),
            ],
          ),
          child: RefreshIndicator.adaptive(
            onRefresh: () => Future.sync(
              () => controller.pagingController.refresh(),
            ),
            child: PagedListView(
              pagingController: controller.pagingController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<slp.LossProfit>(
                itemBuilder: (context, item, index) {
                  return TransactionOverviewCard(
                    customerName: item.party?.name,
                    currentStatus:
                        ((item.payableDueAmount ?? 0) <= 0) ? "Paid" : "Due",
                    status: <String, Color>{
                      "Paid": AcnooAppColors.k09,
                      "Due": AcnooAppColors.k05,
                      "Return": AcnooAppColors.k07,
                      "Full Return": AcnooAppColors.k07,
                    },
                    invoiceNumber: (item.prefix != null && item.invoice != null)
                        ? "${item.prefix}${item.invoice}"
                        : 'N/A',
                    invoiceDate: item.saleDate!,
                    calcValues: <String, num>{
                      "Total": item.grandTotal ?? 0,
                      // if ((item.saleDetailsSumProfit ?? 0) > 0)
                      "Profit": item.saleDetailsSumProfit ?? 0,
                      // if ((item.saleDetailsSumLoss ?? 0) > 0)
                      "Loss": item.saleDetailsSumLoss ?? 0,
                    },
                    calcValuesStyle: <String, TextStyle?>{
                      "Profit":
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AcnooAppColors.k09,
                                fontWeight: FontWeight.w500,
                              ),
                      "Loss": Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AcnooAppColors.k05,
                            fontWeight: FontWeight.w500,
                          )
                    },
                    onTap: () => Get.toNamed(
                      '/loss-profit-info',
                      arguments: {'data': item},
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
