import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_date_filter_dropdown.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/sales_list_controller.dart';

class SalesListView extends StatelessWidget {
  const SalesListView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<SalesListController>(
      init: SalesListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(LangKeys.salesList.tr),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: _screenYPadding,
                ),
                child: Row(
                  children: [
                    ReportGenBtn.excelIcon(
                      onTap: controller.getPdfSaleReportExcel,
                    ),
                    const RSizedBox(width: 16),
                    ReportGenBtn.pdfIcon(
                      onTap: controller.getPdfSalesReport,
                    ),
                    const RSizedBox(width: 16),
                    AcnooDateFilterDropdown(
                      onChanged: ({fromDate, toDate}) {
                        controller.fromDate = fromDate;
                        controller.toDate = toDate;
                        controller.pagingController.refresh();
                      },
                    ),
                  ],
                ),
              )
            ],
          ),

          //Action Button
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async => await Get.toNamed('/add-sales',
                arguments: {"isEditMode": false})?.then(
              (value) => controller.update(),
            ),
            label: Text('+ ${LangKeys.addNew.tr}'),
          ),

          body: AcnooScaffoldContainer(
            topBar: Column(
              children: [
                //Overview Containers
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: OverviewContainer(
                          amount: controller.totalSale.value,
                          title: LangKeys.totalSale.tr,
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                      const RSizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: controller.totalDue.value,
                          title: LangKeys.totalDue.tr,
                          bgColor: Color(0xffFFD9D9),
                        ),
                      ),
                      const RSizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: controller.totalReturn.value,
                          title: LangKeys.totalReturn.tr,
                          bgColor: Color(0xffFFECD7),
                        ),
                      ),
                    ],
                  ),
                ),
                const RSizedBox(height: 16),

                //SearchField
                AcnooSearchInputField(
                  controller: controller.searchController,
                  onFilterTap: () => showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30.r),
                      ),
                    ),
                    context: context,
                    builder: (context) => AcnooFilterBottomSheet<String?>(
                      filters: [
                        AcnooCustomFilters(
                          title: '${LangKeys.salesType}*',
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
                      selectedValues: {
                        'Sales Type*': controller.selectedFilter
                      },
                      onChanged: (value) {
                        controller.selectedFilter = value?['Sales Type*'];
                        controller.pagingController.refresh();
                      },
                    ),
                  ),
                  onChanged: (_) => controller.pagingController.refresh(),
                ),
              ],
            ).paddingOnly(
              top: _screenYPadding.h,
              left: _screenXPadding.w,
              right: _screenXPadding.w,
            ),
            child: RefreshIndicator.adaptive(
              onRefresh: () async => await Future.sync(
                () => controller.pagingController.refresh(),
              ),
              child: PagedListView(
                pagingController: controller.pagingController,
                padding: REdgeInsets.only(bottom: 80),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                builderDelegate: PagedChildBuilderDelegate<SaleData>(
                    itemBuilder: (context, item, index) {
                  final _hasReturn = item.returnStatus != null;

                  final _hasDue = (item.payableDueAmount ?? 0) > 0;
                  final _fullReturn =
                      item.returnStatus == ReturnStatus.FullReturn;

                  return TransactionOverviewCard(
                    customerName:
                        item.party == null ? 'Cash' : item.party?.name,
                    showMultiStatus: true,
                    multiStatus: [
                      // Check if Paid or Due
                      ((item.payableDueAmount ?? 0) <= 0)
                          ? LangKeys.paid.tr
                          : LangKeys.due.tr,

                      // Check if has return
                      if (_hasReturn) item.returnStatus!.displayTag!,
                    ],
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
                      LangKeys.paid.tr: item.paidAllAmount ?? 0,
                      LangKeys.due.tr: item.payableDueAmount ?? 0,
                    },
                    calcValuesStyle: <String, TextStyle?>{
                      LangKeys.due.tr:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AcnooAppColors.k05,
                                fontWeight: FontWeight.w500,
                              )
                    },
                    customActionWidget: [
                      DefaultTransactionAction<String>(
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
                        dotActions: [
                          if (_hasDue) "Receive",
                          if (!_fullReturn) "Return",
                          "Edit",
                        ]
                            .map<PopupMenuItem<String>>(
                              (e) => PopupMenuItem<String>(
                                child: Text(e),
                                value: e.toLowerCase(),
                              ),
                            )
                            .toList(),
                        onSelected: (value) async {
                          // Handle "receive" case
                          if (value == "receive") {
                            return controller.handleDueCollection(item);
                          }

                          // Handle "return" case
                          if (value == "return") {
                            if ((item.discount ?? 0) == 0) {
                              await Get.toNamed('/add-sale-return', arguments: {
                                'returnData': item,
                              })?.then((value) => controller.update());
                              return;
                            } else {
                              return showScaffoldToast(
                                context: context,
                                message:
                                    LangKeys.discountSaleCannotBeReturned.tr,
                              );
                            }
                          }
                          // Handle "edit" case
                          if (value == "edit") {
                            if (!_hasReturn) {
                              await Get.toNamed(
                                '/add-sales',
                                arguments: {
                                  "isEditMode": true,
                                  "editSalesValue": item,
                                },
                              )?.then((value) => controller.update());
                              return;
                            } else {
                              return showScaffoldToast(
                                context: context,
                                message: LangKeys.cannotEditReturnSale.tr,
                              );
                            }
                          }
                        },
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
