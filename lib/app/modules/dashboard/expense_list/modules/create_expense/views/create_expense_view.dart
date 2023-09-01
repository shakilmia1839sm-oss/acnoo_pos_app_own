import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/create_expense_controller.dart';

class CreateExpenseView extends GetView<CreateExpenseController> {
  const CreateExpenseView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Expense')),
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () {},
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text('Save'),
        ),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField2(
                      hint: Text('0'),
                      decoration: InputDecoration(labelText: 'Invoice No'),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.sp,
                        color: AcnooAppColors.k02,
                      ),
                      iconStyleData:
                          IconStyleData(icon: Icon(UniconsLine.angle_down)),
                      dropdownStyleData: DropdownStyleData(
                        width: 121.w,
                        maxHeight: 300.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6)),
                      ),
                      items: List.generate(
                        15,
                        (index) => DropdownMenuItem(
                          child: Text('${index + 1}'),
                          value: index + 1,
                        ),
                      ),
                      onChanged: (value) {},
                    ),
                  ),
                  RSizedBox.horizontal(8),

                  //Date Field
                  Expanded(
                    child: TextFormField(
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: 'Date',
                          hintText: 'Enter Date',
                          suffixIcon: Icon(
                            IconlyLight.calendar,
                            size: 18.sp,
                          ),
                          suffixIconConstraints:
                              BoxConstraints(minWidth: 16 * 1.5),
                        ),
                        onTap: () => showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2030),
                            )),
                  ),
                  RSizedBox.horizontal(8),

                  //Time Field
                  Expanded(
                    child: TextFormField(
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
                      ),
                    ),
                  )
                ],
              ),
              RSizedBox.vertical(20),

              //Expense Title
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Expense Title',
                  hintText: 'Enter Expense',
                ),
              ),
              RSizedBox.vertical(20),

              //Expense Category
              DropdownButtonFormField2(
                decoration: InputDecoration(
                  labelText: 'Expense Category',
                  hintText: 'Select category',
                ),
                style: AcnooTextStyle.kSubtitleText
                    .copyWith(color: AcnooAppColors.k02),
                iconStyleData:
                    IconStyleData(icon: Icon(UniconsLine.angle_down)),
                dropdownStyleData: DropdownStyleData(
                  width: 366.w,
                  maxHeight: 300.h,
                ),
                items: controller.expenseCategory
                    .map(
                      (e) => DropdownMenuItem(
                        child: Text(e),
                        value: e,
                      ),
                    )
                    .toList(),
                onChanged: (value) {},
              ),
              RSizedBox(height: 20),

              //Payment Amount
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Payment',
                  hintText: 'Enter amount',
                ),
              ),
              RSizedBox(height: 20),

              //Payment Method
              DropdownButtonFormField2(
                decoration: InputDecoration(
                  labelText: 'Payment Method',
                  hintText: 'Select Payment Method',
                ),
                style: AcnooTextStyle.kSubtitleText
                    .copyWith(color: AcnooAppColors.k02),
                iconStyleData:
                    IconStyleData(icon: Icon(UniconsLine.angle_down)),
                dropdownStyleData: DropdownStyleData(
                  width: 366.w,
                  maxHeight: 300.h,
                ),
                items: [
                  DropdownMenuItem(
                    child: Text('Cash'),
                    value: 'Cash',
                  ),
                  DropdownMenuItem(
                    child: Text('Credit'),
                    value: 'Credit',
                  ),
                ],
                onChanged: (value) {},
              ),
              RSizedBox(height: 20),

              //Note
              TextFormField(
                maxLines: 3,
                decoration: InputDecoration(
                    labelText: 'Note (Optional)', hintText: 'Enter Text'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
