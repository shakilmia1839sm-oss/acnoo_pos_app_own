import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../../core/helpers/extensions.dart';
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

class TransactionOverviewCard extends StatelessWidget {
  TransactionOverviewCard({
    super.key,
    this.onTap,
    this.customerName,
    this.currentStatus,
    this.multiStatus,
    required this.status,
    this.showMultiStatus = false,
    required this.invoiceNumber,
    required this.invoiceDate,
    required this.calcValues,
    this.calcValuesStyle,
    this.customActionWidget,
  })  : assert(
          !showMultiStatus || currentStatus == null,
          'Can\'t use current status while using multi-status',
        ),
        assert(
          !showMultiStatus || multiStatus != null && multiStatus.isNotEmpty,
          'multiStatus cannot be empty when showMultiStatus is true',
        ),
        // assert(
        //   !showMultiStatus || multiStatus!.length == status.length,
        //   'multiStatus and status length must be the same when using multi-status',
        // ),
        assert(
          !showMultiStatus ||
              multiStatus!.every((element) => status.containsKey(element)),
          'multiStatus elements must exactly match status map keys when showMultiStatus is false',
        );

  final void Function()? onTap;
  final String? customerName;
  final String? currentStatus;
  final List<String>? multiStatus;
  final Map<String, Color> status;
  final bool showMultiStatus;
  final String invoiceNumber;
  final DateTime invoiceDate;
  final Map<String, num> calcValues;
  final Map<String, TextStyle?>? calcValuesStyle;
  final List<Widget>? customActionWidget;

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    // final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return Material(
      child: InkWell(
        onTap: onTap,
        child: Container(
          alignment: Alignment.topLeft,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine),
            ),
          ),
          padding: REdgeInsets.fromLTRB(
            _screenXPadding,
            12,
            _screenXPadding,
            12,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 15,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Customer Name
                    if (customerName != null)
                      Text(
                        customerName!,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    const RSizedBox(height: 2),

                    // Status
                    Wrap(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        showMultiStatus ? (multiStatus?.length ?? 0) : 1,
                        (index) => Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: _buildStatus(
                            context,
                            statusColor: showMultiStatus
                                ? status[multiStatus?[index]]
                                : status[currentStatus],
                            status: showMultiStatus
                                ? (multiStatus?[index] ?? '')
                                : (currentStatus ?? ''),
                          ),
                        ),
                      ),
                    ),

                    const RSizedBox(height: 8),

                    // Calculation Values
                    ...calcValues.entries.map(
                      (value) => Text.rich(
                        TextSpan(
                          text: value.key + " : ",
                          children: [
                            TextSpan(
                              text:
                                  "${AcnooUtils.businessCurrency}${value.value.addCommaSeparator}",
                            ),
                          ],
                        ),
                        style: calcValuesStyle?[value.key] ??
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Invoice Number
                    Text(
                      "#" + invoiceNumber,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AcnooAppColors.k02,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                    ),

                    // Invoice Date
                    Text.rich(
                      TextSpan(
                        text: DateFormat('dd MMM yyyy').format(invoiceDate) +
                            "\n",
                        children: [
                          TextSpan(
                            text: DateFormat('hh:mm a').format(invoiceDate),
                          )
                        ],
                      ),
                      textAlign: TextAlign.end,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AcnooAppColors.kParagraphColor,
                            fontSize: 13,
                          ),
                    ),
                    RSizedBox(height: customerName == null ? 8 : 30),

                    // Action Buttons
                    if (customActionWidget != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: customActionWidget!,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatus(
    BuildContext context, {
    required String status,
    Color? statusColor,
  }) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: statusColor?.withOpacity(0.10),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        status,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              letterSpacing: 0.2,
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

class DefaultTransactionAction<T> extends StatelessWidget {
  const DefaultTransactionAction({
    super.key,
    this.onShare,
    this.onPrint,
    this.dotActions,
    this.onSelected,
    this.showDotMenu = true,
    this.showShare = true,
    this.showPrinter = true,
  });
  final void Function()? onShare;
  final void Function()? onPrint;
  final _DotActions<T>? dotActions;
  final void Function(T value)? onSelected;
  final bool showDotMenu;
  final bool showShare;
  final bool showPrinter;

  final _iconColor = AcnooAppColors.k03;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Print Button
        if (showPrinter)
          InkResponse(
            onTap: onPrint,
            child: Icon(Icons.print, color: _iconColor),
          ),
        if (showPrinter) const RSizedBox(width: 10),

        // Share Button
        if (showShare)
          InkResponse(
            onTap: onShare,
            child: Icon(MdiIcons.share, color: _iconColor),
          ),
        if (showShare) const RSizedBox(width: 10),

        // 3 Dot Menus
        if (showDotMenu)
          PopupMenuButton<T>(
            child: Icon(
              MdiIcons.dotsVertical,
              color: _iconColor,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
            itemBuilder: (context) => dotActions ?? _defaultOptions(),
            onSelected: onSelected,
          ),
      ],
    );
  }

  _DotActions<T> _defaultOptions() => [
        /*"Received",*/
        "Return",
        "Edit",
        "Delete",
      ]
          .map<PopupMenuItem<T>>((item) => PopupMenuItem<T>(
                child: Text(item),
                value: item as T,
              ))
          .toList();
}

typedef _DotActions<T> = List<PopupMenuItem<T>>;
