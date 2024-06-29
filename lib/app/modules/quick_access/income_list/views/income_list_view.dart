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
import '../../../../data/business/income_expense/income_list_model.dart' as income;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/empty_view.dart';
import '../../../../widgets/helper_widgets/acnoo_date_filter_dropdown.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../controllers/income_list_controller.dart';

class IncomeListView extends StatelessWidget {
  const IncomeListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IncomeListController>(
      init: IncomeListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;
          bool _showBtn = MediaQuery.viewInsetsOf(context).bottom <= 0;
          return Scaffold(
            appBar: AppBar(
              title: Text(LangKeys.income.tr),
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
                      LangKeys.allIncome.tr,
                      LangKeys.incomeCategory.tr,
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
                        __AllIncomeTab(
                          controller: controller,
                          showActionButton: _showBtn,
                        ),
                        __IncomeCategoryTab(
                          controller: controller,
                          showActionButton: _showBtn,
                        ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

class __AllIncomeTab extends StatelessWidget {
  const __AllIncomeTab({
    super.key,
    required this.controller,
    this.showActionButton = true,
  });
  final IncomeListController controller;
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
                title: LangKeys.totalIncome.tr,
                value:
                    "${AcnooUtils.businessCurrency}${controller.totalIncome.value.addCommaSeparator}",
              ),
            ),

            // Search Field
            AcnooSearchInputField(
              controller: controller.incomeSearchController,
              showFilterSuffix: false,
              onChanged: (value) => controller.pagingController.refresh(),
            ).marginSymmetric(
              horizontal: 20.fWidth(_size),
              vertical: 16.fWidth(_size),
            ),

            // Income List
            Expanded(
              child: RefreshIndicator.adaptive(
                onRefresh: () =>
                    Future.sync(() => controller.pagingController.refresh()),
                child: PagedListView(
                  pagingController: controller.pagingController,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  builderDelegate: PagedChildBuilderDelegate<income.Datum>(
                    itemBuilder: (context, item, index) => Padding(
                      padding: REdgeInsets.fromLTRB(20, 0, 20, 12),
                      child: InkWell(
                        onTap: () async => await showDialog(
                          context: context,
                          builder: (context) => __IncomeDetailsDialog(
                            incomeData: item,
                          ),
                        ),
                        child: __buildIncomeTile(context, item: item),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Create Income Button
            Visibility(
              visible: showActionButton,
              child: TextButton(
                onPressed: () async => Get.toNamed('/create-income')?.then(
                  (value) {
                    if (value != null) {
                      controller.pagingController.refresh();
                    }
                  },
                ),
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('+ ${LangKeys.createIncome.tr}'),
              ).marginAll(16.fWidth(_size)),
            )
          ],
        );
      },
    );
  }

  Widget __buildIncomeTile(BuildContext context, {required income.Datum item}) {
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
                  DateFormat("dd MMM yyyy").format(item.incomeDate!),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            trailing: PopupMenuButton(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(MdiIcons.dotsVertical),
              itemBuilder: (context) => {
                LangKeys.view.tr: UniconsLine.eye,
                LangKeys.edit.tr: UniconsLine.edit,
                LangKeys.delete.tr: UniconsLine.trash_alt,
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
                LangKeys.view => showDialog(
                    context: context,
                    builder: (context) => __IncomeDetailsDialog(
                      incomeData: item,
                    ),
                  ),
                LangKeys.delete => showDialog(
                    context: context,
                    builder: (popupContext) => ShowRemoveAlert(
                      msg: LangKeys.areYouSureYouWantToDeleteThisIncome.tr,
                      onYes: () async =>
                          await controller.deleteIncome(item.id).then(
                                (_) => Navigator.pop(popupContext),
                              ),
                      onCancel: () => Navigator.pop(popupContext),
                    ),
                  ),
                LangKeys.edit => await Get.toNamed(
                    '/create-income',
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

class __IncomeDetailsDialog extends StatelessWidget {
  const __IncomeDetailsDialog({
    super.key,
    required this.incomeData,
  });

  final income.Datum incomeData;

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
                      incomeData.sector ?? '',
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
                  LangKeys.category.tr: incomeData.incomeExpenseCategory?.name ?? 'N/A',
                  LangKeys.amount.tr: (incomeData.amount ?? 0).addCommaSeparator,
                  LangKeys.date.tr: incomeData.incomeDate == null
                      ? 'N/A'
                      : DateFormat("dd MMM yyyy")
                          .format(incomeData.incomeDate!),
                  LangKeys.note.tr: incomeData.note ?? 'N/A',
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
                vertical: 12.h,
              ),
            ],
          ),
        );
      },
    );
  }
}

class __IncomeCategoryTab extends StatelessWidget {
  const __IncomeCategoryTab({
    super.key,
    required this.controller,
    this.showActionButton = true,
  });
  final IncomeListController controller;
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
              value: controller.incomeRepo.incomeExpenseCategory
                  .where((element) => element.value == "Income")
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

            // Income Category List
            Expanded(
              child: controller.incomeCategoryList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: LangKeys.noCategoryFound.tr)
                  : ListView.builder(
                      shrinkWrap: true,
                      addAutomaticKeepAlives: false,
                      itemCount: controller.incomeCategoryList.length,
                      itemBuilder: (context, index) {
                        final _category = controller.incomeCategoryList[index];

                        return Padding(
                          padding: REdgeInsets.fromLTRB(20, 0, 20, 12),
                          // padding: EdgeInsets.zero,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: AcnooAppColors.kLine),
                              ),
                              // borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListTile(
                              visualDensity: VisualDensity(
                                horizontal: -4,
                                vertical: -4,
                              ),
                              contentPadding: EdgeInsets.zero,
                              // const EdgeInsets.fromLTRB(8, 0, 8, 0),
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
                                      '/create-income-category',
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
                                                          .text),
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

            // Create Income Button
            Visibility(
              visible: showActionButton,
              child: TextButton(
                onPressed: () async =>
                    await Get.toNamed('/create-income-category')?.then(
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
