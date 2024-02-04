import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../../quick_access/due/model/due_model.dart';
import '../../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/due_list_report_controller.dart';

class DueListReportView extends StatelessWidget {
  const DueListReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DueListReportController>(
      init: DueListReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Due List Report'),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  InkWell(
                    onTap: () async {
                      // var data = await GenerateExcelReport()
                      //     .generateSellReport(controller.salesList);
                      // await Share.shareXFiles([XFile(data)],
                      //     text: 'Sale Report');
                    },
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
                    // onTap: controller.getPdfSalesReport,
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
                      child: Image.asset(
                          'assets/images/acnoo_assets/pdf_icon.png'),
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
              AcnooTopbarFilter(
                onSelectDate: (fromDate, toDate) {
                  controller.fromDate = fromDate;
                  controller.toDate = toDate;
                  controller.pagingController.refresh();
                },
              ),

              //SearchField
              Padding(
                padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
                child: AcnooSearchInputField(
                  onFilterTap: () => showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    context: context,
                    builder: (context) => AcnooFilterBottomSheet<String?>(
                      filters: [
                        AcnooCustomFilters(
                          title: 'Party Type',
                          filterItems: controller.filters.entries
                              .map(
                                (filter) => DropdownMenuItem<String?>(
                                  child: Text(filter.key),
                                  value: filter.value,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      selectedValues: {'Party Type': controller.selectedFilter},
                      onChanged: (value) {
                        controller.selectedFilter = value?['Party Type'];
                        controller.pagingController.refresh();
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
            onRefresh: () =>
                Future.sync(() => controller.pagingController.refresh()),
            child: PagedListView(
              pagingController: controller.pagingController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<DueData?>(
                itemBuilder: (context, transactionInfo, index) =>
                    TransactionInfoWidget(
                  customerName: transactionInfo?.party?.name,
                  transactionID: transactionInfo?.invoiceNumber ?? '',
                  totalAmount: transactionInfo?.totalAmount ?? 0,
                  paidAmount: transactionInfo?.totalPaidAmount ?? 0,
                  dueAmount: transactionInfo?.dueAmount ?? 0,
                  dateTime: transactionInfo?.invoiceDate,
                  status: "Due",
                  customOptions: ["Collect", "History"],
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
