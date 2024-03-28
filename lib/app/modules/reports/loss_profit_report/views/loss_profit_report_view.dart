import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/loss_profit_report_controller.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../data/business/sales/sale_loss_profit_model.dart' as slp;

class LossProfitReportView extends StatelessWidget {
  const LossProfitReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LossProfitReportController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: Text('Loss/Profit Report'),
              actions: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      InkWell(
                        child: Container(
                          height: 30.fWidth(_size),
                          width: 30.fWidth(_size),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            // color: AcnooAppColors.kWhite.withOpacity(0.05),
                            border: Border.all(
                              color: AcnooAppColors.kWhite,
                              width: 1.2,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Image.asset(
                            'assets/images/acnoo_assets/sheet_icon.png',
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      InkWell(
                        onTap: controller.getPdfLossProfitReport,
                        child: Container(
                          height: 30.fWidth(_size),
                          width: 30.fWidth(_size),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AcnooAppColors.kWhite,
                              width: 1.2,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Image.asset(
                            'assets/images/acnoo_assets/pdf_icon.png',
                          ),
                        ),
                      ),

                      /*
                      SizedBox(width: 16),
                      InkWell(
                        child: Container(
                          height: 30.fWidth(_size),
                          width: 30.fWidth(_size),
                          padding: EdgeInsets.all(5),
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
                            'assets/images/acnoo_assets/printer_icon.png',
                          ),
                        ),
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
                    ).marginOnly(left: 20, right: 20, top: 14),
                  ),

                  //Search Field
                  Padding(
                    padding: EdgeInsets.fromLTRB(24, 16, 24, 12),
                    child: AcnooSearchInputField(
                      showFilterSuffix: false,
                      onChanged: (value) {
                        controller.searchController.text = value;
                        controller.pagingController.refresh();
                      },
                    ),
                  ),
                ],
              ),
              child: RefreshIndicator.adaptive(
                onRefresh: () =>
                    Future.sync(() => controller.pagingController.refresh()),
                child: PagedListView(
                  pagingController: controller.pagingController,
                  padding: EdgeInsets.only(bottom: 80),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  builderDelegate: PagedChildBuilderDelegate<slp.LossProfit>(
                    itemBuilder: (context, item, index) => LossProfitInfoWidget(
                      customerName: item.party?.name,
                      totalAmount: item.grandTotal,
                      profitAmount: item.saleDetailsSumProfit,
                      lossAmount: item.saleDetailsSumLoss,
                      transactionID: item.invoice,
                      dateTime: item.saleDate,
                      onTap: () => Get.toNamed(
                        '/loss-profit-info',
                        arguments: {'data': item},
                      ),
                      status:
                          (item.payableDueAmount ?? 0) <= 0 ? "Paid" : "Due",
                      showOptions: false,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
