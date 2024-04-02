import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/constants.dart';

class TransactionInfoWidget extends StatelessWidget {
  const TransactionInfoWidget({
    super.key,
    this.onTap,
    required this.status,
    this.customerName,
    this.transactionID,
    this.salesType = 'Paid Sales',
    this.totalAmount,
    this.paidAmount,
    this.dueAmount,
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
  final num? paidAmount;
  final num? dueAmount;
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
        padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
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
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                RSizedBox.vertical(4),

                //Payment Status
                Container(
                  padding: REdgeInsets.symmetric(horizontal: 8, vertical: 2),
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
                      fontSize: 10.spMax,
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
                RSizedBox.vertical(8),

                //Total Amount
                Text(
                  'Total  : ${AcnooUtils.businessCurrency}' +
                      (salesType.contains('Loan')
                          ? '${totalAmount?.toStringAsFixed(2)}, $totalInstallment Installment'
                          : '${totalAmount?.toStringAsFixed(2)}'),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13.spMax,
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                RSizedBox.vertical(2),

                //Paid Amount
                Text(
                  'Paid : ${AcnooUtils.businessCurrency}' +
                      (salesType.contains('Loan')
                          ? '${paidAmount?.toStringAsFixed(2)}, $paidInstallment Installment'
                          : '${paidAmount?.toStringAsFixed(2)}'),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13.spMax,
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                RSizedBox.vertical(2),

                //Due / Return Amount
                Text(
                  status == 'Return'
                      ? 'Return: ${AcnooUtils.businessCurrency}${returnAmount?.toStringAsFixed(2) ?? ''}'
                      : 'Due: ${AcnooUtils.businessCurrency}${dueAmount?.toStringAsFixed(2) ?? ''}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13.spMax,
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
                    fontSize: 13.spMax,
                  ),
                ),
                RSizedBox.vertical(5),

                //Transaction Date & Time
                Text(
                  salesType.contains('Loan')
                      ? 'Loan Date\n${DateFormat('dd MMM yyyy').format(dateTime!)}'
                      : dateTime != null
                          ? '${DateFormat('dd MMM yyy').format(dateTime!)}\n${DateFormat('hh:mm a').format(dateTime!)}'
                          : '',
                  textAlign: TextAlign.end,
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                RSizedBox.vertical(customerName == null ? 8 : 22),

                //Action Buttons
                Row(
                  children: [
                    InkWell(
                      onTap: onPrintTap,
                      child: Icon(
                        Icons.print,
                        size: 24.spMax,
                        color: AcnooAppColors.k03,
                      ),
                    ),
                    RSizedBox(width: 20),
                    InkWell(
                      onTap: onShareTap,
                      child: Icon(
                        MdiIcons.share,
                        size: 24.spMax,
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
                              color: AcnooAppColors.k03, size: 24.spMax),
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
                  'Sale  : ${AcnooUtils.businessCurrency}' +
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
                  'Profit : ${AcnooUtils.businessCurrency}' +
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
                      ? 'Return: ${AcnooUtils.businessCurrency}${returnAmount?.toStringAsFixed(2) ?? ''}'
                      : 'Loss: ${AcnooUtils.businessCurrency}${lossAmount?.toStringAsFixed(2) ?? ''}',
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

                /*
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
                */
              ],
            )
          ],
        ),
      ),
    );
  }
}
