import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
import '../controllers/ledger_list_controller.dart';

class LedgerListView extends GetView<LedgerListController> {
  const LedgerListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ledger'),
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
      body: AcnooScaffoldContainer(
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
            Padding(
              padding: REdgeInsets.fromLTRB(20, 16, 20, 12),
              child: TextFormField(
                decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                  prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                  hintText: 'Search here...',
                ),
              ),
            ),
          ],
        ),
        child: Column(
          children: [
            Flexible(
              child: TabBarView(
                controller: controller.tabController,
                children: controller.roleList.map(
                  (role) {
                    final filteredCustomers = controller.customerList
                        .where((customer) => customer.role == role)
                        .toList();
                    return ListView.builder(
                      itemCount: filteredCustomers.length,
                      itemBuilder: (context, index) => SizedBox(),
                      //  CustomerTile(
                      //   onTap: () => Get.toNamed(
                      //     '/ledger-details',
                      //     arguments: {'customer': filteredCustomers[index]},
                      //   ),
                      //   customer: filteredCustomers[index],
                      // ),
                    );
                  },
                ).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
