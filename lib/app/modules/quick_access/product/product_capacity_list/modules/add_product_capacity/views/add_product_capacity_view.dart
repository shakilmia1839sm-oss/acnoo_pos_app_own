import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:electronics_pos/app/widgets/helper_widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../controllers/add_product_capacity_controller.dart';

class AddProductCapacityView extends StatelessWidget {
  const AddProductCapacityView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductCapacityController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? LangKeys.editCapacity.tr : LangKeys.addCapacity.tr),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.capacityNameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: LangKeys.capacityName.tr,
                      hintText: LangKeys.enterCapacityName.tr,
                    ),
                    validator: (value) => controller.handleValidation(value),
                  ),
                  const Gap(24),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.handleAddCapacity(AcnooLoadingWidget())
                            : controller
                                .handleEditCapacity(AcnooLoadingWidget());
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text(controller.isEditMode ? LangKeys.update.tr : LangKeys.save.tr),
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
