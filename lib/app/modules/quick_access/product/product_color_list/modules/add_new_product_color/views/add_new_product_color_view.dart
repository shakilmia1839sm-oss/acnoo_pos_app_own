import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../../../../widgets/common_widgets.dart';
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
                    validator: (value) =>
                        controller.handleColorNameValidation(value),
                  ),
                  RSizedBox.vertical(20),
                  TextFormField(
                    controller: controller.hexCodeController,
                    decoration: InputDecoration(
                      labelText: 'Hex Code',
                      hintText: 'Enter Hex Code',
                    ),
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
                            ? controller.addColor(
                                loadingWidget: Center(
                                  child: LoadingAnimationWidget.inkDrop(
                                    color: AcnooAppColors.kPrimary,
                                    size: 50,
                                  ),
                                ),
                              )
                            : controller.editColor(
                                newColor: controller.colorNameController.text,
                                newHexCode: controller.hexCodeController.text,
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
