import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../controllers/view_employee_details_controller.dart';

class ViewEmployeeDetailsView extends GetView<ViewEmployeeDetailsController> {
  const ViewEmployeeDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View Details')),

      //Action Button
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () => Get.dialog(
                  ShowRemoveAlert(
                    msg: 'Are you sure you want to delete this Employee?',
                    onCancel: () => Get.close(1),
                    onYes: () => Get.back(),
                  ),
                ),
                style: AcnooButtonStyle.kTertiaryButton,
                child: Text('Delete'),
              ),
            ),
            RSizedBox.horizontal(18),
            Expanded(
              child: TextButton(
                onPressed: () => Get.toNamed('/add-employee',
                    arguments: {'isEditMode': true}),
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('Edit'),
              ),
            ),
          ],
        ),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(24),
          child: Column(
            children: controller.employeeDetails.entries
                .map(
                  (e) => AcnooInfoRow(
                    title: e.key,
                    value: e.value,
                    width: 200,
                    titleTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                      color: AcnooAppColors.k03,
                    ),
                    valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
