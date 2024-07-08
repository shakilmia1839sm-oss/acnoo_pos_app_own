import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/purchase_report_controller.dart';

class PurchaseReportView extends StatelessWidget {
  const PurchaseReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<PurchaseReportController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title:  Text(LangKeys.purchaseReport.tr),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: _screenYPadding,
                ),
                child: Row(
                  children: [
                    ReportGenBtn.excelIcon(
                      onTap: controller.getPdfPurchaseReportExcel,
                    ),
                    const RSizedBox(width: 16),
                    ReportGenBtn.pdfIcon(
                      onTap: controller.getPdfPurchaseReport,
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
                        amount: controller.totalPurchaseAmount,
                        title: LangKeys.purchaseAmount.tr,
                        bgColor: Color(0xffD7FFEE),
                      ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.totalPurchaseDue,
                        title: LangKeys.dueAmount.tr,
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
                      builder: (context) => AcnooFilterBottomSheet(
                        filters: [
                          // Party Type Filter
                          AcnooCustomFilters(
                            keyName: 'purchase_type',
                            title: LangKeys.purchaseType.tr,
                            filterItems: controller.filters.entries
                                .map((e) => DropdownMenuItem(
                                      child: Text(e.key),
                                      value: e.value,
                                    ))
                                .toList(),
                          )
                        ],
                        selectedValues: {
                          "purchase_type": controller.selectedPurchaseType,
                        },
                        onChanged: (value) {
                          controller.selectedPurchaseType =
                              value?['purchase_type'];
                          controller.pagingController.refresh();
                        },
                      ),
                    ),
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
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                builderDelegate: PagedChildBuilderDelegate<PurchaseData>(
                  itemBuilder: (context, item, index) {
                    final _hasReturn = item.returnStatus != null;

                    return TransactionOverviewCard(
                      customerName: item.party?.name,
                      showMultiStatus: true,
                      multiStatus: [
                        // Check if Paid or Due
                        ((item.payableDueAmount ?? 0) <= 0) ? LangKeys.paid.tr : LangKeys.due.tr,
                        // Check if has return
                        if (_hasReturn) item.returnStatus!.displayTag!,
                      ],
                      status: <String, Color>{
                        LangKeys.paid.tr: AcnooAppColors.k09,
                        LangKeys.due.tr: AcnooAppColors.k05,
                        LangKeys.returns.tr: AcnooAppColors.k07,
                        LangKeys.fullReturn.tr: AcnooAppColors.k07,
                      },
                      invoiceNumber:
                          (item.prefix != null && item.invoice != null)
                              ? "${item.prefix}${item.invoice}"
                              : 'N/A',
                      invoiceDate: item.purchaseDate!,
                      calcValues: <String, num>{
                        LangKeys.total.tr: item.grandTotal ?? 0,
                        LangKeys.paid.tr: ((item.grandTotal ?? 0) -
                            (item.payableDueAmount ?? 0)),
                        LangKeys.due.tr: item.payableDueAmount ?? 0,
                      },
                      calcValuesStyle: <String, TextStyle?>{
                        LangKeys.due.tr: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AcnooAppColors.k05,
                              fontWeight: FontWeight.w500,
                            )
                      },
                      customActionWidget: [
                        DefaultTransactionAction<String>(
                          showDotMenu: false,
                          onPrint: () => Get.toNamed(
                            '/invoice-print-setting',
                            arguments: {'invoiceData': item},
                          ),
                          onShare: () async {
                            final _path =
                                await controller.handleGeneratingInvoice(item);

                            if (_path != null) {
                              final result = await Share.shareXFiles(
                                  [XFile(_path)],
                                  text: LangKeys.invoice.tr);

                              if (result.status == ShareResultStatus.success) {
                                print('Thank you for sharing the invoice!');
                              }
                            } else {
                              return showScaffoldToast(
                                context: context,
                                message:
                                    LangKeys.someThingWentWrongPleaseTryAgain.tr,
                              );
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
