import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../data/business/sales/sale/return_sales_model.dart' as rSm;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/return_sales_report_controller.dart';

class ReturnSalesReportView extends StatelessWidget {
  const ReturnSalesReportView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<ReturnSalesReportController>(
      init: ReturnSalesReportController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(LangKeys.returnSalesReport.tr),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: _screenYPadding,
                ),
                child: Row(
                  children: [
                    ReportGenBtn.excelIcon(
                      onTap: controller.getPdfReturnSaleReportExcel,
                    ),
                    const RSizedBox(width: 16),
                    ReportGenBtn.pdfIcon(
                      onTap: () async {
                        final _path =
                            await controller.getPdfReturnSalesReport();
                        if (_path == null) {
                          return showScaffoldToast(
                            context: context,
                            message:
                                LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
                          );
                        }

                        await Share.shareXFiles(
                          [XFile(_path)],
                          text: LangKeys.saleReturnReport.tr,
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
                //Filters
                AcnooTopbarFilter(
                  onSelectDate: (fromDate, toDate) {
                    controller.fromDate = fromDate;
                    controller.toDate = toDate;
                    controller.pagingController.refresh();
                  },
                ),

                //Overview Card
                Obx(
                  () => OverviewContainer(
                    amount: controller.totalSaleReturn.value,
                    title: LangKeys.totalReturn.tr,
                    bgColor: const Color(0xffFFD9D9),
                  ).marginOnly(
                    left: _screenXPadding.w,
                    right: _screenXPadding.w,
                    top: _screenYPadding.h,
                  ),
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
                    onFilterTap: () async => await showModalBottomSheet(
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
                            keyName: 'sale_type',
                            title: LangKeys.salesType.tr,
                            filterItems: controller.filters.entries
                                .map((e) => DropdownMenuItem(
                                      child: Text(e.key),
                                      value: e.value,
                                    ))
                                .toList(),
                          )
                        ],
                        selectedValues: {
                          "sale_type": controller.selectedSaleType,
                        },
                        onChanged: (value) {
                          controller.selectedSaleType = value?['sale_type'];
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
              onRefresh: () async => await Future.sync(
                () => controller.pagingController.refresh(),
              ),
              child: PagedListView(
                pagingController: controller.pagingController,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                builderDelegate: PagedChildBuilderDelegate<rSm.SaleReturnData>(
                  itemBuilder: (context, item, index) {
                    return TransactionOverviewCard(
                      customerName: item.party?.name,
                      currentStatus: LangKeys.returns.tr,
                      status: <String, Color>{
                        LangKeys.paid.tr: AcnooAppColors.k09,
                        LangKeys.due.tr: AcnooAppColors.k05,
                        LangKeys.returns.tr: AcnooAppColors.k07,
                      },
                      invoiceNumber:
                          (item.prefix != null && item.invoice != null)
                              ? "${item.prefix}${item.invoice}"
                              : 'N/A',
                      invoiceDate: item.returnDate!,
                      calcValues: <String, num>{
                        LangKeys.total.tr: item.grandTotal ?? 0,
                        LangKeys.paid.tr: item.paidAmount ?? 0,
                        LangKeys.returns.tr: item.paidAmount ?? 0,
                      },
                      calcValuesStyle: <String, TextStyle?>{
                        LangKeys.returns.tr:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w500,
                                )
                      },
                      customActionWidget: [
                        DefaultTransactionAction(
                          showDotMenu: false,
                          onPrint: () async {
                            /*
                            final _path =
                                await controller.handleGeneratingInvoice(item);

                            if (_path == null) {
                              return showScaffoldToast(
                                context: context,
                                message: LangKeys
                                    .unableToGeneratePdfPleaseTryAgain.tr,
                              );
                            }
                            */
                            await Get.toNamed(
                              '/invoice-print-setting',
                              arguments: {
                                // 'pdfPath': _path,
                                // 'force_pdf': true,
                                'invoiceData': item
                              },
                            );
                          },
                          onShare: () async {
                            final _path =
                                await controller.handleGeneratingInvoice(item);

                            if (_path == null) {
                              return showScaffoldToast(
                                context: context,
                                message: LangKeys
                                    .unableToGeneratePdfPleaseTryAgain.tr,
                              );
                            }

                            await Share.shareXFiles(
                              [XFile(_path)],
                              text: LangKeys.returnSalesReport.tr,
                            );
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
