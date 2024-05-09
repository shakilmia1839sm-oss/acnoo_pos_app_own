import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/return_purchase_report_controller.dart';

import '../../../../data/products/purchase/purchase_return_list_model.dart'
    as prlm;

class ReturnPurchaseReportView extends StatelessWidget {
  const ReturnPurchaseReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReturnPurchaseReportController>(
      init: ReturnPurchaseReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Purchase Return Report'),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  InkWell(
                    onTap: () async {
                      // var data = await GenerateExcelReport().generateSellReport(
                      //     controller.pagingController.itemList ?? []);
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
                      final _path =
                          await controller.getPdfReturnPurchaseReport();
                      if (_path == null) {
                        return showScaffoldToast(
                          context: context,
                          message: 'Unable to generate pdf! please try again.',
                        );
                      }

                      await Share.shareXFiles(
                        [XFile(_path)],
                        text: 'Sale Return Report',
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
                  amount: controller.totalPurchaseReturn.value,
                  title: 'Total Return',
                  bgColor: Color(0xffFFD9D9),
                ).marginOnly(left: 20, right: 20, top: 14),
              ),

              //Search Field
              Padding(
                padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
                child: AcnooSearchInputField(
                  // controller: controller.searchController,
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
                  // onChanged: (_) => controller.pagingController.refresh(),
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
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<prlm.PurchaseReturn>(
                itemBuilder: (context, item, index) {
                  return TransactionOverviewCard(
                    customerName: item.party?.name,
                    currentStatus: "Return",
                    status: <String, Color>{
                      "Paid": AcnooAppColors.k09,
                      "Due": AcnooAppColors.k05,
                      "Return": AcnooAppColors.k07,
                    },
                    invoiceNumber: (item.prefix != null && item.invoice != null)
                        ? "${item.prefix}${item.invoice}"
                        : 'N/A',
                    invoiceDate: item.returnDate!,
                    calcValues: <String, num>{
                      "Total": item.grandTotal ?? 0,
                      "Paid": item.paidAmount ?? 0,
                      "Return": item.paidAmount ?? 0,
                    },
                    calcValuesStyle: <String, TextStyle?>{
                      "Return":
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.red,
                                fontWeight: FontWeight.w500,
                              )
                    },
                    customActionWidget: [
                      DefaultTransactionAction(
                        showDotMenu: false,
                        onPrint: () => Get.toNamed(
                          '/invoice-print-setting',
                          arguments: {'invoiceData': item},
                        ),
                        onShare: () async {
                          final _path =
                              await controller.handleGeneratingInvoice(item);

                          if (_path == null) {
                            return showScaffoldToast(
                              context: context,
                              message:
                                  'Unable to generate pdf! please try again.',
                            );
                          }

                          await Share.shareXFiles(
                            [XFile(_path)],
                            text: 'Purchase Return Report',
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
    );
  }
}
