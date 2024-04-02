import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/empty_view.dart';
import '../controllers/employee_management_controller.dart';

class EmployeeManagementView extends GetView<EmployeeManagementController> {
  const EmployeeManagementView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Employee')),
      body: GetBuilder<EmployeeManagementController>(
        init: EmployeeManagementController(),
        builder: (controller) => AcnooScaffoldContainer(
          topBar: Column(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(color: AcnooAppColors.kbg),
                child: TabBar(
                    controller: controller.tabController,
                    labelColor: AcnooAppColors.kPrimary,
                    unselectedLabelColor: AcnooAppColors.k03,
                    tabs: [
                      Tab(text: 'Employee List'),
                      Tab(text: 'Designation')
                    ]),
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
                      controller.tabController.index == 0
                          ? 'Total Employee'
                          : 'Total Designation',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      height: 36.h,
                      margin: EdgeInsets.symmetric(horizontal: 60),
                      width: 2.5,
                      color: AcnooAppColors.kLine,
                    ),
                    Spacer(),
                    Text(
                      controller.tabController.index == 0
                          ? '8'
                          : "${controller.designationList.length}",
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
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
              EmployeeListTab(),
              DesignationListTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class EmployeeListTab extends StatelessWidget {
  const EmployeeListTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: REdgeInsets.symmetric(horizontal: 20),
            itemCount: 15,
            itemBuilder: (context, index) => Padding(
              padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: AcnooAppColors.kLine),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  onTap: () => Get.toNamed('/view-employee-details'),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //Name
                      Text(
                        'John Doe',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 16.spMax),
                      ),
                      //Salary
                      Text(
                        '${AcnooUtils.businessCurrency}20,000',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 16.spMax),
                      ),
                    ],
                  ),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //Phone Number
                      Text(
                        '01855676145',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 12.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),

                      //Joining Date
                      Text(
                        '25 Jun 2023',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 12.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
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
            onPressed: () => Get.toNamed(
              '/add-employee',
              arguments: {'isEditMode': false},
            ),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('+ Add Employee'),
          ),
        ),
      ],
    );
  }
}

class DesignationListTab extends StatelessWidget {
  const DesignationListTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EmployeeManagementController>(
      init: EmployeeManagementController(),
      builder: (controller) {
        return controller.designationList.isEmpty
            ? AcnooEmptyScreen()
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: REdgeInsets.symmetric(horizontal: 20),
                      itemCount: controller.designationList.length,
                      itemBuilder: (context, index) => Padding(
                        padding: REdgeInsets.only(
                            top: index == 0 ? 16 : 0, bottom: 16),
                        child: Container(
                          padding: REdgeInsets.fromLTRB(24, 16, 22, 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AcnooAppColors.kLine),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.designationList[index],
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.k02,
                                ),
                              ),
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () => Get.toNamed(
                                      '/add-designation',
                                      arguments: {
                                        'isEditMode': true,
                                        'editValue':
                                            controller.designationList[index],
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
                                            'Are you sure you want to remove this designation?',
                                        onCancel: () => Get.close(1),
                                        onYes: () {
                                          controller.designationList
                                              .removeAt(index);
                                          controller.update();
                                          Get.close(1);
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
                        '/add-designation',
                        arguments: {
                          'isEditMode': false,
                        },
                      ),
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('+ Add Designation'),
                    ),
                  ),
                ],
              );
      },
    );
  }
}
