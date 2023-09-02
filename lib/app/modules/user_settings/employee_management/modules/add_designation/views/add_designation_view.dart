import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/add_designation_controller.dart';

class AddDesignationView extends GetView<AddDesignationController> {
  const AddDesignationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            controller.isEditMode ? 'Edit Designation' : 'Add Designation'),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(24),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.designationNameController,
                  decoration: InputDecoration(
                    labelText: 'Designation Name',
                    hintText: 'Enter Designation',
                  ),
                  validator: (value) => controller.handleValidation(value),
                ),
                RSizedBox(height: 30),
                TextButton(
                  onPressed: () => controller.isEditMode
                      ? controller.handleUpdateDesignation(
                          oldValue: controller.editValue,
                          newValue: controller.designationNameController.text,
                        )
                      : controller.handleDesignationAdding(),
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text(controller.isEditMode ? 'Update' : 'Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
