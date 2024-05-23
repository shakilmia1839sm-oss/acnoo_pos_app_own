import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/sales_report_controller.dart';
import '../../../../../services/document_generator/excel_report_generator.dart';

class SalesReportView extends StatelessWidget {
  const SalesReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalesReportController>(
      init: SalesReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Sale Report'),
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

                      final _path =
                          await AcnooExcelReportGenerator.generateSaleReport(
                        controller.pagingController.itemList ?? [],
                        fromDate: controller.fromDate,
                        toDate: controller.toDate,
                      );
                      if (_path == null) {
                        return showScaffoldToast(
                          context: context,
                          message:
                              'Unable to generate report! please try again',
                        );
                      }
                      await Share.shareXFiles(
                        [XFile(_path)],
                        text: 'Sale Report',
                      );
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
                    onTap: controller.getPdfSalesReport,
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

              /* Padding(
                padding: REdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller.fromDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: 'From Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () async => await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then((selectedDate) {
                          if (selectedDate != null) {
                            controller.fromDate =
                                DateFormat("dd/MM/yyyy").format(selectedDate);
                            controller.fromDateController.text =
                                controller.fromDate ?? '';
                            controller.isLoading(true);
                            controller
                                .loadMoreSale(loadNew: true)
                                .then((value) => controller.isLoading(false));
                          }
                        }),
                      ),
                    ),
                    RSizedBox(width: 12),

                    //To Date Selector
                    Expanded(
                      child: TextFormField(
                        controller: controller.toDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: 'To Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () => showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then(
                          (selectedDate) {
                            if (selectedDate != null) {
                              controller.toDate =
                                  DateFormat("dd/MM/yyyy").format(selectedDate);
                              controller.toDateController.text =
                                  controller.toDate ?? '';
                              controller.isLoading(true);
                              controller
                                  .loadMoreSale(loadNew: true)
                                  .then((value) => controller.isLoading(false));
                            }
                          },
                        ),
                      ),
                    ),

                    /*
                  RSizedBox(width: 12),

                    //Frequency Selector
                  Expanded(
                    child: DropdownButton2(
                      underline: SizedBox(),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k03,
                      ),
                      dropdownStyleData: DropdownStyleData(width: 100),
                      customButton: InputDecorator(
                        decoration: InputDecoration(
                          label: Text(
                            'Daily',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 20.sp,
                              color: AcnooAppColors.k02,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(controller.selectedFilterByFrequency.value),
                            Icon(
                              UniconsLine.angle_down,
                              size: 16.spMax,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      items: controller.filterByFrequency
                          .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedFilterByFrequency.value = value!;
                        controller.update();
                      },
                    ),
                  ), */
                  ],
                ),
              ), */

              //Overview Card
              /*   Container(
                padding: REdgeInsets.symmetric(vertical: 12),
                color: AcnooAppColors.kbg3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          '\$${controller.salesList.fold<num>(0, (previousValue, element) => (previousValue) + (element.grandTotal ?? 0)).toStringAsFixed(2)}',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w600,
                            color: AcnooAppColors.k09,
                          ),
                        ),
                        RSizedBox.vertical(4),
                        Text(
                          'Total Sale',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 54.h,
                      width: 2.5,
                      margin: REdgeInsets.symmetric(horizontal: 20),
                      color: AcnooAppColors.kLine,
                    ),
                    Column(
                      children: [
                        Text(
                          '\$${controller.salesList.fold<num>(0, (previousValue, element) => (previousValue) + (element.dueAmount ?? 0)).toStringAsFixed(2)}',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w600,
                            color: AcnooAppColors.k05,
                          ),
                        ),
                        RSizedBox.vertical(4),
                        Text(
                          'Due Balance',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ), */
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.totalSaleAmount,
                      title: 'Sale Amount',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.totalSaleDue,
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
                        "Sale Type": controller.selectedSaleType,
                      },
                      onChanged: (value) {
                        controller.selectedSaleType = value?['Sale Type'];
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
            onRefresh: () =>
                Future.sync(() => controller.pagingController.refresh()),
            child: PagedListView(
              pagingController: controller.pagingController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<SaleData>(
                  itemBuilder: (context, item, index) {
                final _hasReturn = item.returnStatus != null;

                return TransactionOverviewCard(
                  customerName: item.party?.name,
                  showMultiStatus: true,
                  multiStatus: [
                    // Check if Paid or Due
                    ((item.payableDueAmount ?? 0) <= 0) ? "Paid" : "Due",

                    // Check if has return
                    if (_hasReturn) item.returnStatus!.displayTag!,
                  ],
                  status: <String, Color>{
                    "Paid": AcnooAppColors.k09,
                    "Due": AcnooAppColors.k05,
                    "Return": AcnooAppColors.k07,
                    "Full Return": AcnooAppColors.k07,
                  },
                  invoiceNumber: (item.prefix != null && item.invoice != null)
                      ? "${item.prefix}${item.invoice}"
                      : 'N/A',
                  invoiceDate: item.saleDate!,
                  calcValues: <String, num>{
                    "Total": item.grandTotal ?? 0,
                    "Paid": item.paidAllAmount ?? 0,
                    "Due": item.payableDueAmount ?? 0,
                  },
                  calcValuesStyle: <String, TextStyle?>{
                    "Due": Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                          final result = await Share.shareXFiles([XFile(_path)],
                              text: 'Invoice');

                          if (result.status == ShareResultStatus.success) {
                            print('Thank you for sharing the invoice!');
                          }
                        } else {
                          return showScaffoldToast(
                            context: context,
                            message: 'Something went wrong, please try again',
                          );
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
    );
  }
}
