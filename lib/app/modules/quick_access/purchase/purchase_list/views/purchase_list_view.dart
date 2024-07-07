import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_date_filter_dropdown.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/purchase_list_controller.dart';

class PurchaseListView extends StatelessWidget {
  const PurchaseListView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<PurchaseListController>(
      init: PurchaseListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(LangKeys.purchaseList.tr),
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
                    RSizedBox.horizontal(16),
                    ReportGenBtn.printerIcon()
                    */

                    const RSizedBox(width: 16),
                    AcnooDateFilterDropdown(
                      onChanged: ({fromDate, toDate}) {
                        controller.fromDate = fromDate;
                        controller.toDate = toDate;
                        controller.pagingController.refresh();
                      },
                    )
                  ],
                ),
              )
            ],
          ),

          //Action Button
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async =>
                await Get.toNamed('/add-purchase', arguments: {
              "isEditMode": false,
            })?.then((value) => controller.pagingController.refresh()),
            label: Text('+ ${LangKeys.addPurchase.tr}'),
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
                          amount: controller.totalPurchase.value,
                          title: LangKeys.totalPurchase.tr,
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                      const RSizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: controller.totalDue.value,
                          title: LangKeys.duePurchase.tr,
                          bgColor: Color(0xffFFD9D9),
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
                        top: Radius.circular(30),
                      ),
                    ),
                    context: context,
                    builder: (context) => AcnooFilterBottomSheet(
                      filters: [
                        // Party Type Filter
                        AcnooCustomFilters(
                          title: LangKeys.purchaseType.tr,
                          keyName: 'purchase_type',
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
              ],
            ).paddingOnly(
              top: _screenYPadding.h,
              left: _screenXPadding.w,
              right: _screenXPadding.w,
            ),
            child: RefreshIndicator.adaptive(
              onRefresh: () =>
                  Future.sync(() => controller.pagingController.refresh()),
              child: PagedListView(
                pagingController: controller.pagingController,
                padding: REdgeInsets.only(bottom: 80),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                builderDelegate: PagedChildBuilderDelegate<PurchaseData>(
                    itemBuilder: (context, item, index) {
                  final _hasReturn = item.returnStatus != null;

                  final _hasDue = (item.payableDueAmount ?? 0) > 0;
                  final _fullReturn =
                      item.returnStatus == ReturnStatus.FullReturn;

                  return TransactionOverviewCard(
                    customerName: item.party?.name,
                    showMultiStatus: true,
                    multiStatus: [
                      // Check if Paid or Due
                      ((item.payableDueAmount ?? 0) <= 0)
                          ? LangKeys.paid.tr
                          : LangKeys.due.tr,
                      // ((item.payableDueAmount ?? 0) <= 0) ? "Paid" : "Due",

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
                    invoiceDate: item.purchaseDate!,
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
                              print(LangKeys.thankYouForSharingThisInvoice.tr);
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
                          if (_hasDue) "Payment",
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
                          if (value == "payment") {
                            return controller.handleDueCollection(item);
                          }

                          // Handle "return" case
                          if (value == "return") {
                            if ((item.discount ?? 0) == 0) {
                              await Get.toNamed('/add-purchase-return',
                                  arguments: {
                                    'returnData': item,
                                  })?.then((value) => controller.update());
                              return;
                            } else {
                              return showScaffoldToast(
                                context: context,
                                message:
                                    LangKeys.discountedPurchaseCannotReturn.tr,
                              );
                            }
                          }

                          // Handle "edit" case
                          if (value == "edit") {
                            if (!_hasReturn) {
                              await Get.toNamed(
                                '/add-purchase',
                                arguments: {
                                  "isEditMode": true,
                                  "editPurchaseValue": item,
                                },
                              )?.then((value) => controller.update());
                              return;
                            } else {
                              return showScaffoldToast(
                                context: context,
                                message:
                                    LangKeys.cannotEditReturnedPurchased.tr,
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
