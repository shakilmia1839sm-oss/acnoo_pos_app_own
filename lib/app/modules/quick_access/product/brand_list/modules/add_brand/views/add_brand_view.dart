import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../controllers/add_brand_controller.dart';

class AddBrandView extends StatelessWidget {
  const AddBrandView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddBrandController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(controller.isEditMode ? 'Edit Brand' : 'Add New Brand'),
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: REdgeInsets.all(20),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: controller.brandNameController,
                      decoration: InputDecoration(
                        labelText: 'Brand Name',
                        hintText: 'Enter Brand Name',
                      ),
                      validator: (value) => controller.handleValidation(value),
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
                              ? controller.addBrand(
                                  loadingWidget: Center(
                                    child: LoadingAnimationWidget.inkDrop(
                                      color: AcnooAppColors.kPrimary,
                                      size: 50,
                                    ),
                                  ),
                                )
                              : controller.editBrand(
                                  newValue: controller.brandNameController.text,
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
      ),
    );
  }
}
