import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/quick_access/parties/party_details/widgets/transaction_info.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
import '../controllers/purchase_list_controller.dart';

class PurchaseListView extends GetView<PurchaseListController> {
  const PurchaseListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Purchase List'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(vertical: 16, horizontal: 24),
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
        onPressed: () => Get.toNamed('/add-purchase'),
        label: Text('+ Add Purchas'),
      ),
      body: AcnooScaffoldContainer(
        topBar: Column(
          children: [
            //Tabs
            TabBar(
              controller: controller.tabController,
              labelColor: AcnooAppColors.kPrimary,
              unselectedLabelColor: AcnooAppColors.k03,
              isScrollable: true,
              tabs: [
                //For All Parties
                Tab(text: 'All Parties'),

                //For Rest of the roles
                ...controller.tabTitle.map((e) => Tab(text: e)).toList(),
              ],
            ),

            //Search Field
            Padding(
              padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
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
          children: [
            ListView.builder(
              padding: REdgeInsets.only(bottom: 80),
              itemCount: 10,
              itemBuilder: (context, index) => TransactionInfoWidget(
                totalAmount: 2000,
                paidAmount: 700,
                dueAmount: 1300,
                dateTime: DateTime.now(),
                transactionID: 'TR6001',
                status: index % 2 == 0 ? 'Paid' : 'Unpaid',
              ),
            ),
            AcnooEmptyScreen(),
            AcnooEmptyScreen(),
            AcnooEmptyScreen(),
          ],
        ),
      ),
    );
  }
}
