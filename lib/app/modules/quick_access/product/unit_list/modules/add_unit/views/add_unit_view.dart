import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_unit_controller.dart';

class AddUnitView extends StatelessWidget {
  const AddUnitView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddUnitController>(
      init: AddUnitController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? 'Edit Unit' : 'Add New Unit'),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(24),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.unitNameController,
                    decoration: InputDecoration(
                      labelText: 'Unit Name',
                      hintText: 'Enter Unit Name',
                    ),
                    validator: (value) => controller.handleValidation(value),
                  ),
                  RSizedBox(height: 30),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.addUnit(
                                loadingWidget: AcnooLoadingWidget(),
                              )
                            : controller.editUnit(
                                newValue: controller.unitNameController.text,
                                loadingWidget: AcnooLoadingWidget(),
                              );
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
