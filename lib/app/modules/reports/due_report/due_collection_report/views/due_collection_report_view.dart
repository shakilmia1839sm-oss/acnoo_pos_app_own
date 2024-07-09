import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetX<DueCollectionReportController>(
      init: DueCollectionReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.dueCollectionReport.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(
                    onTap: controller.getDueCollectionReportExcel,
                  ),
                  const RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(
                    onTap: () async {
                      final _path = await controller.getPdfDueCollectionReport(
                        reportList: controller.dueCollectionList,
                      );

                      if (_path == null) {
                        return showScaffoldToast(
                          context: context,
                          message:
                              LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
                        );
                      }

                      await Share.shareXFiles(
                        [XFile(_path)],
                        text: LangKeys.dueCollectionReport.tr,
                      );
                    },
                  ),

                  /*
                  const RSizedBox(width: 16),
                  ReportGenBtn.printerIcon()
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
                      title: LangKeys.customer.tr,
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                  const RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.purchaseDue,
                      title: LangKeys.supplier.tr,
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                ],
              ).marginOnly(
                left: _screenXPadding.w,
                right: _screenXPadding.w,
                top: _screenYPadding.h,
              ),

              //SearchField
              Padding(
                padding: REdgeInsets.fromLTRB(
                  _screenXPadding,
                  _screenYPadding,
                  _screenXPadding,
                  _screenYPadding,
                ),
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
                          keyName: 'party_type',
                          title: LangKeys.partyTypes.tr,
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
                      selectedValues: {'party_type': controller.selectedFilter},
                      onChanged: (value) async {
                        controller.selectedFilter = value?['party_type'];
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
              ? const Center(child: CircularProgressIndicator())
              : controller.dueCollectionList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: LangKeys.noDataFound.tr)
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
                            LangKeys.collection.tr: AcnooAppColors.k09,
                            LangKeys.payment.tr: AcnooAppColors.k05,
                          },
                          invoiceNumber:
                              (item.prefix != null && item.invoice != null)
                                  ? "${item.prefix}${item.invoice}"
                                  : 'N/A',
                          invoiceDate: item.saleDate ??
                              item.purchaseDate ??
                              DateTime.now(),
                          calcValues: <String, num>{
                            LangKeys.total.tr: item.dueAmount ?? 0,
                            // if ((item.saleDetailsSumProfit ?? 0) > 0)
                            LangKeys.paid.tr: (item.dueAmount ?? 0) -
                                (item.payableDueAmount ?? 0),
                            // if ((item.saleDetailsSumLoss ?? 0) > 0)
                            LangKeys.due.tr: item.payableDueAmount ?? 0,
                          },
                          calcValuesStyle: <String, TextStyle?>{
                            LangKeys.due.tr: Theme.of(context)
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
                                    message: LangKeys
                                        .unableToGeneratePdfPleaseTryAgain.tr,
                                  );
                                }
                                await Get.toNamed(
                                  '/invoice-print-setting',
                                  arguments: {
                                    'pdfPath': _path,
                                    'force_pdf': true,
                                  },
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
                                    message: LangKeys
                                        .unableToGeneratePdfPleaseTryAgain.tr,
                                  );
                                }

                                await Share.shareXFiles(
                                  [XFile(_path)],
                                  text: LangKeys.dueCollectionReport.tr,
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
