import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../data/business/sales/sale_loss_profit_model.dart' as slp;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/loss_profit_controller.dart';

class LossProfitView extends StatelessWidget {
  const LossProfitView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<LossProfitController>(
      init: LossProfitController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Loss/Profit Details'),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(
                    onTap: controller.getPdfReturnPurchaseReportExcel,
                  ),
                  const RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(
                    onTap: controller.getPdfLossProfitReport,
                  )
                  /*
                  const RSizedBox(width: 16),
                  ReportGenBtn.printerIcon()
                  */
                ],
              ),
            ),
          ],
        ),
        //Action Button
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async =>
              await Get.toNamed('/add-sales', arguments: {"isEditMode": false})
                  ?.then((value) => controller.update()),
          label: Text('+ New Sales'),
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

              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.totalProfit.value,
                      title: 'Total Profit',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.totalLoss.value.abs(),
                      title: 'Total Loss',
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                ],
              ).marginOnly(left: 20, right: 20, top: 14),

              //Search Field
              Padding(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 12),
                child: AcnooSearchInputField(
                  controller: controller.searchController,
                  showFilterSuffix: false,
                  onChanged: (value) => controller.pagingController.refresh(),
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
              padding: EdgeInsets.only(bottom: 80),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<slp.LossProfit>(
                itemBuilder: (context, item, index) => TransactionOverviewCard(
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
                    "Profit": Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
