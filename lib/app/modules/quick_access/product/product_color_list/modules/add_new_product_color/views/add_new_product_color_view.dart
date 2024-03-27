import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../controllers/add_new_product_color_controller.dart';

class AddNewProductColorView extends StatelessWidget {
  const AddNewProductColorView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductColorController>(
      init: AddNewProductColorController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? 'Edit Color' : 'Add New Color'),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(24),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.colorNameController,
                    decoration: InputDecoration(
                      labelText: 'Color Name',
                      hintText: 'Enter Color Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter color name";
                      }
                      return null;
                    },
                  ),
                  const RSizedBox.vertical(20),
                  TextFormField(
                    controller: controller.hexCodeController,
                    decoration: InputDecoration(
                      labelText: 'Hex Code',
                      hintText: 'Enter Hex Code',
                    ),
                  ),
                  RSizedBox(height: 30),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.addColor()
                            : controller.editColor();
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
