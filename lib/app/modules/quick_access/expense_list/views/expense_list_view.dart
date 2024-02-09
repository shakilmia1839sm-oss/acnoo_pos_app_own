import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/empty_view.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../../income_list/views/income_list_view.dart';
import '../controllers/expense_list_controller.dart';

class ExpenseListView extends GetView<ExpenseListController> {
  const ExpenseListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExpenseListController>(
      init: ExpenseListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Expense'),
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
                onChanged: (value) {
                  controller.selectedFilterFrequency.value = value!;
                  controller.initOverviewData(value,"");
                  controller.update();
                },
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(color: AcnooAppColors.kbg),
                child: TabBar(
                  controller: controller.tabController,
                  labelColor: AcnooAppColors.kPrimary,
                  unselectedLabelColor: AcnooAppColors.k03,
                  tabs: controller.tabTitle
                      .map((e) => Tab(
                            text: e,
                          ))
                      .toList(),
                ),
              ),
              Container(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AcnooAppColors.kLine),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Expense',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      height: 36.h,
                      width: 2.5,
                      color: AcnooAppColors.kLine,
                    ),
                    Text(
                      '\$${controller.expenseListModel?.data?.totalexpense ?? 0}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k09,
                      ),
                    ),
                  ],
                ),
              ),
              RSizedBox.vertical(16),

              //SeachField
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 20),
                child: TextFormField(
                  onChanged: (val){
                    controller.initOverviewData(controller.selectedFilterFrequency.value, val);
                  },
                  decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                    prefixIcon: Icon(UniconsLine.search),
                    hintText: 'Search here...',
                  ),
                ),
              ),
            ],
          ),
          child: TabBarView(
            controller: controller.tabController,
            children: [
              Column(
                children: [
                  (controller.expenseListModel?.data?.expense?.data?.length ?? 0) == 0 ? Center(
                    child: Text('No data found'),
                  ): Expanded(
                    child: ListView.builder(
                      itemCount: controller.expenseListModel?.data?.expense?.data?.length ?? 0,
                      itemBuilder: (context, index) => Padding(
                        padding: REdgeInsets.only(
                            top: index == 0 ? 16 : 0, bottom: 16),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: AcnooAppColors.kLine),
                            ),
                            // borderRadius: BorderRadius.circular(8),
                          ),
                          child: ListTile(
                            contentPadding:
                            REdgeInsets.symmetric(horizontal: 20),
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  controller.expenseListModel?.data?.expense?.data?[index].sector ?? '',
                                  style: AcnooTextStyle.kSubtitleText
                                      .copyWith(fontSize: 16.spMax),
                                ),
                                Text(
                                  '\$${controller.expenseListModel?.data?.expense?.data?[index].amount?.toStringAsFixed(2) ?? 0.00}',
                                  style: AcnooTextStyle.kSubtitleText
                                      .copyWith(fontSize: 16.spMax),
                                ),
                              ],
                            ),
                            subtitle: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  controller.expenseListModel?.data?.expense?.data?[index].incomeExpenseCategory?.name ?? '',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 12.spMax,
                                    color: AcnooAppColors.kParagraphColor,
                                  ),
                                ),
                                Text(
                                  DateFormat('dd MMM yyyy').format(DateTime.parse(controller.expenseListModel?.data?.expense?.data?[index].createdAt ?? '')),
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 12.spMax,
                                    color: AcnooAppColors.kParagraphColor,
                                  ),
                                ),
                              ],
                            ),
                            trailing: PopupMenuButton(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              child: Icon(MdiIcons.dotsVertical),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  child: Row(
                                    children: [
                                      Icon(
                                        UniconsLine.eye,
                                        size: 16.spMax,
                                      ),
                                      RSizedBox.horizontal(4),
                                      Text(
                                        'View',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(fontSize: 14.spMax),
                                      ),
                                    ],
                                  ),
                                  onTap: () => Future.delayed(
                                    Duration.zero,
                                        () => Get.dialog(
                                          IncomeInfoDialog(
                                            title: controller.expenseListModel?.data?.expense?.data?[index].sector ?? 'N/A',
                                            amount: (controller.expenseListModel?.data?.expense?.data?[index].amount?.toStringAsFixed(2) ?? 0.00).toString(),
                                            category: controller.expenseListModel?.data?.expense?.data?[index].incomeExpenseCategory?.name ?? 'N/A',
                                            createdAt:  DateFormat('dd MMM yyyy').format(DateTime.parse(controller.expenseListModel?.data?.expense?.data?[index].createdAt ?? '')),
                                            note: controller.expenseListModel?.data?.expense?.data?[index].note ?? 'N/A',
                                          ),
                                    ),
                                  ),
                                ),
                                PopupMenuItem(
                                  onTap: () {
                                    if(controller.categoryList.value.isNotEmpty){
                                      Get.toNamed(
                                        '/create-expense',
                                        arguments: {
                                          'isEditMode': true,
                                          'editValue':
                                          controller.expenseListModel?.data?.expense?.data?[index],
                                        },
                                      );
                                    }else{
                                      Get.snackbar("Category Required", "Please add a category first",backgroundColor: Colors.redAccent,colorText: Colors.white);
                                    }
                                  },
                                  child: Row(
                                    children: [
                                      Icon(
                                        UniconsLine.edit,
                                        size: 16.spMax,
                                      ),
                                      RSizedBox.horizontal(4),
                                      Text(
                                        'Edit',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(fontSize: 14.spMax),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  child: Row(
                                    children: [
                                      Icon(
                                        UniconsLine.trash_alt,
                                        size: 16.spMax,
                                      ),
                                      RSizedBox.horizontal(4),
                                      Text(
                                        'Delete',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(fontSize: 14.spMax),
                                      ),
                                    ],
                                  ),
                                  onTap: () => Future.delayed(
                                    Duration.zero,
                                        () => Get.dialog(
                                      ShowRemoveAlert(
                                        msg:
                                        'Are you sure you want to delete this income?',
                                        onCancel: () => Get.close(1),

                                        //TODO: Fix yes based on api action
                                        onYes: () async {

                                          Get.showOverlay(
                                            asyncFunction: () async {
                                              try{
                                                Get.close(1);
                                                await controller.incomeRepo.deleteExpense(controller.expenseListModel?.data?.expense?.data?[index].id?.toString() ?? "0");
                                                await controller.initOverviewData(controller.selectedFilterFrequency.value, "");
                                              } catch(e){
                                                controller.update();
                                              }
                                            },
                                            loadingWidget: AcnooLoadingWidget(),
                                          );

                                        },
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                    REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: TextButton(
                      onPressed: () {
                        if(controller.categoryList.value.isNotEmpty){
                          Get.toNamed('/create-expense');
                        }else{
                          Get.snackbar("Category Required", "Please add a category first",backgroundColor: Colors.redAccent,colorText: Colors.white);
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('+ Create Expense'),
                    ),
                  ),
                ],
              ),
              ExpenseCategoryTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class AllExpenseTab extends StatelessWidget {
  const AllExpenseTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            // padding: REdgeInsets.symmetric(horizontal: 24),
            itemCount: 15,
            itemBuilder: (context, index) => Padding(
              padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  // border: Border.all(color: AcnooAppColors.kLine),
                  border: Border(
                    bottom: BorderSide(
                      color: AcnooAppColors.kLine,
                    ),
                  ),
                  // borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  contentPadding: REdgeInsets.symmetric(horizontal: 20),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Employee Salary',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 16.spMax),
                      ),
                      Text(
                        '\$20,000',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 16.spMax),
                      ),
                    ],
                  ),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Salary',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 12.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                      Text(
                        '25 Jun 2023',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 12.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  ),
                  trailing: PopupMenuButton(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    child: Icon(MdiIcons.dotsVertical),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(
                              UniconsLine.eye,
                              size: 16.spMax,
                            ),
                            RSizedBox.horizontal(4),
                            Text(
                              'View',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 14.spMax),
                            ),
                          ],
                        ),
                        onTap: () => Future.delayed(
                          Duration.zero,
                          () => Get.dialog(
                            ExpenseInfoDialog(),
                          ),
                        ),
                      ),
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(
                              UniconsLine.edit,
                              size: 16.spMax,
                            ),
                            RSizedBox.horizontal(4),
                            Text(
                              'Edit',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 14.spMax),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        child: Row(
                          children: [
                            Icon(
                              UniconsLine.trash_alt,
                              size: 16.spMax,
                            ),
                            RSizedBox.horizontal(4),
                            Text(
                              'Delete',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 14.spMax),
                            ),
                          ],
                        ),
                        onTap: () => Future.delayed(
                          Duration.zero,
                          () => Get.dialog(
                            ShowRemoveAlert(
                              msg:
                                  'Are you sure you want to delete this Expense?',
                              onCancel: () => Get.close(1),

                              //TODO: Fix yes based on api action
                              onYes: () => Get.close(1),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: TextButton(
            onPressed: () => Get.toNamed('/create-expense'),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('+ Create Expense'),
          ),
        ),
      ],
    );
  }
}

class ExpenseInfoDialog extends StatelessWidget {
  const ExpenseInfoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: REdgeInsets.all(20),
      child: Padding(
        padding: REdgeInsets.fromLTRB(16, 12, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: REdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AcnooAppColors.kLine),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Shoe Sales',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  InkWell(
                    onTap: () => Get.close(1),
                    child: Container(
                      height: 32.h,
                      width: 32.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AcnooAppColors.kbg,
                      ),
                      child: Icon(Icons.close),
                    ),
                  )
                ],
              ),
            ),
            RSizedBox.vertical(10),
            AcnooInfoRow(
              title: 'Category',
              value: 'Man Shoes',
              titleTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k03,
              ),
              valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k02,
              ),
            ),
            AcnooInfoRow(
              title: 'Amount',
              value: '\$20,000',
              titleTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k03,
              ),
              valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k02,
              ),
            ),
            AcnooInfoRow(
              title: 'Date',
              value: '25 July 2023',
              titleTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k03,
              ),
              valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k02,
              ),
            ),
            AcnooInfoRow(
              title: 'Note',
              value: 'N/A',
              titleTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k03,
              ),
              valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k02,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExpenseCategoryTab extends StatelessWidget {
  const ExpenseCategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExpenseListController>(
      init: ExpenseListController(),
      builder: (controller) {
        return controller.categoryList.value.isEmpty
            ? Stack(
          alignment: Alignment.bottomCenter,
              children: [
                AcnooEmptyScreen(yourMsg: "No category Found",),
                Padding(
                  padding:
                  REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: TextButton(
                    onPressed: () => Get.toNamed(
                      '/create-expense-category',
                      arguments: {
                        'isEditMode': false,
                      },
                    ),
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('+ Create Category'),
                  ),
                ),
              ],
            )
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: REdgeInsets.symmetric(horizontal: 20),
                      itemCount: controller.categoryList.value.length,
                      itemBuilder: (context, index) => Padding(
                        padding: REdgeInsets.only(
                            top: index == 0 ? 16 : 0, bottom: 16),
                        child: Container(
                          padding: REdgeInsets.fromLTRB(20, 16, 20, 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AcnooAppColors.kLine),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.categoryList.value[index].name ?? "N/A",
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.k02,
                                ),
                              ),
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () => Get.toNamed(
                                      '/create-expense-category',
                                      arguments: {
                                        'isEditMode': true,
                                        'editValue':
                                            controller.categoryList.value[index],
                                      },
                                    ),
                                    child: Icon(
                                      IconlyLight.edit,
                                      size: 20.spMax,
                                      color: AcnooAppColors.k09,
                                    ),
                                  ),
                                  RSizedBox.horizontal(16),
                                  InkWell(
                                    onTap: () => Get.dialog(
                                      ShowRemoveAlert(
                                        msg:
                                            'Are you sure you want to remove this brand?',
                                        onCancel: () => Get.close(1),
                                        onYes: () async {
                                          Get.showOverlay(
                                            asyncFunction: () async {
                                              try{
                                                Get.close(1);
                                                await controller.incomeRepo.deleteCategory(controller.categoryList.value?[index].id?.toString() ?? "0");
                                                await controller.getIncomeExpenseCategory();
                                              } catch(e){
                                                controller.update();
                                              }
                                            },
                                            loadingWidget: AcnooLoadingWidget(),
                                          );

                                        },
                                      ),
                                    ),
                                    child: Icon(
                                      IconlyLight.delete,
                                      size: 20.spMax,
                                      color: AcnooAppColors.k06,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: TextButton(
                      onPressed: () => Get.toNamed(
                        '/create-expense-category',
                        arguments: {
                          'isEditMode': false,
                        },
                      ),
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('+ Create Expense'),
                    ),
                  ),
                ],
              );
      },
    );
  }
}
