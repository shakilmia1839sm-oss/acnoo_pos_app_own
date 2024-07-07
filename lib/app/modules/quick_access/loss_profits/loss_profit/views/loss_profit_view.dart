import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../../services/language/lang_keys.dart';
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetX<LossProfitController>(
      init: LossProfitController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.profitAndLossDetails.tr),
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
          label: Text('+ ${LangKeys.newSales.tr}'),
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
                      title: LangKeys.totalProfit.tr,
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                  const RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.totalLoss.value.abs(),
                      title: LangKeys.totalLoss.tr,
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                ],
              ).marginOnly(
                left: _screenXPadding.w,
                right: _screenXPadding.w,
                top: _screenYPadding.h,
              ),

              //Search Field
              Padding(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: _screenYPadding,
                ),
                child: AcnooSearchInputField(
                  controller: controller.searchController,
                  showFilterSuffix: false,
                  onChanged: (value) => controller.pagingController.refresh(),
                ),
              ),
            ],
          ),
          child: RefreshIndicator.adaptive(
            onRefresh: () async => await Future.sync(
              () => controller.pagingController.refresh(),
            ),
            child: PagedListView(
              pagingController: controller.pagingController,
              padding: EdgeInsets.only(bottom: 80),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<slp.LossProfit>(
                itemBuilder: (context, item, index) => TransactionOverviewCard(
                  customerName: item.party?.name,
                  currentStatus: ((item.payableDueAmount ?? 0) <= 0)
                      ? LangKeys.paid.tr
                      : LangKeys.due.tr,
                  status: <String, Color>{
                    LangKeys.paid.tr: AcnooAppColors.k09,
                    LangKeys.due.tr: AcnooAppColors.k05,
                    LangKeys.returns.tr: AcnooAppColors.k07,
                    LangKeys.fullReturn.tr: AcnooAppColors.k07,
                  },
                  invoiceNumber: (item.prefix != null && item.invoice != null)
                      ? "${item.prefix}${item.invoice}"
                      : 'N/A',
                  invoiceDate: item.saleDate!,
                  calcValues: <String, num>{
                    LangKeys.total.tr: item.grandTotal ?? 0,
                    // if ((item.saleDetailsSumProfit ?? 0) > 0)
                    LangKeys.profit.tr: item.saleDetailsSumProfit ?? 0,
                    // if ((item.saleDetailsSumLoss ?? 0) > 0)
                    LangKeys.loss.tr: item.saleDetailsSumLoss ?? 0,
                  },
                  calcValuesStyle: <String, TextStyle?>{
                    LangKeys.profit.tr:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AcnooAppColors.k09,
                              fontWeight: FontWeight.w500,
                            ),
                    LangKeys.loss.tr:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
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
