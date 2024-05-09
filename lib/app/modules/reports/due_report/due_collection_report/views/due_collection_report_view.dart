import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/due_collection_report_controller.dart';

class DueCollectionReportView extends StatelessWidget {
  const DueCollectionReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<DueCollectionReportController>(
      init: DueCollectionReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Due Collection Report'),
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
                    onTap: () async {
                      final _path = await controller.getPdfDueCollectionReport(
                        reportList: controller.dueCollectionList,
                      );

                      if (_path == null) {
                        return showScaffoldToast(
                          context: context,
                          message: 'Unable to generate pdf! please try again.',
                        );
                      }

                      await Share.shareXFiles(
                        [XFile(_path)],
                        text: 'Due Collection Report',
                      );
                    },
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

                  /*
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
                  */
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              // Date Filter
              AcnooTopbarFilter(
                onSelectDate: (fromDate, toDate) async {
                  controller.fromDate = fromDate;
                  controller.toDate = toDate;
                  await controller.getDueCollectionList();
                },
              ),

              // Overview
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.salesDue,
                      title: 'Customer',
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.purchaseDue,
                      title: 'Supplier',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                ],
              ).marginOnly(left: 20, right: 20, top: 12),

              //SearchField
              Padding(
                padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
                child: AcnooSearchInputField(
                  controller: controller.searchController,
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
                        await controller.getDueCollectionList();
                      },
                    ),
                  ),
                  onChanged: (_) async =>
                      await controller.getDueCollectionList(),
                ),
              ),
            ],
          ),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.dueCollectionList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: 'No Data Found')
                  : ListView.builder(
                      itemCount: controller.dueCollectionList.length,
                      itemBuilder: (context, index) {
                        final item = controller.dueCollectionList[index];

                        return TransactionOverviewCard(
                          customerName: item.party?.name,
                          currentStatus: item.purchaseDate == null
                              ? "Collection"
                              : "Payment",
                          status: <String, Color>{
                            "Collection": AcnooAppColors.k09,
                            "Payment": AcnooAppColors.k05,
                          },
                          invoiceNumber:
                              (item.prefix != null && item.invoice != null)
                                  ? "${item.prefix}${item.invoice}"
                                  : 'N/A',
                          invoiceDate: item.saleDate ??
                              item.purchaseDate ??
                              DateTime.now(),
                          calcValues: <String, num>{
                            "Total": item.dueAmount ?? 0,
                            // if ((item.saleDetailsSumProfit ?? 0) > 0)
                            "Paid": (item.dueAmount ?? 0) -
                                (item.payableDueAmount ?? 0),
                            // if ((item.saleDetailsSumLoss ?? 0) > 0)
                            "Due": item.payableDueAmount ?? 0,
                          },
                          calcValuesStyle: <String, TextStyle?>{
                            "Due": Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AcnooAppColors.k05,
                                  fontWeight: FontWeight.w500,
                                )
                          },
                          customActionWidget: [
                            DefaultTransactionAction(
                              showDotMenu: false,
                              onPrint: () async {
                                final _path =
                                    await controller.getPdfDueCollectionReport(
                                  reportList: [item],
                                );

                                if (_path == null) {
                                  return showScaffoldToast(
                                    context: context,
                                    message:
                                        'Unable to generate pdf! please try again.',
                                  );
                                }
                                await Get.toNamed(
                                  '/invoice-print-setting',
                                  arguments: {'pdfPath': _path},
                                );
                              },
                              onShare: () async {
                                final _path =
                                    await controller.getPdfDueCollectionReport(
                                  reportList: [item],
                                );

                                if (_path == null) {
                                  return showScaffoldToast(
                                    context: context,
                                    message:
                                        'Unable to generate pdf! please try again.',
                                  );
                                }

                                await Share.shareXFiles(
                                  [XFile(_path)],
                                  text: 'Due Collection Report',
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
