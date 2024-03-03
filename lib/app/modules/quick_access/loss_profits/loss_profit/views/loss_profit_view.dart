import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/loss_profit_controller.dart';
import '../../../../../data/business/sales/sale_loss_profit_model.dart' as slp;

class LossProfitView extends StatelessWidget {
  const LossProfitView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<LossProfitController>(
      init: LossProfitController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Loss/Profit Details')),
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
                  showFilterSuffix: false,
                  onFilterTap: () => showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    context: context,
                    builder: (context) => AcnooFilterBottomSheet(
                      filters: [
                        // Party Type Filter
                        AcnooCustomFilters(
                          title: 'Sale Type',
                          filterItems: controller.filters.entries
                              .map((e) => DropdownMenuItem(
                                    child: Text(e.key),
                                    value: e.value,
                                  ))
                              .toList(),
                        )
                      ],
                      selectedValues: {
                        // "Sale Type": controller.selectedSaleType,
                      },
                      onChanged: (value) {
                        // controller.selectedSaleType = value?['Sale Type'];
                        // controller.pagingController.refresh();
                      },
                    ),
                  ),
                  onChanged: (value) {
                    controller.searchController.text = value;
                    controller.pagingController.refresh();
                  },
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
                  status: (item.payableDueAmount ?? 0) <= 0 ? "Paid" : "Due",
                  showOptions: false,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
