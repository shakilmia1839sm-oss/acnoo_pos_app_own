import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../controllers/add_new_product_size_controller.dart';

class AddNewProductSizeView extends StatelessWidget {
  const AddNewProductSizeView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductSizeController>(
      init: AddNewProductSizeController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? 'Edit Size' : 'Add New Size'),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(24),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.sizeNameController,
                    decoration: InputDecoration(
                      labelText: 'Size Name',
                      hintText: 'Enter Size Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter size name";
                      }
                      return null;
                    },
                  ),
                  const RSizedBox(height: 30),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.addSize()
                            : controller.editSize();
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text(controller.isEditMode ? 'Update' : 'Save'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
