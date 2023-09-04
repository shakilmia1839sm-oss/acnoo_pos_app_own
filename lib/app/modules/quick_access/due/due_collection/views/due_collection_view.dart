import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../data/customer_demo.dart';
import '../../../sales/add_sales/widgets/party_list_dropdown_tile.dart';
import '../controllers/due_collection_controller.dart';

class DueCollectionView extends GetView<DueCollectionController> {
  const DueCollectionView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Due Collection')),

      //Action Button
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () => Get.back(),
                style: AcnooButtonStyle.kTertiaryButton,
                child: Text('Cancel'),
              ),
            ),
            RSizedBox.horizontal(20),
            Expanded(
              child: TextButton(
                onPressed: () {},
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('Save'),
              ),
            ),
          ],
        ),
      ),

      body: GetBuilder<DueCollectionController>(
        init: DueCollectionController(),
        builder: (controller) => AcnooScaffoldContainer(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: REdgeInsets.all(24),
                  child: Column(
                    children: [
                      //Invoice & Date
                      Row(
                        children: [
                          //Invoice
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Invoice No',
                                hintText: 'Enter Invoice No.',
                              ),
                            ),
                          ),
                          RSizedBox.horizontal(16),

                          //Date
                          Expanded(
                            child: TextFormField(
                              controller: controller.dateController,
                              // style: AcnooTextStyle.kSubtitleText.copyWith(
                              //   fontSize: 12.spMax,
                              // ),
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: 'Date',
                                hintText: 'Select Date',
                                suffixIcon: Icon(MdiIcons.clockOutline),
                                suffixIconConstraints:
                                    BoxConstraints(minWidth: 16 * 1.5),
                              ),
                              onTap: () => showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2023),
                                lastDate: DateTime(2024),
                              ).then(
                                (value) => controller.dateController.text =
                                    DateFormat('dd MMM YYYY').format(value!),
                              ),
                            ),
                          ),
                          RSizedBox.horizontal(16),
                          Expanded(
                            child: TextFormField(
                              controller: controller.timeController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: 'Time',
                                hintText: 'Enter Time',
                                suffixIcon: Icon(
                                  MdiIcons.clockOutline,
                                  size: 18.sp,
                                ),
                                suffixIconConstraints:
                                    BoxConstraints(minWidth: 16 * 1.5),
                              ),
                              onTap: () => showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              ).then(
                                (value) => controller.timeController.text =
                                    value!.format(context),
                              ),
                            ),
                          ),
                        ],
                      ), //Party Due
                      RSizedBox.vertical(20),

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

                          //TODO: Add Subtraction functionality
                          Text(
                            '\$500',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              color: AcnooAppColors.k05,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      RSizedBox.vertical(6),

                      //Party List
                      SearchField<AcnooDemoCustomer>(
                        searchInputDecoration: InputDecoration(
                          labelText: 'Parties*',
                          hintText: 'Select Parties',
                        ),
                        maxSuggestionsInViewPort: 4,
                        scrollbarAlwaysVisible: false,
                        offset: Offset(0, kToolbarHeight),
                        itemHeight: (57 + 10).h,
                        emptyWidget: Padding(
                          padding: REdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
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
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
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
                              padding: REdgeInsets.symmetric(
                                  horizontal: 16, vertical: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Showing saved Parties',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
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
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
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
                          ...controller.customerList
                              .map(
                                (customer) =>
                                    SearchFieldListItem<AcnooDemoCustomer>(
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
                      RSizedBox(height: 20),

                      //Reference Optional
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Reference (Optional)',
                          hintText: 'Enter Reference',
                        ),
                      ),
                      RSizedBox.vertical(20),

                      //Due Overview
                      Container(
                        padding: REdgeInsets.fromLTRB(10, 10, 10, 22),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: AcnooAppColors.kbg2,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AcnooAppColors.kLine,
                            width: 1.2,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                        ),
                        child: Column(
                          children: [
                            //Received Amount
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Received',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.spMax,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                RSizedBox(
                                  width: 178,
                                  child: TextFormField(
                                    textAlign: TextAlign.end,
                                    decoration: AcnooInputDecoration
                                        .kUnstyledTextField
                                        .copyWith(
                                      hintText: '\$2000',
                                    ),
                                  ),
                                )
                              ],
                            ),
                            RSizedBox.vertical(16),

                            //Total Amount
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Amount',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.spMax,
                                    color: AcnooAppColors.k09,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '\$2000',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.spMax,
                                    color: AcnooAppColors.k09,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                //Payment Type
                Container(
                  padding: REdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    border: Border.symmetric(
                      horizontal: BorderSide(color: AcnooAppColors.kLine),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Payment Type',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14,
                              color: AcnooAppColors.k03,
                            ),
                          ),
                          RSizedBox(width: 6),
                          Icon(
                            IconlyBold.wallet,
                            size: 20.sp,
                            color: AcnooAppColors.kPrimary,
                          ),
                        ],
                      ),
                      DropdownButton2(
                        underline: SizedBox(),
                        customButton: Container(
                          margin: REdgeInsets.symmetric(vertical: 14),
                          padding: REdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AcnooAppColors.kLine,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              Text(controller.selectedPaymentType.value),
                              RSizedBox(width: 6),
                              Icon(
                                UniconsLine.angle_down,
                                size: 16.sp,
                                color: AcnooAppColors.k03,
                              ),
                            ],
                          ),
                        ),
                        dropdownStyleData: DropdownStyleData(
                          width: 135,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 13.spMax,
                            color: AcnooAppColors.kParagraphColor),
                        value: controller.selectedPaymentType.value,
                        items: controller.paymentType
                            .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e),
                            )
                            .toList(),
                        onChanged: (value) {
                          controller.selectedPaymentType.value = value!;
                          controller.update();
                        },
                      )
                    ],
                  ),
                ),

                //For Mobile Banking
                Visibility(
                  visible:
                      controller.selectedPaymentType.value == 'Mobile Banking',
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Transaction ID',
                      hintText: 'Enter Transaction ID',
                    ),
                  ).marginSymmetric(horizontal: 24.w, vertical: 20.h),
                ),

                //Bank
                Visibility(
                  visible: controller.selectedPaymentType.value == 'Bank',
                  child: Padding(
                    padding: REdgeInsets.fromLTRB(24, 24, 24, 12),
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Bank Name',
                        hintText: 'Enter Bank Name',
                      ),
                    ),
                  ),
                ),

                //Cheque
                Visibility(
                  visible: controller.selectedPaymentType.value == 'Cheque',
                  child: Padding(
                    padding: REdgeInsets.fromLTRB(24, 24, 24, 12),
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Cheque No.',
                        hintText: 'Enter Cheque No.',
                      ),
                    ),
                  ),
                ),

                //Description & Image
                Padding(
                  padding: REdgeInsets.fromLTRB(
                    24,
                    controller.selectedPaymentType.value == 'Mobile Banking'
                        ? 4
                        : 24,
                    24,
                    24,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 7,
                        child: RSizedBox(
                          height: 72,
                          child: TextFormField(
                            maxLines: 2,
                            decoration: InputDecoration(
                                labelText: 'Description', hintText: 'Add note'),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          RSizedBox(width: 10),
                          Container(
                            padding: REdgeInsets.all(22),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color: AcnooAppColors.kLine,
                              ),
                            ),
                            child: Icon(
                              IconlyBold.camera,
                              size: 24.sp,
                              color: AcnooAppColors.k03,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
