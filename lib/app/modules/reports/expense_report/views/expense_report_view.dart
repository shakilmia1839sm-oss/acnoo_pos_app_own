import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../data/business/income_expense/expense_list_model.dart'
    as expense;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../controllers/expense_report_controller.dart';

class ExpenseReportView extends StatelessWidget {
  const ExpenseReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExpenseReportController>(
      init: ExpenseReportController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Expense Report'),
              actions: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.fWidth(_size),
                    vertical: 16.fHeight(_size),
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: controller.getExpenseReportExcel,
                        child: Container(
                          height: 30.fHeight(_size),
                          width: 30.fHeight(_size),
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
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
                      SizedBox(width: 16.fWidth(_size)),
                      InkWell(
                        onTap: controller.getExpenseListReport,
                        child: Container(
                          height: 30.fHeight(_size),
                          width: 30.fHeight(_size),
                          padding: const EdgeInsets.all(5),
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
                      SizedBox(width: 16.fWidth(_size)),
                      InkWell(
                        child: Container(
                          height: 30.fHeight(_size),
                          width: 30.fHeight(_size),
                          padding: const EdgeInsets.all(5),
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
                  AcnooTopbarFilter(
                    onSelectDate: (fromDate, toDate) {
                      controller.fromDate = fromDate;
                      controller.toDate = toDate;
                      controller.pagingController.refresh();
                    },
                  ),
                  ObxValue(
                    (totalExpense) => __OverviewContainer2(
                      title: 'Total Expense',
                      value:
                          "${AcnooUtils.businessCurrency}${totalExpense.value.addCommaSeparator}",
                    ),
                    controller.totalExpense,
                  ),
                  AcnooSearchInputField(
                    controller: controller.expenseSearchController,
                    showFilterSuffix: false,
                    onChanged: (_) => controller.pagingController.refresh(),
                  ).marginOnly(
                    top: 16.fHeight(_size),
                    left: 20.fWidth(_size),
                    right: 20.fWidth(_size),
                  ),
                ],
              ),
              child: RefreshIndicator.adaptive(
                onRefresh: () =>
                    Future.sync(() => controller.pagingController.refresh()),
                child: PagedListView(
                  pagingController: controller.pagingController,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  builderDelegate: PagedChildBuilderDelegate<expense.Datum>(
                    itemBuilder: (context, item, index) => Padding(
                      padding: EdgeInsets.fromLTRB(
                        20,
                        index == 0 ? 12 : 0,
                        20,
                        16,
                      ),
                      child: __buildExpenseTile(context, item: item),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget __buildExpenseTile(
    BuildContext context, {
    required expense.Datum item,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return DecoratedBox(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AcnooAppColors.kLine)),
            // borderRadius: BorderRadius.circular(8),
          ),
          child: ListTile(
            visualDensity: VisualDensity(horizontal: -2, vertical: -2),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.sector ?? '',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 16,
                      ),
                ),
                Text(
                  "${AcnooUtils.businessCurrency}${item.amount?.addCommaSeparator ?? 'N/A'}",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 16,
                      ),
                ),
              ],
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.incomeExpenseCategory?.name ?? 'N/A',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  DateFormat("dd MMM yyyy").format(item.expenseDate!),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class __OverviewContainer2 extends StatelessWidget {
  const __OverviewContainer2({
    super.key,
    required this.title,
    required this.value,
    this.valueColor,
  });

  final String title;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Container(
          height: 56.fWidth(_size),
          padding: EdgeInsets.symmetric(
            horizontal: 20.fWidth(_size),
            vertical: 10.fWidth(_size),
          ),
          decoration: BoxDecoration(
            color: Color(0xffCFD0D8).withOpacity(0.10),
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine),
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: 2.fWidth(_size),
                  color: AcnooAppColors.kLine,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      value,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: valueColor ?? AcnooAppColors.k06,
                          ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
