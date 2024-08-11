import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_product_weight_controller.dart';

class AddProductWeightView extends StatelessWidget {
  const AddProductWeightView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductWeightController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? LangKeys.editWeight.tr : LangKeys.addWeight.tr),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.weightNameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: LangKeys.weightName.tr,
                      hintText: LangKeys.enterWeightName.tr,
                    ),
                    validator: (value) => controller.handleValidation(value),
                  ),
                  const Gap(24),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.handleAddWeight(AcnooLoadingWidget())
                            : controller.handleEditWeight(AcnooLoadingWidget());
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
