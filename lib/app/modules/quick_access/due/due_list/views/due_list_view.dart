import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/due_list_controller.dart';

class DueListView extends StatelessWidget {
  const DueListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<DueListController>(
      init: DueListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: const Text('Due List')),

        //Action Button
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async => await Get.toNamed('/due-collection')?.then(
            (value) {
              controller.update();
            },
          ),
          label: Text('+ Payment'),
        ),

        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              //Overview Containers
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.salesDue,
                      title: 'Customer Due',
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.purchaseDue,
                      title: 'Supplier Due',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                ],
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
                        title: 'Party Type',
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
                    selectedValues: {'Party Type': controller.selectedFilter},
                    onChanged: (value) async {
                      controller.selectedFilter = value?['Party Type'];
                      await controller.getDueList();
                    },
                  ),
                ),
                onChanged: (value) async {
                  controller.searchController.text = value;
                  await controller.getDueList();
                },
              ),
            ],
          ).paddingOnly(top: 20, left: 20, right: 20),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.dueList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: 'No Data Found')
                  : ListView.builder(
                      itemCount: controller.dueList.length,
                      itemBuilder: (context, index) {
                        final transactionInfo = controller.dueList[index];

                        return TransactionInfoWidget(
                          customerName: transactionInfo.party?.name,
                          transactionID: transactionInfo.invoiceNumber ?? '',
                          totalAmount: transactionInfo.invoiceTotalDue ?? 0,
                          paidAmount: transactionInfo.totalDuePaidAmount,
                          dueAmount: transactionInfo.currentDueAmount,
                          dateTime: transactionInfo.invoiceDate,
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
                                      })?.then((value) => controller.update());
                                }
                                break;

                              case "History":
                                {
                                  showDialog(
                                    context: context,
                                    builder: (popupContext) =>
                                        _PaymentHistoryDialog(
                                      totalDue:
                                          transactionInfo.currentDueAmount ?? 0,
                                      totalPaid:
                                          transactionInfo.invoicePaidAmount ??
                                              0,
                                      dueData: transactionInfo.history,
                                      onDateTap: (index) {
                                        Navigator.pop(popupContext);
                                        Get.toNamed(
                                          '/invoice-print-setting',
                                          arguments: {
                                            'invoiceData':
                                                controller.getInvData(
                                              index,
                                              transactionInfo,
                                            ),
                                          },
                                        );
                                      },
                                    ),
                                  );
                                }
                                break;
                              default:
                            }
                          },
                          onShareTap: () async {
                            final String? _path =
                                await controller.getPdfDueCollectionReport(
                              dueData: transactionInfo,
                            );

                            if (_path != null) {
                              final result = await Share.shareXFiles(
                                  [XFile(_path)],
                                  text: 'Invoice');

                              if (result.status == ShareResultStatus.success) {
                                print('Thank you for sharing the invoice!');
                              }
                            } else {
                              return showScaffoldToast(
                                context: context,
                                message:
                                    'Something went wrong, please try again',
                              );
                            }
                          },
                          onPrintTap: () async {
                            final String? _path =
                                await controller.getPdfDueCollectionReport(
                              dueData: transactionInfo,
                            );

                            if (_path != null) {
                              Get.toNamed(
                                '/invoice-print-setting',
                                arguments: {"pdfPath": _path},
                              );
                            } else {
                              return showScaffoldToast(
                                context: context,
                                message:
                                    'Something went wrong, please try again',
                              );
                            }
                          },
                        ).marginOnly(
                          bottom: index + 1 == controller.dueList.length
                              ? MediaQuery.of(context).size.height * 0.095
                              : 0,
                        );
                      },
                    ),
        ),
      ),
    );
  }
}

class _PaymentHistoryDialog extends StatelessWidget {
  const _PaymentHistoryDialog({
    super.key,
    required this.totalDue,
    required this.totalPaid,
    this.dueData,
    this.onDateTap,
  });

  final num totalDue;
  final num totalPaid;
  final List<DueCollect>? dueData;
  final void Function(int index)? onDateTap;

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
                          amount: totalPaid,
                          title: 'Received During Sale',
                          bgColor: Color(0xffFFD9D9),
                        ),
                      ),
                      Gap(14),
                      Expanded(
                        child: OverviewContainer(
                          amount: totalDue,
                          title: 'Due Amount',
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                    ],
                  ),
                  const Gap(16),

                  // History
                  if (dueData?.isEmpty ?? false)
                    ConstrainedBox(
                      constraints:
                          BoxConstraints.tight(Size(double.maxFinite, 120)),
                      child: Center(
                        child: Text(
                          'No collection history found!',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                  else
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
                            border:
                                TableBorder.all(color: AcnooAppColors.kLine),
                            headingRowColor: MaterialStateProperty.all(
                              Color(0xffF2F6F8),
                            ),
                            columns: [
                              DataColumn(label: Text('Date')),
                              DataColumn(label: Text('Invoice No.')),
                              DataColumn(label: Text('Amount')),
                            ],
                            rows: List.generate(
                              dueData?.length ?? 0,
                              (index) {
                                final _history = dueData?[index];
                                return DataRow(
                                  cells: [
                                    DataCell(
                                      Text(
                                        _history?.collectDate != null
                                            ? DateFormat('dd MMM yyyy').format(
                                                _history!.collectDate!,
                                              )
                                            : '',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          color: AcnooAppColors.kPrimary,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                      onTap: () => onDateTap?.call(index),
                                    ),
                                    DataCell(
                                      Text(_history?.invoice ?? ''),
                                    ),
                                    DataCell(
                                      Text(
                                        '${AcnooUtils.businessCurrency}${(_history?.amount ?? 0).toStringAsFixed(2)}',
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
          const Gap(16),
        ],
      ),
    );
  }
}
