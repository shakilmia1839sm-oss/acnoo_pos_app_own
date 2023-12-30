import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/data/business/due_list/due_list_model.dart';
import 'package:electronics_pos/app/modules/home/modules/home_screen/widgets/overview_container.dart';
import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/due_list_controller.dart';

class DueListView extends StatelessWidget {
  const DueListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DueListController>(
      init: DueListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Due List'),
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
                          controller.selectedFilterFrequency.value,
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
                items: controller.filterFrequency
                    .map(
                      (e) => DropdownMenuItem(
                        child: Text(e),
                        value: e,
                      ),
                    )
                    .toList(),
                onChanged: (value) =>
                    controller.selectedFilterFrequency.value = value!,
              ),
            )
          ],
        ),

        //Action Button
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async => await Get.toNamed('/due-collection')?.then(
            (value) {
              controller.handleGroupingParties();
              controller.handleCalculate(controller.tabIndex);
              controller.update();
            },
          ),
          label: Text('+ Payment'),
        ),

        body: AcnooScaffoldContainer(
          topBarBgColor: AcnooAppColors.kbg,
          topBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //TabBar
              TabBar(
                controller: controller.tabController,
                labelColor: AcnooAppColors.kPrimary,
                unselectedLabelColor: AcnooAppColors.k03,
                isScrollable: true,
                tabs: controller.partyRoles
                    .map(
                      (e) => Tab(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(e),
                        ),
                      ),
                    )
                    .toList(),
              ),

              //Overview Container
              Container(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                height: 60.h,
                decoration: BoxDecoration(
                  color: AcnooAppColors.kbg,
                  border: Border(
                    bottom: BorderSide(
                      color: AcnooAppColors.kLine,
                    ),
                  ),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: VerticalDivider(
                        thickness: 2.5,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Due',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          AcnooUtils.numberFormatter(
                            inputNumber: controller.totalDueAmount,
                          ),
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            color: AcnooAppColors.k05,
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              //Search Field
              Container(
                padding: REdgeInsets.fromLTRB(20, 16, 20, 8),
                color: AcnooAppColors.kWhite,
                child: TextFormField(
                  controller: controller.searchController,
                  decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                    prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                    hintText: 'Search here...',
                  ),
                  onChanged: (value) => controller.update(),
                ),
              ),
            ],
          ),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : TabBarView(
                  controller: controller.tabController,
                  children:
                      List.generate(controller.partyRoles.length, (index) {
                    final currentList =
                        controller.groupedDueList[controller.partyRoles[index]];

                    return currentList == null || currentList.isEmpty
                        ? AcnooEmptyScreen(yourMsg: 'No Due Found')
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: currentList.length,
                            itemBuilder: (context, index) {
                              final transactionInfo = currentList[index];

                              controller.foundDue(
                                currentList[index]
                                    .party
                                    ?.name
                                    ?.toLowerCase()
                                    .trim()
                                    .contains(
                                      controller.searchController.text
                                          .toLowerCase()
                                          .trim(),
                                    ),
                              );

                              return Visibility(
                                visible: controller.foundDue.value,
                                child: TransactionInfoWidget(
                                    customerName: transactionInfo.party?.name,
                                    transactionID:
                                        transactionInfo.invoice ?? '',
                                    totalAmount:
                                        transactionInfo.grandTotal ?? 0,
                                    paidAmount: transactionInfo.paidAmount ?? 0,
                                    dueAmount:
                                        transactionInfo.payableDueAmount ?? 0,
                                    dateTime: transactionInfo.saleDate,
                                    status: "Due",
                                    customOptions: ["Collect", "History"],
                                    customAction: (value) async {
                                      switch (value) {
                                        case "Collect":
                                          {
                                            await Get.toNamed('/due-collection',
                                                arguments: {
                                                  'singleCollect': true,
                                                  'dueData': transactionInfo,
                                                })?.then(
                                              (value) {
                                                controller
                                                    .handleGroupingParties();
                                                controller.handleCalculate(
                                                    controller.tabIndex);
                                                controller.update();
                                              },
                                            );
                                          }
                                          break;

                                        case "History":
                                          {
                                            showDialog(
                                              context: context,
                                              builder: (popupContext) =>
                                                  _PaymentHistoryDialog(
                                                dueData: transactionInfo,
                                              ),
                                            );
                                          }
                                          break;
                                        default:
                                      }
                                    }),
                              );
                            },
                          );
                  }),
                ),
        ),
      ),
    );
  }
}

class _PaymentHistoryDialog extends StatelessWidget {
  const _PaymentHistoryDialog({super.key, required this.dueData});

  final DueData dueData;

  @override
  Widget build(BuildContext popupContext) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Dialog Header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AcnooAppColors.kLine,
                  width: 1.5,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Payment History',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                InkResponse(
                  onTap: () => Navigator.pop(popupContext),
                  child: Icon(Icons.close),
                ),
              ],
            ),
          ),

          // Dialog Body
          Flexible(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Overview
                  Row(
                    children: [
                      Expanded(
                        child: OverviewContainer(
                          amount: dueData.paidAmount ?? 0,
                          title: 'Received During Sale',
                          bgColor: Color(0xffFFD9D9),
                        ),
                      ),
                      Gap(14),
                      Expanded(
                        child: OverviewContainer(
                          amount: dueData.payableDueAmount ?? 0,
                          title: 'Due Amount',
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),

                  // History
                  Flexible(
                    child: Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AcnooAppColors.kLine,
                          width: 1.5,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: SingleChildScrollView(
                        child: DataTable(
                          headingRowHeight: 34,
                          columnSpacing: 15,
                          border: TableBorder.all(color: AcnooAppColors.kLine),
                          headingRowColor: MaterialStateProperty.all(
                            Color(0xffF2F6F8),
                          ),
                          columns: [
                            DataColumn(label: Text('Date')),
                            DataColumn(label: Text('Invoice No.')),
                            DataColumn(label: Text('Amount')),
                          ],
                          rows: List.generate(
                            dueData.dueCollects?.length ?? 0,
                            (index) {
                              final _history = dueData.dueCollects![index];
                              return DataRow(
                                cells: [
                                  DataCell(
                                    Text(
                                      _history.collectDate != null
                                          ? DateFormat('dd MMM yyyy').format(
                                              _history.collectDate!,
                                            )
                                          : '',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        color: AcnooAppColors.kPrimary,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                    onTap: () => Get.toNamed(
                                      '/invoice-print-setting',
                                      arguments: {
                                        'invoiceData': _history,
                                      },
                                    ),
                                  ),
                                  DataCell(
                                    Text(_history.invoice ?? ''),
                                  ),
                                  DataCell(
                                    Text(
                                      '\$${(_history.amount ?? 0).toStringAsFixed(2)}',
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Dialog Action
          InkWell(
            onTap: () => Navigator.pop(popupContext),
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AcnooAppColors.kPrimary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                'Got It!',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  color: AcnooAppColors.kWhite,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const Gap(8),
        ],
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.title, required this.value});
  final String title;
  final num value;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;
        return AspectRatio(
          aspectRatio: _size.width / 56,
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xffFFD9D9),
              borderRadius: BorderRadius.circular(6),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    "5000",
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
                Gap(4),
                Flexible(
                  child: Text(
                    "Received During Sale",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
