import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../widgets/constants.dart';
import '../controllers/add_employee_controller.dart';

class AddEmployeeView extends GetView<AddEmployeeController> {
  const AddEmployeeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title:
              Text(!controller.isEditMode ? 'Add Employee' : 'Edit Employee')),
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () {},
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text(controller.isEditMode ? 'Update' : 'Save'),
        ),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(24),
          child: Column(
            children: [
              //Name
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'Enter full name',
                ),
              ),
              RSizedBox.vertical(20),

              //Phone Number
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  hintText: 'Enter phone number',
                ),
              ),
              RSizedBox.vertical(20),

              //Email Address
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  hintText: 'Enter email address',
                ),
              ),
              RSizedBox.vertical(20),

              //Gender
              DropdownButtonFormField2(
                decoration: InputDecoration(
                  labelText: 'Gender',
                  hintText: 'Select gender',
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
                    child: Text('Male'),
                    value: 'Male',
                  ),
                  DropdownMenuItem(
                    child: Text('Female'),
                    value: 'Female',
                  ),
                ],
                onChanged: (value) {},
              ),
              RSizedBox.vertical(20),

              //Birth Date
              TextFormField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Birth Date',
                  hintText: 'Select birth date',
                  suffixIcon: Icon(
                    IconlyLight.calendar,
                    size: 24.spMax,
                  ),
                ),
                onTap: () => showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2023),
                  lastDate: DateTime(2024),
                ),
              ),
              RSizedBox.vertical(20),

              //Joining Date
              TextFormField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Joining Date',
                  hintText: 'Select joining date',
                  suffixIcon: Icon(
                    IconlyLight.calendar,
                    size: 24.spMax,
                  ),
                ),
                onTap: () => showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2023),
                  lastDate: DateTime(2024),
                ),
              ),
              RSizedBox.vertical(20),

              // Designation
              DropdownButtonFormField2(
                decoration: InputDecoration(
                  labelText: 'Designation',
                  hintText: 'Select designation',
                ),
                style: AcnooTextStyle.kSubtitleText
                    .copyWith(color: AcnooAppColors.k02),
                iconStyleData:
                    IconStyleData(icon: Icon(UniconsLine.angle_down)),
                dropdownStyleData: DropdownStyleData(
                  width: 366.w,
                  maxHeight: 300.h,
                ),
                items: controller.designationList
                    .map((element) => DropdownMenuItem(
                          child: Text(element),
                          value: element,
                        ))
                    .toList(),
                onChanged: (value) {},
              ),
              RSizedBox.vertical(20),

              //Basic Salary
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Basic Salary',
                  hintText: 'Enter salary',
                  suffixIcon: Icon(
                    IconlyLight.calendar,
                    size: 24.spMax,
                  ),
                ),
              ),
              RSizedBox.vertical(20),
            ],
          ),
        ),
      ),
    );
  }
}
