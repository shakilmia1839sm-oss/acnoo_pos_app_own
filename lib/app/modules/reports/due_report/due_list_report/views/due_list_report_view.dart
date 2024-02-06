import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/due_list_report_controller.dart';

class DueListReportView extends StatelessWidget {
  const DueListReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<DueListReportController>(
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
                        'assets/images/acnoo_assets/sheet_icon.png',
                      ),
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
              //Overview Containers
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.salesDue,
                      title: 'Sales Due',
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.purchaseDue,
                      title: 'Purchase Due',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                ],
              ),
              const Gap(16),

              //SearchField
              AcnooSearchInputField(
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
                    onChanged: (value) async {
                      controller.selectedFilter = value?['Party Type'];
                      await controller.getDueList();
                    },
                  ),
                ),
                onChanged: (value) async {
                  controller.searchController.text = value;
                  await controller.getDueList();
                },
              ),
            ],
          ).paddingOnly(top: 20, left: 20, right: 20),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: controller.dueList.length,
                  itemBuilder: (context, index) {
                    final transactionInfo = controller.dueList[index];

                    return TransactionInfoWidget(
                      customerName: transactionInfo.party?.name,
                      transactionID: transactionInfo.invoiceNumber ?? '',
                      totalAmount: transactionInfo.totalAmount ?? 0,
                      paidAmount: transactionInfo.totalPaidAmount ?? 0,
                      dueAmount: transactionInfo.dueAmount ?? 0,
                      dateTime: transactionInfo.invoiceDate,
                      status: "Due",
                      customOptions: ["Collect", "History"],
                      showOptions: false,
                    );
                  },
                ),
        ),
      ),
    );
  }
}
