import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/quick_access/parties/party_details/widgets/transaction_info.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/due_list_controller.dart';

class DueListView extends GetView<DueListController> {
  const DueListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Due List'),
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
              onChanged: (value) =>
                  controller.selectedFilterFrequency.value = value!,
            ),
          )
        ],
      ),

      //Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/due-collection'),
        label: Text('+ Payment'),
      ),

      body: GetBuilder<DueListController>(
        init: DueListController(),
        builder: (controller) => AcnooScaffoldContainer(
          topBar: Column(
            children: [
              TabBar(
                controller: controller.tabController,
                labelColor: AcnooAppColors.kPrimary,
                unselectedLabelColor: AcnooAppColors.k03,
                isScrollable: true,
                tabs: controller.roleList
                    .map(
                      (e) => Tab(text: e),
                    )
                    .toList(),
              ),

              //Overview
              Container(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                height: 60.h,
                decoration: BoxDecoration(
                  color: AcnooAppColors.kbg,
                  border: Border(
                    bottom: BorderSide(
                      color: AcnooAppColors.kLine,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Due',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    VerticalDivider(
                      thickness: 2.5,
                    ),
                    Text(
                      '\$20,000',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        color: AcnooAppColors.k05,
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              //Search Field
              Padding(
                padding: REdgeInsets.fromLTRB(20, 16, 20, 8),
                child: TextFormField(
                  decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                    prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                    hintText: 'Search here...',
                  ),
                ),
              ),
            ],
          ),
          child: TabBarView(
            controller: controller.tabController,
            children:
                // Filtered Customers
                controller.roleList.map(
              (role) {
                final filteredCustomers = controller.customerList
                    .where((customer) => customer.role == role)
                    .toList();
                return ListView.builder(
                  padding: REdgeInsets.only(bottom: 80),
                  itemCount: filteredCustomers.length,
                  itemBuilder: (context, index) => TransactionInfoWidget(
                    status: 'Due',
                    customerName: 'Wade Warren',
                    transactionID: 'TR600$index',
                    totalAmount: 2000,
                    paidAmount: 1500,
                    dueAmount: 500,
                    dateTime: DateTime.now(),
                  ),
                );
              },
            ).toList(),
          ),
        ),
      ),
    );
  }
}
