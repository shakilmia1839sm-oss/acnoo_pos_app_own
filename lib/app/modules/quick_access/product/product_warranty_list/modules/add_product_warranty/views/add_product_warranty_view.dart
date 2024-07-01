import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_product_warranty_controller.dart';

class AddProductWarrantyView extends StatelessWidget {
  const AddProductWarrantyView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductWarrantyController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? LangKeys.editWarranty.tr : LangKeys.addWarranty.tr),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.WarrantyNameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: LangKeys.warrantyName.tr,
                      hintText: LangKeys.enterWarrantyName.tr,
                    ),
                    validator: (value) => controller.handleValidation(value),
                  ),
                  const Gap(24),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.handleAddWarranty(AcnooLoadingWidget())
                            : controller
                                .handleEditWarranty(AcnooLoadingWidget());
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
