import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_product_type_controller.dart';

class AddProductTypeView extends StatelessWidget {
  const AddProductTypeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductTypeController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? 'Edit Type' : 'Add Type'),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.typeNameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: 'Type Name',
                      hintText: 'Enter Type Name',
                    ),
                    validator: (value) => controller.handleValidation(value),
                  ),
                  const Gap(24),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.handleAddType(AcnooLoadingWidget())
                            : controller.handleEditType(AcnooLoadingWidget());
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text(controller.isEditMode ? 'Update' : 'Save'),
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
