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
import '../controllers/expense_report_controller.dart';

class ExpenseReportView extends GetView<ExpenseReportController> {
  const ExpenseReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expense Report'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
          crossAxisAlignment: CrossAxisAlignment.start,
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
              height: 56.h,
              padding: REdgeInsets.symmetric(vertical: 6, horizontal: 12),
              color: AcnooAppColors.kbg3,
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
                    height: 54.h,
                    width: 2.5,
                    margin: REdgeInsets.symmetric(horizontal: 24),
                    color: AcnooAppColors.kLine,
                  ),
                  Text(
                    '\$20,000',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                      color: AcnooAppColors.k06,
                    ),
                  ),
                ],
              ),
            ),

            //Search Field
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: TextFormField(
                decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                  prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                  hintText: 'Search here...',
                ),
              ),
            ),
          ],
        ),
        child: ListView.builder(
          padding: REdgeInsets.symmetric(horizontal: 24),
          itemCount: 15,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(
              top: index == 0 ? 16 : 0,
              bottom: 16,
            ),
            child: Container(
              padding: REdgeInsets.fromLTRB(16, 10, 12, 10),
              decoration: BoxDecoration(
                border: Border.all(color: AcnooAppColors.kLine),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Employee Salary',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                              ),
                            ),
                            RSizedBox.vertical(4),
                            Text(
                              'Salary',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 12.spMax,
                                color: AcnooAppColors.k03,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '\$20,000',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                              ),
                            ),
                            RSizedBox.vertical(4),
                            Text(
                              '25 Jun 2023',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 12.spMax,
                                color: AcnooAppColors.k03,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  RSizedBox.horizontal(14),
                  Icon(
                    MdiIcons.dotsVertical,
                    color: AcnooAppColors.k03,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
