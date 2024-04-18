import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/generate_excel_report.dart';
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
    return GetBuilder<PurchaseReportController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Purchase Report'),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () async {
                        print(controller.purchaseRepo.purchaseLists.length);
                        var data =
                            await GenerateExcelReport().generatePurchaseReport(
                          controller.pagingController.itemList ?? [],
                        );
                        await Share.shareXFiles([XFile(data)],
                            text: 'Purchase Report');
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
                      onTap: controller.getPdfPurchaseReport,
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

                Row(
                  children: [
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.totalPurchaseAmount,
                        title: 'Sale Amount',
                        bgColor: Color(0xffD7FFEE),
                      ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.totalPurchaseDue,
                        title: 'Due Amount',
                        bgColor: Color(0xffFFD9D9),
                      ),
                    ),
                  ],
                ).marginOnly(left: 20, right: 20, top: 14),

                //Search Field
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
                      builder: (context) => AcnooFilterBottomSheet(
                        filters: [
                          // Party Type Filter
                          AcnooCustomFilters(
                            title: 'Purchase Type',
                            filterItems: controller.filters.entries
                                .map((e) => DropdownMenuItem(
                                      child: Text(e.key),
                                      value: e.value,
                                    ))
                                .toList(),
                          )
                        ],
                        selectedValues: {
                          "Purchase Type": controller.selectedPurchaseType,
                        },
                        onChanged: (value) {
                          controller.selectedPurchaseType =
                              value?['Purchase Type'];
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
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                builderDelegate: PagedChildBuilderDelegate<PurchaseData>(
                  itemBuilder: (context, purchaseData, index) =>
                      TransactionInfoWidget(
                    customerName: purchaseData.party?.name,
                    totalAmount: ((purchaseData.grandTotal ?? 0)).toInt(),
                    paidAmount: purchaseData.paidAmount?.round(),
                    dueAmount: purchaseData.dueAmount?.round(),
                    transactionID: purchaseData.invoice,
                    dateTime: purchaseData.purchaseDate,
                    status: (purchaseData.dueAmount ?? 0) <= 0 ? "Paid" : "Due",
                    onShareTap: () async {
                      final String? _path = await controller
                          .handleGeneratingInvoice(purchaseData);

                      if (_path != null) {
                        final result = await Share.shareXFiles([XFile(_path)],
                            text: 'Invoice');

                        if (result.status == ShareResultStatus.success) {
                          print('Thank you for sharing the invoice!');
                        }
                      } else {
                        showScaffoldToast(
                          context: context,
                          message: 'Something went wrong, please try again',
                        );
                      }
                    },
                    showOptions: false,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
