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
            Text(controller.isEditMode.value ? 'Edit Category' : 'Add New Category'),
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.all(20),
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
                ),
                RSizedBox(height: 30),
                TextButton(
                  onPressed: () => controller.saveCategory(),
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text(controller.isEditMode.value ? 'Update' : 'Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
