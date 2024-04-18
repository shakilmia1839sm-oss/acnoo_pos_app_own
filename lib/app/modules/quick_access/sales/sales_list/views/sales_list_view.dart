import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/acnoo_date_filter_dropdown.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/sales_list_controller.dart';

class SalesListView extends StatelessWidget {
  const SalesListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalesListController>(
      init: SalesListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            // leading: SizedBox(),
            // leadingWidth: 24.w,
            title: Text('Sales List'),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(vertical: 16, horizontal: 20),
                child: AcnooDateFilterDropdown(
                  onChanged: ({fromDate, toDate}) {
                    controller.fromDate = fromDate;
                    controller.toDate = toDate;
                    controller.pagingController.refresh();
                  },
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
            // onPressed: () async => await controller.loadMoreSale(loadNew: true),
            label: Text('+ Add Sale'),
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
                          title: 'Total Sale',
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                      const Gap(10),
                      Expanded(
                        child: OverviewContainer(
                          amount: controller.totalDue.value,
                          title: 'Total Due',
                          bgColor: Color(0xffFFD9D9),
                        ),
                      ),
                      const Gap(10),
                      Expanded(
                        child: OverviewContainer(
                          amount: controller.totalReturn.value,
                          title: 'Total Return',
                          bgColor: Color(0xffFFECD7),
                        ),
                      ),
                    ],
                  ),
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
                          title: 'Sales Type*',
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
                  onChanged: (value) {
                    controller.searchController.text = value;
                    controller.pagingController.refresh();
                  },
                ),
              ],
            ).paddingOnly(top: 20, left: 20, right: 20),
            child: RefreshIndicator.adaptive(
              onRefresh: () =>
                  Future.sync(() => controller.pagingController.refresh()),
              child: PagedListView(
                pagingController: controller.pagingController,
                padding: EdgeInsets.only(bottom: 80),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                builderDelegate: PagedChildBuilderDelegate<SaleData>(
                  itemBuilder: (context, item, index) => TransactionInfoWidget(
                    customerName: item.party?.name,
                    totalAmount:
                        ((item.grandTotal ?? 0) + (item.interestAmount ?? 0)),
                    paidAmount: item.paidAllAmount,
                    dueAmount: item.payableDueAmount,
                    transactionID: "${item.prefix ?? ''}-${item.invoice ?? ''}",
                    dateTime: item.saleDate,
                    status: (item.dueAmount ?? 0) <= 0 ? "Paid" : "Due",
                    onPrintTap: () async {
                      var _path = await controller.handleGeneratingInvoice(item);
                      Get.toNamed(
                      'invoice-print-setting',
                      arguments: {'invoiceData': item,'pdfPath': _path},
                    );},
                    onShareTap: () async {
                      final String? _path =
                          await controller.handleGeneratingInvoice(item);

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
                    onReceived: () => print("Paid Amount: ${item.paidAmount}"),
                    onReturn: () async {
                      if ((item.discount ?? 0) == 0) {
                        await Get.toNamed('/return', arguments: {
                          'returnData': item,
                        })?.then(
                          (value) => controller.update(),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Discounted sale can't be returned."),
                            backgroundColor: Colors.red,
                            duration: const Duration(seconds: 3),
                            action: SnackBarAction(
                              label: 'Ok',
                              backgroundColor: Colors.white,
                              onPressed: () {
                                ScaffoldMessenger.of(context)
                                    .hideCurrentSnackBar();
                              },
                            )));
                      }
                    },
                    onEdit: () async => await Get.toNamed(
                      '/add-sales',
                      arguments: {
                        "isEditMode": true,
                        "editSalesValue": item,
                      },
                    )?.then((value) => controller.update()),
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
