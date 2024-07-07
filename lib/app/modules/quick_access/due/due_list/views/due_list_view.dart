import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../../model/due_model.dart' as dm;
import '../controllers/due_list_controller.dart';

class DueListView extends StatelessWidget {
  const DueListView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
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
          label: ObxValue(
            (selected) => Text(
              '+ ${(selected.value == '1') ? 'Payment' : 'Collect'}',
            ),
            controller.selectedFilter,
          ),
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
                      bgColor: const Color(0xffD7FFEE),
                    ),
                  ),
                  const RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.purchaseDue,
                      title: 'Supplier Due',
                      bgColor: const Color(0xffFFD9D9),
                    ),
                  ),
                ],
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
                  builder: (context) => AcnooFilterBottomSheet<String?>(
                    filters: [
                      AcnooCustomFilters(
                        title: 'Party Type',
                        keyName: 'party_type',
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
                      'party_type': controller.selectedFilter.value,
                    },
                    onChanged: (value) async {
                      controller.selectedFilter.value = value?['party_type'];
                      await controller.getDueList();
                    },
                  ),
                ),
                onChanged: (value) async => await controller.getDueList(),
              ),
            ],
          ).paddingOnly(
            top: _screenYPadding.h,
            left: _screenXPadding.w,
            right: _screenXPadding.w,
          ),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.dueList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: 'No Data Found')
                  : ListView.builder(
                      itemCount: controller.dueList.length,
                      padding: REdgeInsets.only(
                        bottom: controller.dueList.isEmpty ? 0 : 80,
                      ),
                      itemBuilder: (context, index) {
                        final _data = controller.dueList[index];

                        return TransactionOverviewCard(
                          customerName: _data.party?.name ?? 'N/A',
                          invoiceNumber: _data.invoiceNumber
                                  ?.split(controller.invoiceResolver)
                                  .join('') ??
                              'N/A',
                          invoiceDate: _data.invoiceDate!,
                          currentStatus: switch (_data.dueType) {
                            dm.DueType.SALES => "Sale Due",
                            dm.DueType.PURCHASE => "Purchase Due",
                            dm.DueType.INSTALLMENT => "Installment",
                            dm.DueType.OPENING_DUE => "Party Due",
                          },
                          status: {
                            "Sale Due": AcnooAppColors.k09,
                            "Purchase Due": AcnooAppColors.k06,
                          },
                          calcValues: {
                            "Total": _data.invoiceGrandTotal ?? 0,
                            "Paid": (_data.invoiceGrandTotal ?? 0) -
                                (_data.currentDueAmount ?? 0),
                            "Due": _data.currentDueAmount ?? 0,
                          },
                          calcValuesStyle: {
                            "Due": Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AcnooAppColors.k05,
                                  fontWeight: FontWeight.w500,
                                ),
                          },
                          customActionWidget: [
                            DefaultTransactionAction<String>(
                              dotActions: ["Collect", "History"]
                                  .map(
                                    (action) => PopupMenuItem<String>(
                                      child: Text(action),
                                      value: action.trim().toLowerCase(),
                                    ),
                                  )
                                  .toList(),
                              onSelected: (value) async => switch (value) {
                                "collect" => await Get.toNamed(
                                      '/due-collection',
                                      arguments: {
                                        'singleCollect': true,
                                        'dueData': _data,
                                      })?.then((_) => controller.update()),
                                "history" => showDialog(
                                    context: context,
                                    builder: (popupContext) =>
                                        _PaymentHistoryDialog(
                                      totalDue: _data.currentDueAmount ?? 0,
                                      totalPaid: _data.invoicePaidAmount ?? 0,
                                      dueData: _data.history,
                                      onDateTap: (index) {
                                        final _invData = controller.getInvData(
                                          index,
                                          _data,
                                        );
                                        Navigator.pop(popupContext);
                                        Get.toNamed(
                                          '/invoice-print-setting',
                                          arguments: {
                                            'invoiceData': [_invData],
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                _ => null,
                              },
                              onPrint: () async {
                                final _path =
                                    await controller.getPdfDueCollectionReport(
                                  dueData: _data,
                                );

                                if (_path == null) {
                                  return showScaffoldToast(
                                    context: context,
                                    message:
                                        'Unable to generate invoice! please try again.',
                                  );
                                }
                                await Get.toNamed(
                                  '/invoice-print-setting',
                                  arguments: {'pdfPath': _path},
                                )?.then((_) => controller.update());
                              },
                              onShare: () async {
                                final _path =
                                    await controller.getPdfDueCollectionReport(
                                  dueData: _data,
                                );

                                if (_path == null) {
                                  return showScaffoldToast(
                                    context: context,
                                    message:
                                        'Unable to generate invoice! please try again.',
                                  );
                                }
                                await Share.shareXFiles(
                                  [XFile(_path)],
                                  text: 'Due Invoice',
                                );
                              },
                            ),
                          ],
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
                          title: 'Received',
                          // title: 'Received During Sale',
                          bgColor: Color(0xffFFD9D9),
                        ),
                      ),
                      const RSizedBox(width: 14),
                      Expanded(
                        child: OverviewContainer(
                          amount: totalDue,
                          title: 'Due Amount',
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                    ],
                  ),
                  const RSizedBox(height: 16),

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
                    Expanded(
                      child: Container(
                        width: double.maxFinite,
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
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              headingRowHeight: 34,
                              columnSpacing: 28,
                              border: TableBorder.all(
                                color: AcnooAppColors.kLine,
                              ),
                              headingRowColor: MaterialStateProperty.all(
                                const Color(0xffF2F6F8),
                              ),
                              columns: [
                                DataColumn(label: Text('Date')),
                                DataColumn(label: Text('Invoice No.')),
                                DataColumn(
                                  label: Text('Amount'),
                                  numeric: true,
                                ),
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
                                              ? DateFormat('dd/MM/yyyy').format(
                                                  _history!.collectDate!,
                                                )
                                              : '',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            color: AcnooAppColors.kPrimary,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                        onTap: () => onDateTap?.call(index),
                                      ),
                                      DataCell(
                                        Center(
                                          child: Text(
                                            _history?.prefix?.isNotEmpty ==
                                                        true &&
                                                    _history?.invoice
                                                            ?.isNotEmpty ==
                                                        true
                                                ? '${_history?.prefix}${_history?.invoice}'
                                                : 'N/A',
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          '${AcnooUtils.businessCurrency}${(_history?.amount ?? 0).addCommaSeparator}',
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
          const RSizedBox(height: 16),
        ],
      ),
    );
  }
}
