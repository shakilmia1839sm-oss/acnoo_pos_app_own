import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../data/business/income_expense/expense_list_model.dart'
    as expense;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/empty_view.dart';
import '../../../../widgets/helper_widgets/acnoo_date_filter_dropdown.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../controllers/expense_list_controller.dart';

class ExpenseListView extends StatelessWidget {
  const ExpenseListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExpenseListController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;
          bool _showBtn = MediaQuery.viewInsetsOf(context).bottom <= 0;

          return Scaffold(
            appBar: AppBar(
              title:  Text(LangKeys.expense.tr),
              actions: [
                Visibility(
                  visible: (controller.tabController.animation?.value ?? 0) < 1,
                  maintainState: true,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 16.fHeight(_size),
                      horizontal: 20.fWidth(_size),
                    ),
                    child: AcnooDateFilterDropdown(
                      onChanged: ({fromDate, toDate}) {
                        controller.fromDate = fromDate;
                        controller.toDate = toDate;
                        controller.pagingController.refresh();
                      },
                    ),
                  ),
                )
              ],
            ),
            body: AcnooScaffoldContainer(
              topBar: Visibility(
                visible: !controller.isLoading,
                maintainState: true,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AcnooAppColors.kbg2,
                    border: Border(
                      bottom: BorderSide(
                        color: AcnooAppColors.kLine,
                      ),
                    ),
                  ),
                  child: TabBar(
                    controller: controller.tabController,
                    tabs: [
                      LangKeys.allExpense.tr,
                      LangKeys.expenseCategory.tr,
                    ].map((_tab) => Tab(child: Text(_tab))).toList(),
                    labelColor: AcnooAppColors.kPrimary,
                    indicator: BoxDecoration(
                      color: AcnooAppColors.kPrimary.withOpacity(0.05),
                      border: Border(
                        bottom: BorderSide(
                          color: AcnooAppColors.kPrimary,
                          width: 1.2,
                        ),
                      ),
                    ),
                    unselectedLabelColor: AcnooAppColors.kParagraphColor,
                  ),
                ),
              ),
              child: controller.isLoading
                  ? Center(child: CircularProgressIndicator())
                  : TabBarView(
                      controller: controller.tabController,
                      children: [
                        __AllExpenseTab(
                          controller: controller,
                          showActionButton: _showBtn,
                        ),
                        __ExpenseCategoryTab(
                          controller: controller,
                          showActionButton: _showBtn,
                        )
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

class __AllExpenseTab extends StatelessWidget {
  const __AllExpenseTab({
    super.key,
    required this.controller,
    this.showActionButton = true,
  });
  final ExpenseListController controller;
  final bool showActionButton;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Column(
          children: [
            // Overview Container
            Obx(
              () => __OverviewContainer2(
                title: LangKeys.totalExpense.tr,
                value:
                    "${AcnooUtils.businessCurrency}${controller.totalExpense.value.addCommaSeparator}",
              ),
            ),

            // Search Field
            AcnooSearchInputField(
              controller: controller.expenseSearchController,
              showFilterSuffix: false,
              onChanged: (value) => controller.pagingController.refresh(),
            ).marginSymmetric(
              horizontal: 20.fWidth(_size),
              vertical: 16.fWidth(_size),
            ),

            // Expense List
            Expanded(
              child: RefreshIndicator.adaptive(
                onRefresh: () => Future.sync(
                  () => controller.pagingController.refresh(),
                ),
                child: PagedListView(
                  pagingController: controller.pagingController,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  builderDelegate: PagedChildBuilderDelegate<expense.Datum>(
                    itemBuilder: (context, item, index) => Padding(
                      padding: REdgeInsets.fromLTRB(20, 0, 20, 12),
                      child: InkWell(
                        onTap: () => showDialog(
                          context: context,
                          builder: (context) => __ExpenseDetailsDialog(
                            expenseData: item,
                          ),
                        ),
                        child: __buildExpenseTile(context, item: item),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Create Expense Button
            Visibility(
              visible: showActionButton,
              child: TextButton(
                onPressed: () async => Get.toNamed('/create-expense')?.then(
                  (value) {
                    if (value != null) {
                      controller.pagingController.refresh();
                    }
                  },
                ),
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('+ ${LangKeys.createExpense.tr}'),
              ).marginAll(16.fWidth(_size)),
            )
          ],
        );
      },
    );
  }

  Widget __buildExpenseTile(
    BuildContext context, {
    required expense.Datum item,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return DecoratedBox(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AcnooAppColors.kLine)),
            // borderRadius: BorderRadius.circular(8),
          ),
          child: ListTile(
            visualDensity: VisualDensity(horizontal: -4, vertical: -3),
            contentPadding: EdgeInsets.zero,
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
            trailing: PopupMenuButton(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(MdiIcons.dotsVertical),
              itemBuilder: (context) => {
                "View": UniconsLine.eye,
                "Edit": UniconsLine.edit,
                "Delete": UniconsLine.trash_alt,
              }
                  .entries
                  .map(
                    (menuItem) => PopupMenuItem(
                      child: Row(
                        children: [
                          Icon(menuItem.value),
                          SizedBox(width: 6.fWidth(_size)),
                          Text(
                            menuItem.key,
                            style: Theme.of(context).textTheme.bodyMedium,
                          )
                        ],
                      ),
                      value: menuItem.key,
                    ),
                  )
                  .toList(),
              onSelected: (value) async => switch (value) {
                "View" => showDialog(
                    context: context,
                    builder: (context) => __ExpenseDetailsDialog(
                      expenseData: item,
                    ),
                  ),
                "Delete" => showDialog(
                    context: context,
                    builder: (popupContext) => ShowRemoveAlert(
                      msg: LangKeys.areYouSureYouWantToDeleteThisIncome.tr,
                      onYes: () async =>
                          await controller.deleteExpense(item.id).then(
                                (_) => Navigator.pop(popupContext),
                              ),
                      onCancel: () => Navigator.pop(popupContext),
                    ),
                  ),
                "Edit" => await Get.toNamed(
                    '/create-expense',
                    arguments: {
                      'isEditMode': true,
                      "editValue": item,
                    },
                  )?.then((value) {
                    if (value != null) {
                      controller.pagingController.refresh();
                    }
                  }),
                _ => null,
              },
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
                            color: valueColor ?? AcnooAppColors.k09,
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

class __ExpenseDetailsDialog extends StatelessWidget {
  const __ExpenseDetailsDialog({
    super.key,
    required this.expenseData,
  });

  final expense.Datum expenseData;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Dialog(
          insetPadding: REdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusDirectional.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AcnooAppColors.kLine),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      expenseData.sector ?? '',
                      style: Theme.of(context).appBarTheme.titleTextStyle,
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: CircleAvatar(
                        backgroundColor: AcnooAppColors.kbg3,
                        foregroundColor: AcnooAppColors.k02,
                        radius: 16.r,
                        child: Icon(Icons.close),
                      ),
                      visualDensity: VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                    )
                  ],
                ),
              ),

              // Info
              Column(
                children: {
                  "Category": expenseData.incomeExpenseCategory?.name ?? 'N/A',
                  "Amount": (expenseData.amount ?? 0).addCommaSeparator,
                  "Date": expenseData.expenseDate == null
                      ? 'N/A'
                      : DateFormat("dd MMM yyyy")
                          .format(expenseData.expenseDate!),
                  "Note": expenseData.note ?? 'N/A',
                }.entries.map((info) {
                  final _textStyle =
                      Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 16.fWidth(_size),
                            color: AcnooAppColors.k03,
                          );
                  return AcnooInfoRow(
                    title: info.key,
                    value: info.value,
                    width: (160 / 1.5).fWidth(_size),
                    titleTextStyle: _textStyle,
                    valueTextStyle: _textStyle?.copyWith(
                      color: AcnooAppColors.k02,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }).toList(),
              ).marginSymmetric(
                horizontal: 16.w,
                vertical: 12..h,
              ),
            ],
          ),
        );
      },
    );
  }
}

class __ExpenseCategoryTab extends StatelessWidget {
  const __ExpenseCategoryTab({
    super.key,
    required this.controller,
    this.showActionButton = true,
  });
  final ExpenseListController controller;
  final bool showActionButton;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return Column(
          children: [
            // Overview Container
            __OverviewContainer2(
              title: LangKeys.totalCategory.tr,
              value: controller.expenseRepo.incomeExpenseCategory
                  .where((element) => element.value == "Expense")
                  .length
                  .addCommaSeparator,
              valueColor: AcnooAppColors.k02,
            ),

            // Search Field
            AcnooSearchInputField(
              controller: controller.categorySearchController,
              showFilterSuffix: false,
              onChanged: (value) {
                controller.handleCategorySearch(query: value);
              },
            ).marginSymmetric(
              horizontal: 20.fWidth(_size),
              vertical: 16.fWidth(_size),
            ),

            // Expense Category List
            Expanded(
              child: controller.expenseCategoryList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: LangKeys.noCategoryFound.tr)
                  : ListView.builder(
                      shrinkWrap: true,
                      addAutomaticKeepAlives: false,
                      itemCount: controller.expenseCategoryList.length,
                      itemBuilder: (context, index) {
                        final _category = controller.expenseCategoryList[index];

                        return Padding(
                          padding: REdgeInsets.fromLTRB(20, 0, 20, 12),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              border: Border(
                                  bottom:
                                      BorderSide(color: AcnooAppColors.kLine)),
                              // borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListTile(
                              visualDensity: VisualDensity(
                                horizontal: -4,
                                vertical: -4,
                              ),
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                _category.name ?? 'N/A',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      fontSize: 16.fWidth(_size),
                                    ),
                              ),
                              trailing: Wrap(
                                children: [
                                  IconButton(
                                    onPressed: () async => await Get.toNamed(
                                      '/create-expense-category',
                                      arguments: {
                                        'isEditMode': true,
                                        'editValue': _category,
                                      },
                                    )?.then(
                                      (value) {
                                        if (value != null) {
                                          controller.handleCategorySearch(
                                            query: controller
                                                .categorySearchController.text,
                                          );
                                        }
                                      },
                                    ),
                                    icon: Icon(IconlyLight.edit),
                                    color: AcnooAppColors.k09,
                                    visualDensity: VisualDensity(
                                      horizontal: -4,
                                      vertical: -4,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () async => showDialog(
                                      context: context,
                                      builder: (popupContext) =>
                                          ShowRemoveAlert(
                                        msg:
                                            LangKeys.areYouSureYouWantToDeleteThisCategory.tr,
                                        onCancel: () =>
                                            Navigator.pop(popupContext),
                                        onYes: () async => await controller
                                            .deleteIncomeExpenseCategory(
                                                _category.id)
                                            .then((value) =>
                                                Navigator.pop(popupContext))
                                            .then(
                                              (value) => controller
                                                  .handleCategorySearch(
                                                query: controller
                                                    .categorySearchController
                                                    .text,
                                              ),
                                            ),
                                      ),
                                    ),
                                    icon: Icon(IconlyLight.delete),
                                    color: AcnooAppColors.k06,
                                    visualDensity: VisualDensity(
                                      horizontal: -4,
                                      vertical: -4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Create Expense Button
            Visibility(
              visible: showActionButton,
              child: TextButton(
                onPressed: () async =>
                    await Get.toNamed('/create-expense-category')?.then(
                  (value) {
                    if (value != null) {
                      controller.handleCategorySearch(
                        query: controller.categorySearchController.text,
                      );
                    }
                  },
                ),
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('+ ${LangKeys.addCategory.tr}'),
              ).marginAll(16.fWidth(_size)),
            )
          ],
        );
      },
    );
  }
}
