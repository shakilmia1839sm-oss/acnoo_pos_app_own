import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../services/language/lang_keys.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/cash_transaction_report_controller.dart';
import '../data/cash_transaction_mock_model.dart';

class CashTransactionReportView extends StatelessWidget {
  const CashTransactionReportView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;

    final _theme = Theme.of(context);
    return GetBuilder<CashTransactionReportController>(
      init: CashTransactionReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.cashTransaction.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(),
                  const RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(),

                  /*
                  RSizedBox.horizontal(16),
                  ReportGenBtn.printerIcon()
                  */
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              // Date Range Filter
              AcnooTopbarFilter(
                onSelectDate: (fromDate, toDate) {
                  // TODO: Add Filter Action while implementing api
                },
              ),

              // Overview
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: OverviewContainer(
                          amount: 999999999,
                          title: 'Closing Cash',
                          bgColor: const Color(0xffB9FEEC),
                        ),
                      ),
                      const RSizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: 1000,
                          title: 'Opening Cash',
                          bgColor: const Color(0xffFFF1D7),
                        ),
                      )
                    ],
                  ),
                  const RSizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OverviewContainer(
                          amount: 999999999,
                          title: 'Deposit',
                          bgColor: const Color(0xffD6F1E0),
                        ),
                      ),
                      const RSizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: 1000,
                          title: 'Withdraw',
                          bgColor: const Color(0xffFFD9D9),
                        ),
                      )
                    ],
                  ),
                  const RSizedBox(height: 16),

                  // Search Field
                  AcnooSearchInputField(
                    onFilterTap: () => showModalBottomSheet(
                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(30),
                        ),
                      ),
                      builder: (context) => AcnooFilterBottomSheet<int?>(
                        filters: [
                          AcnooCustomFilters<int?>(
                            keyName: 'amount_type',
                            title: 'Amount Type',
                            hintText: 'Select One',
                            filterItems: [
                              DropdownMenuItem<int?>(
                                child: Text('Deposit'),
                                value: 1,
                              ),
                              DropdownMenuItem<int?>(
                                child: Text('Withdtaw'),
                                value: 2,
                              ),
                            ],
                          )
                        ],
                        selectedValues: {'amount_type': 1},
                        onChanged: (value) {},
                      ),
                    ),
                  )
                ],
              ).marginSymmetric(
                horizontal: _screenXPadding.w,
                vertical: _screenYPadding.h,
              ),
            ],
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: 8,
                ),
                color: AcnooAppColors.kbg,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Name & Date",
                        textAlign: TextAlign.start,
                        style: _theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Txn Type",
                        textAlign: TextAlign.center,
                        style: _theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Amount",
                        textAlign: TextAlign.end,
                        style: _theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    )
                  ],
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: controller.transactionList.length,
                  itemBuilder: (context, index) {
                    final _transaction = controller.transactionList[index];
                    return __transactionCard(context, _transaction);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget __transactionCard(BuildContext context, CashTransaction transaction) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    final _theme = Theme.of(context);
    final _topTextStyle = _theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w600,
    );

    final _date = transaction.txnDate == null
        ? 'N/A'
        : DateFormat('dd MMM yyyy').format(transaction.txnDate!);
    return Container(
      padding: REdgeInsets.symmetric(
        horizontal: _screenXPadding,
        vertical: _screenYPadding,
      ),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AcnooAppColors.kLine,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  transaction.customerName ?? '',
                  textAlign: TextAlign.start,
                  style: _topTextStyle,
                ),
              ),
              Expanded(
                child: Text(
                  transaction.txnType ?? '',
                  textAlign: TextAlign.center,
                  style: _topTextStyle,
                ),
              ),
              Expanded(
                child: Text(
                  "${AcnooUtils.businessCurrency}${transaction.txnAmount?.addCommaSeparator ?? ''}",
                  textAlign: TextAlign.end,
                  style: _topTextStyle?.copyWith(
                    color: switch (transaction.transactionMode) {
                      'Withdraw' => AcnooAppColors.k06,
                      _ => AcnooAppColors.k09,
                    },
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  _date,
                  textAlign: TextAlign.start,
                  style: _topTextStyle?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AcnooAppColors.kParagraphColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () async => await showDialog(
                    context: context,
                    builder: (context) => __transcationInfoDialog(
                      context,
                      transaction.txnList ?? [],
                      dialogTitle: switch (transaction.txnType) {
                        _ => '${transaction.txnType} Invoice',
                      },
                    ),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    padding: REdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    margin: REdgeInsets.symmetric(horizontal: 8 * 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      color: AcnooAppColors.kbg,
                    ),
                    child: Text(
                      'View All',
                      style: _topTextStyle?.copyWith(
                        fontSize: 12.sp,
                        color: AcnooAppColors.kPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  transaction.transactionMode ?? '',
                  textAlign: TextAlign.end,
                  style: _topTextStyle?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AcnooAppColors.kParagraphColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget __transcationInfoDialog(
    BuildContext context,
    List<TxnList> txnList, {
    String dialogTitle = 'Sale Invoice',
  }) {
    final _theme = Theme.of(context);
    return Dialog(
      insetPadding: REdgeInsets.symmetric(horizontal: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Dialog Header
          Container(
            padding: REdgeInsets.only(left: 20, top: 10, bottom: 10, right: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AcnooAppColors.kLine,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    dialogTitle,
                    style: _theme.appBarTheme.titleTextStyle,
                  ),
                ),
                SizedBox.square(
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close),
                  ),
                ),
              ],
            ),
          ),

          // Dialog Content
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  __buildDialogTableRow(
                    context,
                    title: 'Invoice',
                    value: 'Amount',
                    isHeader: true,
                  ),
                  ...txnList.map(
                    (e) => __buildDialogTableRow(
                      context,
                      title: e.invoiceNumber ?? '',
                      value:
                          '${AcnooUtils.businessCurrency}${(e.amount ?? 0).addCommaSeparator}',
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget __buildDialogTableRow(
    BuildContext context, {
    required String title,
    required String value,
    bool isHeader = false,
  }) {
    final _theme = Theme.of(context);
    final _titleStyle = _theme.textTheme.bodyLarge?.copyWith(
      color: isHeader ? AcnooAppColors.k02 : AcnooAppColors.kPrimary,
    );
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isHeader ? AcnooAppColors.kbg2 : null,
        border: Border.all(
          color: AcnooAppColors.kLine,
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 7,
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.start,
              style: _titleStyle,
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              width: double.maxFinite,
              padding: REdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: AcnooAppColors.kLine,
                  ),
                ),
              ),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: _titleStyle?.copyWith(
                  color: AcnooAppColors.kParagraphColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
