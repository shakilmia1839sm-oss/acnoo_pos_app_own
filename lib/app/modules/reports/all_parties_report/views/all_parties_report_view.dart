import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/constants.dart';
import '../controllers/all_parties_report_controller.dart';

class AllPartiesReportView extends GetView<AllPartiesReportController> {
  const AllPartiesReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Parties Ledger'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      // color: AcnooAppColors.kWhite.withOpacity(0.22),
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/sheet_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child:
                        Image.asset('assets/images/acnoo_assets/pdf_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/printer_icon.png'),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      body: AcnooScaffoldContainer(
        topBar: Column(
          children: [
            //Filters
            Padding(
              padding: REdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.fromDateController,
                      readOnly: true,
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.spMax),
                      decoration: InputDecoration(
                        labelText: 'From Date',
                        hintText: 'Select Date',
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
                      ),
                      onTap: () => showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2024),
                      ).then(
                        (value) => controller.fromDateController.text =
                            DateFormat('dd MMM yyyy').format(value!),
                      ),
                    ),
                  ),
                  RSizedBox(width: 12),

                  //To Date Selector
                  Expanded(
                    child: TextFormField(
                      controller: controller.toDateController,
                      readOnly: true,
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.spMax),
                      decoration: InputDecoration(
                        labelText: 'To Date',
                        hintText: 'Select Date',
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
                      ),
                      onTap: () => showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2024),
                      ).then(
                        (value) => controller.toDateController.text =
                            DateFormat('dd MMM yyyy').format(value!),
                      ),
                    ),
                  ),

                  RSizedBox(width: 12),

                  //Frequency Selector
                  Expanded(
                    child: DropdownButton2(
                      underline: SizedBox(),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k03,
                      ),
                      dropdownStyleData: DropdownStyleData(width: 100),
                      customButton: InputDecorator(
                        decoration: InputDecoration(
                          label: Text(
                            'Daily',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 20.sp,
                              color: AcnooAppColors.k02,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(controller.selectedFilterByFrequency.value),
                            Icon(
                              UniconsLine.angle_down,
                              size: 16.spMax,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      items: controller.filterByFrequency
                          .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedFilterByFrequency.value = value!;
                        controller.update();
                      },
                    ),
                  ),
                ],
              ),
            ),

            //Overview Card
            Container(
              padding: REdgeInsets.symmetric(vertical: 12),
              color: AcnooAppColors.kbg3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        '${AcnooUtils.businessCurrency}400,000.00',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                          color: AcnooAppColors.k09,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Paid Amount',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 54.h,
                    width: 2.5,
                    margin: REdgeInsets.symmetric(horizontal: 20),
                    color: AcnooAppColors.kLine,
                  ),
                  Column(
                    children: [
                      Text(
                        '${AcnooUtils.businessCurrency}50,000.00',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                          color: AcnooAppColors.k05,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Due Amount',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            //Search Field
            Padding(
              padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
              child: TextFormField(
                decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                  prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                  hintText: 'Search here...',
                  suffixIcon: InkResponse(
                    onTap: () => Get.bottomSheet(
                      AllPartiesReportBottomSheet(),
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
        child: ListView.builder(
          itemCount: controller.customerList.length,
          itemBuilder: (context, index) => SizedBox(),
          //  CustomerTile(
          //   onTap: () => Get.toNamed(
          //     '/ledger-details',
          //     arguments: {
          //       'customer': controller.customerList[index],
          //     },
          //   ),
          //   customer: controller.customerList[index],
          // ),
        ),
      ),
    );
  }
}

class AllPartiesReportBottomSheet extends StatelessWidget {
  const AllPartiesReportBottomSheet({super.key});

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
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
          child: GetBuilder<AllPartiesReportController>(
            init: AllPartiesReportController(),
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
