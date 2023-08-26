import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import 'package:electronics_pos/app/data/customer_demo.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';

import '../controllers/parties_list_controller.dart';

class PartiesListView extends GetView<PartiesListController> {
  const PartiesListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Parties List'),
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
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () => Get.toNamed('/add-parties'),
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text('+ Add Parties'),
        ),
      ),
      body: GetBuilder<PartiesListController>(
        init: PartiesListController(),
        builder: (controller) => AcnooScaffoldContainer(
          topBar: Column(
            children: [
              TabBar(
                controller: controller.tabController,
                labelColor: AcnooAppColors.kPrimary,
                unselectedLabelColor: AcnooAppColors.k03,
                isScrollable: true,
                tabs: [
                  //For All Parties
                  Tab(text: 'All Parties'),

                  //For Rest of the roles
                  ...controller.roleList
                      .map(
                        (e) => Tab(text: e),
                      )
                      .toList(),
                ],
              ),
              Padding(
                padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
                child: TextFormField(
                  decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                    prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                    hintText: 'Search here...',
                    suffixIcon: InkResponse(
                      onTap: () => Get.bottomSheet(
                        FilterBottomSheet(),
                        backgroundColor: AcnooAppColors.kWhite,
                        isScrollControlled: false,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(30),
                          ),
                        ),
                      ),
                      child: Container(
                        margin: REdgeInsets.all(4),
                        height: 44.h,
                        width: 44.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AcnooAppColors.kPrimary,
                        ),
                        child: Icon(
                          MdiIcons.tuneVariant,
                          color: AcnooAppColors.kWhite,
                          size: 24.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          child: TabBarView(
            controller: controller.tabController,
            children: [
              // AllProducts
              ListView.builder(
                itemCount: controller.customerList.length,
                itemBuilder: (context, index) => CustomerTile(
                  onTap: () => Get.toNamed(
                    '/party-details',
                    arguments: {'customer': controller.customerList[index]},
                  ),
                  customer: controller.customerList[index],
                ),
              ),

              // Filtered Customers
              ...controller.roleList.map(
                (role) {
                  final filteredCustomers = controller.customerList
                      .where((customer) => customer.role == role)
                      .toList();
                  return ListView.builder(
                    itemCount: filteredCustomers.length,
                    itemBuilder: (context, index) => CustomerTile(
                      onTap: () => Get.toNamed(
                        '/party-details',
                        arguments: {'customer': filteredCustomers[index]},
                      ),
                      customer: filteredCustomers[index],
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CustomerTile extends StatelessWidget {
  const CustomerTile({Key? key, required this.customer, this.onTap})
      : super(key: key);

  final AcnooDemoCustomer customer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: AcnooInitialsAvatar(fullName: customer.fullName),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            customer.fullName,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16.sp,
              color: Color(0xff22215B),
            ),
          ),
          Text(
            customer.balance!.toString(),
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16.sp,
              color: Color(0xff22215B),
            ),
          ),
        ],
      ),
      subtitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            customer.role,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 12.spMax,
              color: _getRoleColor(customer.role),
            ),
          ),
          Text(
            _getBalanceStatus(customer.balance!),
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 12.spMax,
              color: _getBalanceColor(customer.balance!),
            ),
          ),
        ],
      ),
      trailing: Icon(UniconsLine.angle_right),
    );
  }

  Color _getRoleColor(String role) {
    if (role == 'Retailer') return AcnooAppColors.k09;
    if (role == 'Wholesaler') return AcnooAppColors.k06;
    if (role == 'Supplier') return AcnooAppColors.kPrimary;
    return AcnooAppColors.k07;
  }

  Color _getBalanceColor(double balance) {
    if (balance < 700) return AcnooAppColors.k05;
    if (balance >= 700 && balance <= 1000) return AcnooAppColors.k09;
    return AcnooAppColors.k07;
  }

  String _getBalanceStatus(double balance) {
    if (balance < 700) return 'Due';
    if (balance >= 700 && balance <= 1000) return 'Paid';
    return 'Advanced';
  }
}

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> status = [
      "Due",
      "Paid",
      "Advanced",
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: REdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () => Get.close(1),
                child: Icon(Icons.close, size: 24.sp),
              )
            ],
          ),
        ),
        Padding(
          padding: REdgeInsets.all(24),
          child: GetBuilder<PartiesListController>(
            init: PartiesListController(),
            builder: (controller) {
              return Column(
                children: [
                  DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Party Type*',
                      hintText: 'Select one',
                    ),
                    dropdownStyleData: DropdownStyleData(width: 366.w),
                    items: controller.roleList
                        .map(
                          (element) => DropdownMenuItem(
                            child: Text(element),
                            value: element,
                          ),
                        )
                        .toList(),
                    onChanged: (value) {},
                  ),
                  RSizedBox(height: 24),
                  DropdownButtonFormField2(
                    dropdownStyleData: DropdownStyleData(width: 366.w),
                    decoration: InputDecoration(
                      labelText: 'Status*',
                      hintText: 'Select one',
                    ),
                    items: status
                        .map(
                          (element) => DropdownMenuItem(
                            child: Text(element),
                            value: element,
                          ),
                        )
                        .toList(),
                    onChanged: (value) {},
                  ),
                ],
              );
            },
          ),
        ),
        Padding(
          padding: REdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Get.close(1),
                  style: AcnooButtonStyle.kSecondaryButton.copyWith(
                    foregroundColor:
                        MaterialStateProperty.all(AcnooAppColors.k06),
                    backgroundColor: MaterialStateProperty.all(
                      AcnooAppColors.k06.withOpacity(0.1),
                    ),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        side: BorderSide(
                          color: AcnooAppColors.k06,
                          width: 1.25,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  child: Text('Cancel'),
                ),
              ),
              RSizedBox(width: 18),
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Apply'),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
