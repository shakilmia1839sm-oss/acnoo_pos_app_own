import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:loadmore/loadmore.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/loadmore_delegate.dart';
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
            leading: SizedBox(),
            leadingWidth: 24.w,
            title: Text('Sales List'),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(vertical: 16, horizontal: 20),
                child: DropdownButton2(
                  underline: SizedBox(),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                    color: AcnooAppColors.k02,
                  ),
                  customButton: Container(
                    padding: REdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kLine,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Obx(
                          () => Text(
                            controller.selectedFilterFrequency.value ?? 'None',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 12.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kWhite,
                            ),
                          ),
                        ),
                        RSizedBox(width: 6),
                        Icon(
                          UniconsLine.angle_down,
                          size: 16.sp,
                          color: AcnooAppColors.kWhite,
                        ),
                      ],
                    ),
                  ),
                  dropdownStyleData: DropdownStyleData(width: 110.w),
                  items: controller.filters
                      .map((filter) => DropdownMenuItem(
                            child: Text(filter),
                            value: filter,
                          ))
                      .toList(),
                  onChanged: (value) async {
                    if (value != null) {
                      switch (value) {
                        case 'Daily':
                          {
                            DateTime _fromDate = DateTime.now();
                            DateTime _toDate = DateTime.now();
                            controller.fromDate =
                                DateFormat("dd/MM/yyyy").format(_fromDate);
                            controller.toDate =
                                DateFormat("dd/MM/yyyy").format(_toDate);

                            controller.isLoading(true);
                            // await controller
                            //     .handleFilter(
                            //         fromDate: DateFormat("dd/MM/yyyy")
                            //             .format(_fromDate),
                            //         toDate: DateFormat("dd/MM/yyyy")
                            //             .format(_toDate))

                            await controller
                                .loadMoreSale(loadNew: true)
                                .then((value) => controller.isLoading(false));

                            controller.update();
                            break;
                          }

                        case "Weekly":
                          {
                            DateTime _fromDate =
                                DateTime.now().subtract(Duration(days: 7));
                            DateTime _toDate = DateTime.now();

                            controller.fromDate =
                                DateFormat("dd/MM/yyyy").format(_fromDate);

                            controller.toDate =
                                DateFormat("dd/MM/yyyy").format(_toDate);

                            controller.isLoading(true);
                            // await controller
                            //     .handleFilter(
                            //         fromDate: DateFormat("dd/MM/yyyy")
                            //             .format(_fromDate),
                            //         toDate: DateFormat("dd/MM/yyyy")
                            //             .format(_toDate))

                            await controller
                                .loadMoreSale(loadNew: true)
                                .then((value) => controller.isLoading(false));

                            controller.update();
                            break;
                          }

                        case "Monthly":
                          {
                            DateTime _fromDate =
                                DateTime.now().subtract(Duration(days: 30));
                            DateTime _toDate = DateTime.now();
                            controller.fromDate =
                                DateFormat("dd/MM/yyyy").format(_fromDate);

                            controller.toDate =
                                DateFormat("dd/MM/yyyy").format(_toDate);

                            controller.isLoading(true);
                            // await controller
                            //     .handleFilter(
                            //         fromDate: DateFormat("dd/MM/yyyy")
                            //             .format(_fromDate),
                            //         toDate: DateFormat("dd/MM/yyyy")
                            //             .format(_toDate))

                            await controller
                                .loadMoreSale(loadNew: true)
                                .then((value) => controller.isLoading(false));

                            controller.update();
                            break;
                          }

                        case "Yearly":
                          {
                            DateTime _fromDate =
                                DateTime.now().subtract(Duration(days: 365));
                            DateTime _toDate = DateTime.now();

                            controller.fromDate =
                                DateFormat("dd/MM/yyyy").format(_fromDate);

                            controller.toDate =
                                DateFormat("dd/MM/yyyy").format(_toDate);

                            controller.isLoading(true);
                            // await controller
                            //     .handleFilter(
                            //         fromDate: DateFormat("dd/MM/yyyy")
                            //             .format(_fromDate),
                            //         toDate: DateFormat("dd/MM/yyyy")
                            //             .format(_toDate))
                            await controller
                                .loadMoreSale(loadNew: true)
                                .then((value) => controller.isLoading(false));

                            controller.update();
                            break;
                          }

                        case "Custom":
                          showDateRangePicker(
                            context: context,
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now(),
                            cancelText: "Cancel",
                            confirmText: "Select",
                            builder: (context, child) => Theme(
                              data: ThemeData.light(),
                              child: child!,
                            ),
                          ).then((value) async {
                            if (value != null) {
                              DateTime? _fromDate = value.start;
                              DateTime? _toDate = value.end;

                              controller.fromDate =
                                  DateFormat("dd/MM/yyyy").format(_fromDate);

                              controller.toDate =
                                  DateFormat("dd/MM/yyyy").format(_toDate);
                              controller.isLoading(true);
                              // await controller
                              //     .handleFilter(
                              //         fromDate: DateFormat("dd/MM/yyyy")
                              //             .format(_fromDate),
                              //         toDate: DateFormat("dd/MM/yyyy")
                              //             .format(_toDate))

                              await controller
                                  .loadMoreSale(loadNew: true)
                                  .then((value) => controller.isLoading(false));

                              controller.update();
                            }
                          });
                          break;
                      }
                    }

                    controller.selectedFilterFrequency(value);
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
                  //Tabs
                  TabBar(
                    controller: controller.tabController,
                    labelColor: AcnooAppColors.kPrimary,
                    unselectedLabelColor: AcnooAppColors.k03,
                    isScrollable: true,
                    tabs: List.generate(
                      controller.tabTitle.length,
                      (index) => Tab(
                        child: Text(
                          controller.tabTitle[index],
                        ),
                      ),
                    ),
                  ),

                  //Search Field
                  Padding(
                    padding: REdgeInsets.fromLTRB(20, 16, 20, 12),
                    child: TextFormField(
                      controller: controller.searchController,
                      decoration:
                          AcnooInputDecoration.kSearchTextField.copyWith(
                        prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                        hintText: 'Search here...',
                      ),
                      onChanged: (value) {
                        controller.handleFilter(searchString: value).then(
                              (value) => controller.update(),
                            );
                      },
                    ),
                  ),
                ],
              ),
              child: Obx(
                () => controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : TabBarView(
                        controller: controller.tabController,
                        children: List.generate(
                          controller.tabTitle.length,
                          (tabIndex) {
                            final salesList = controller.salesList;

                            return salesList.isEmpty
                                ? AcnooEmptyScreen(
                                    yourMsg: 'No Sales Data Found')
                                : Container(
                                    child: LoadMore(
                                      isFinish: salesList.length >
                                          (controller.salesRepo.salesList?.data
                                                  ?.sale?.total ??
                                              0),
                                      onLoadMore: () =>
                                          controller.loadMoreSale(),
                                      delegate: CustomLoadMoreDelegate(),
                                      child: ListView.builder(
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          final salesData = salesList[index];
                                          return Visibility(
                                            visible: controller
                                                        .tabTitle[tabIndex] ==
                                                    "All Sales"
                                                ? true
                                                : controller.tabTitle[tabIndex]
                                                    .contains(
                                                    salesData.paidStatus ??
                                                        'Paid',
                                                  ),
                                            child: TransactionInfoWidget(
                                              customerName:
                                                  salesData.party?.name,
                                              totalAmount: ((salesData
                                                              .grandTotal ??
                                                          0) +
                                                      (salesData
                                                              .interestAmount ??
                                                          0))
                                                  .toInt(),
                                              paidAmount:
                                                  salesData.paidAmount?.round(),
                                              dueAmount:
                                                  salesData.dueAmount?.round(),
                                              transactionID: salesData.invoice,
                                              dateTime: DateTime.tryParse(
                                                  salesData.saleDate ?? ''),
                                              status:
                                                  (salesData.dueAmount ?? 0) <=
                                                          0
                                                      ? "Paid"
                                                      : "Due",
                                              onPrintTap: () => Get.toNamed(
                                                  'invoice-print-setting',
                                                  arguments: {
                                                    'invoiceData': salesData
                                                  }),
                                              onReceived: () => print(
                                                  "Paid Amount: ${salesData.paidAmount}"),
                                              onReturn: () async =>
                                                  await Get.toNamed('/return',
                                                      arguments: {
                                                    'returnData': salesData,
                                                  })?.then(
                                                (value) => controller.update(),
                                              ),
                                              onEdit: () async =>
                                                  await Get.toNamed(
                                                '/add-sales',
                                                arguments: {
                                                  "isEditMode": true,
                                                  "editSalesValue": salesData,
                                                },
                                              )?.then(
                                                (value) {
                                                  controller
                                                      .handleTabController();
                                                  controller.update();
                                                },
                                              ),
                                              onDelete: () => Get.dialog(
                                                ShowRemoveAlert(
                                                  msg:
                                                      'Are you sure you want to delete this product?',
                                                  onCancel: () => Get.close(1),
                                                  onYes: () async {
                                                    await controller
                                                        .deleteSales(salesData
                                                            .id!
                                                            .toInt())
                                                        .then(
                                                          (value) =>
                                                              Get.close(1),
                                                        );
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                        itemCount: controller.salesList.length,
                                      ),
                                    ),
                                  );
                          },
                        ),
                      ),
              )),
        ),
      ),
    );
  }
}
