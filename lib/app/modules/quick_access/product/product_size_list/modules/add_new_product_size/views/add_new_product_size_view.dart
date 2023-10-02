import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../controllers/add_new_product_size_controller.dart';

class AddNewProductSizeView extends StatelessWidget {
  const AddNewProductSizeView({Key? key}) : super(key: key);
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
                    validator: (value) =>
                        controller.handleSizeNameValidation(value),
                  ),
                  RSizedBox(height: 30),
                  TextButton(
                    // onPressed: () => controller.isEditMode
                    // ? controller.handleUpdateBrand(
                    //     oldValue: controller.editValue,
                    //     newValue: controller.brandNameController.text,
                    //   )
                    // : controller.handleBrandAdding(),

                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.addSize(
                                loadingWidget: Center(
                                  child: LoadingAnimationWidget.inkDrop(
                                    color: AcnooAppColors.kPrimary,
                                    size: 50,
                                  ),
                                ),
                              )
                            : controller.editSize(
                                newSize: controller.sizeNameController.text,
                                loadingWidget: Center(
                                  child: LoadingAnimationWidget.inkDrop(
                                    color: AcnooAppColors.kPrimary,
                                    size: 50,
                                  ),
                                ),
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
