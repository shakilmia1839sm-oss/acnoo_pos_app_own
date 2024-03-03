import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/loss_profit_controller.dart';
import '../../../../../data/business/sales/sale_loss_profit_model.dart' as slp;

class LossProfitView extends StatelessWidget {
  const LossProfitView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<LossProfitController>(
      init: LossProfitController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Loss/Profit Details')),
        //Action Button
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async =>
              await Get.toNamed('/add-sales', arguments: {"isEditMode": false})
                  ?.then((value) => controller.update()),
          label: Text('+ New Sales'),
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
                      amount: controller.totalProfit.value,
                      title: 'Total Profit',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.totalLoss.value.abs(),
                      title: 'Total Loss',
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                ],
              ).marginOnly(left: 20, right: 20, top: 14),

              //Search Field
              Padding(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 12),
                child: AcnooSearchInputField(
                  showFilterSuffix: false,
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
              padding: EdgeInsets.only(bottom: 80),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<slp.LossProfit>(
                itemBuilder: (context, item, index) => LossProfitInfoWidget(
                  customerName: item.party?.name,
                  totalAmount: item.grandTotal,
                  profitAmount: item.saleDetailsSumProfit,
                  lossAmount: item.saleDetailsSumLoss,
                  transactionID: item.invoice,
                  dateTime: item.saleDate,
                  onTap: () => Get.toNamed(
                    '/loss-profit-info',
                    arguments: {'data': item},
                  ),
                  status: (item.payableDueAmount ?? 0) <= 0 ? "Paid" : "Due",
                  showOptions: false,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LossProfitInfoWidget extends StatelessWidget {
  const LossProfitInfoWidget({
    super.key,
    this.onTap,
    required this.status,
    this.customerName,
    this.transactionID,
    this.salesType = 'Paid Sales',
    this.totalAmount,
    this.profitAmount,
    this.lossAmount,
    this.returnAmount,
    this.totalInstallment,
    this.paidInstallment,
    this.dateTime,
    this.showOptions = true,
    this.onReceived,
    this.onReturn,
    this.onEdit,
    this.onDelete,
    this.customOptions,
    this.customAction,
    this.onPrintTap,
    this.onShareTap,
  });
  final Function()? onTap;
  final String status;
  final String? customerName;
  final String? transactionID;
  final String salesType;
  final num? totalAmount;
  final num? profitAmount;
  final num? lossAmount;
  final num? returnAmount;
  final num? totalInstallment;
  final num? paidInstallment;
  final DateTime? dateTime;
  final bool showOptions;
  final List<String>? customOptions;
  final void Function(String value)? customAction;

  final void Function()? onReceived;
  final void Function()? onReturn;
  final void Function()? onEdit;
  final void Function()? onDelete;

  final void Function()? onPrintTap;
  final void Function()? onShareTap;

  @override
  Widget build(BuildContext context) {
    List<String> popupButtonActions = [
      "Received",
      "Return",
      "Edit",
      // "Delete",
    ];

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AcnooAppColors.kLine),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //Customer Info
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Customer Name
                customerName == null
                    ? SizedBox.shrink()
                    : Text(
                        customerName ?? '',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                const SizedBox(height: 4),

                //Payment Status
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: switch (status) {
                      'Paid' => AcnooAppColors.k09.withOpacity(0.1),
                      'Unpaid' ||
                      'Due' ||
                      'Payment' =>
                        AcnooAppColors.k06.withOpacity(0.1),
                      'Return' => AcnooAppColors.k07.withOpacity(0.1),
                      _ => AcnooAppColors.k09.withOpacity(0.1)
                    },
                  ),
                  child: Text(
                    status,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 10,
                      letterSpacing: 0.2,
                      color: switch (status) {
                        'Paid' => AcnooAppColors.k09,
                        'Unpaid' || 'Due' || 'Payment' => AcnooAppColors.k06,
                        'Return' => AcnooAppColors.k07,
                        _ => AcnooAppColors.k09
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                //Total Amount
                Text(
                  'Sale  : \$' +
                      (salesType.contains('Loan')
                          ? '${totalAmount?.toStringAsFixed(2)}, $totalInstallment Installment'
                          : '${totalAmount?.toStringAsFixed(2)}'),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                const SizedBox(height: 2),

                //Paid Amount
                Text(
                  'Profit : \$' +
                      (salesType.contains('Loan')
                          ? '${profitAmount?.toStringAsFixed(2)}, $paidInstallment Installment'
                          : '${profitAmount?.toStringAsFixed(2)}'),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                const SizedBox(height: 2),

                //Due / Return Amount
                Text(
                  status == 'Return'
                      ? 'Return: \$${returnAmount?.toStringAsFixed(2) ?? ''}'
                      : 'Loss: \$${lossAmount?.toStringAsFixed(2) ?? ''}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: status == "Return"
                        ? AcnooAppColors.k06
                        : AcnooAppColors.k05,
                  ),
                )
              ],
            ),

            //Transaction Info
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //Transaction ID
                Text(
                  "#${transactionID ?? ''}",
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),

                //Transaction Date & Time
                Text(
                  salesType.contains('Loan')
                      ? 'Loan Date\n${DateFormat('dd MMM yyyy').format(dateTime!)}'
                      : dateTime != null
                          ? '${DateFormat('dd MMM yyy').format(dateTime!)}\n${DateFormat('hh:mm a').format(dateTime!)}'
                          : '',
                  textAlign: TextAlign.end,
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                SizedBox(height: customerName == null ? 8 : 22),

                //Action Buttons
                Row(
                  children: [
                    InkWell(
                      onTap: onPrintTap,
                      child: Icon(
                        Icons.print,
                        size: 24,
                        color: AcnooAppColors.k03,
                      ),
                    ),
                    const SizedBox(width: 20),
                    InkWell(
                      onTap: onShareTap,
                      child: Icon(
                        MdiIcons.share,
                        size: 24,
                        color: AcnooAppColors.k03,
                      ),
                    ),
                    if (!showOptions)
                      SizedBox.shrink()
                    else
                      Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: PopupMenuButton<String>(
                          child: Icon(MdiIcons.dotsVertical,
                              color: AcnooAppColors.k03, size: 24),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4)),
                          onSelected: customAction ??
                              (String action) {
                                switch (action) {
                                  case 'Received':
                                    onReceived?.call();
                                    break;
                                  case 'Return':
                                    onReturn?.call();
                                    break;
                                  case 'Edit':
                                    onEdit?.call();
                                    break;
                                  case 'Delete':
                                    onDelete?.call();
                                    break;
                                }
                              },
                          itemBuilder: (BuildContext context) {
                            return (customOptions ?? popupButtonActions)
                                .map(
                                  (String choice) => PopupMenuItem<String>(
                                    value: choice,
                                    child: Text(choice),
                                  ),
                                )
                                .toList();
                          },
                        ),
                      ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
