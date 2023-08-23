// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:searchfield/searchfield.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/add_sales_controller.dart';
import '../widgets/custom_toggle.dart';

class AddSalesView extends GetView<AddSalesController> {
  const AddSalesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Text('Add Sales'),
        centerTitle: false,
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              children: [
                AcnooCustomToggle(
                  values: ['Credit', 'Cash'],
                  onValueChanged: (p0) {
                    print(p0);
                  },
                ),
                RSizedBox(width: 16),
                InkResponse(
                  onTap: () {},
                  child: Icon(IconlyBold.setting),
                )
              ],
            ),
          )
        ],
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(24),
          child: Column(
            children: [
              //Invoice - Date - Time
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        // contentPadding: REdgeInsets.fromLTRB(14, 12, 8, 12),
                        labelText: 'Invoice No',
                        hintText: 'Enter Invoice',
                      ),
                    ),
                  ),
                  RSizedBox(width: 20),
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Date',
                        hintText: 'Enter Date',
                      ),
                    ),
                  ),

                  //TODO:Add Hiding functionality
                  RSizedBox(width: 20),
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Time',
                        hintText: 'Enter Time',
                      ),
                    ),
                  )
                ],
              ),

              RSizedBox(height: 20),

              //Party Due
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Party Balance:  ',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      color: AcnooAppColors.k03,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Obx(
                    () => Text(
                      //TODO: Add Subtract Calculation Here
                      controller.partyListController.text.isEmpty
                          ? "\$0.00"
                          : '\$${controller.selectedCustomer.value.balance}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        color: AcnooAppColors.k05,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              RSizedBox(height: 6),

              //Party List
              SearchField<AcnooDemoCustomer>(
                controller: controller.partyListController,
                searchInputDecoration: InputDecoration(
                  labelText: 'Parties*',
                  hintText: 'Select Parties',
                ),
                maxSuggestionsInViewPort: 4,
                scrollbarAlwaysVisible: false,
                offset: Offset(0, kToolbarHeight),
                itemHeight: (57 + 10).h,
                emptyWidget: Padding(
                  padding: REdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Party not found',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.k02,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.add_circle,
                            color: AcnooAppColors.kPrimary,
                            size: 20.sp,
                          ),
                          RSizedBox(width: 4),
                          Text(
                            'Add New',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kPrimary,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                suggestions: [
                  //First Item
                  SearchFieldListItem(
                    '',
                    item: null,
                    child: Padding(
                      padding:
                          REdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Showing saved Parties',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k02,
                            ),
                          ),
                          InkWell(
                            onTap: () => Get.toNamed('/sales-list'),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.add_circle,
                                  color: AcnooAppColors.kPrimary,
                                  size: 20.sp,
                                ),
                                RSizedBox(width: 4),
                                Text(
                                  'Add New',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  //Parties List
                  ...controller.demoCustomers
                      .map(
                        (customer) => SearchFieldListItem<AcnooDemoCustomer>(
                          customer.fullName,
                          item: customer,
                          child: PartiesListDropdownTile(
                            fullName: customer.fullName,
                            balance: customer.balance,
                            phoneNumber: customer.phoneNumber,
                          ),
                        ),
                      )
                      .toList(),
                ],
                onSuggestionTap: (selected) {
                  if (selected.item != null) {
                    controller.selectedCustomer.value = selected.item!;
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PartiesListDropdownTile extends StatelessWidget {
  const PartiesListDropdownTile({
    Key? key,
    required this.fullName,
    this.phoneNumber,
    this.balance,
  }) : super(key: key);

  final String fullName;
  final String? phoneNumber;
  final double? balance;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fullName,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff1A1A1A),
                ),
              ),
              RSizedBox(height: 4),
              Text(
                phoneNumber ?? '',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.k03,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Balance',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  color: AcnooAppColors.k03,
                ),
              ),
              RSizedBox(height: 4),
              Text(
                "\$${balance}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  color:
                      balance! < 1000 ? AcnooAppColors.k05 : AcnooAppColors.k09,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
