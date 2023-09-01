import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';

import '../controllers/create_expense_category_controller.dart';

class CreateExpenseCategoryView
    extends GetView<CreateExpenseCategoryController> {
  const CreateExpenseCategoryView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(controller.isEditMode ? 'Edit Category' : 'Add New Category'),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(24),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.categoryNameController,
                  decoration: InputDecoration(
                    labelText: 'Category Name',
                    hintText: 'Enter Category Name',
                  ),
                  validator: (value) => controller.handleValidation(value),
                ),
                RSizedBox(height: 30),
                TextButton(
                  onPressed: () => controller.isEditMode
                      ? controller.handleUpdateCategory(
                          oldValue: controller.editValue,
                          newValue: controller.categoryNameController.text,
                        )
                      : controller.handleCategoryAdding(),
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
