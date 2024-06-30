import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';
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
            title: Text(controller.isEditMode ? LangKeys.editBrand.tr : LangKeys.addNewBrand.tr),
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
                        labelText: LangKeys.brandName.tr,
                        hintText: LangKeys.enterBrandName.tr,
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
                                  loadingWidget: AcnooLoadingWidget(),
                                )
                              : controller.editBrand(
                                  newValue: controller.brandNameController.text,
                                  loadingWidget: AcnooLoadingWidget(),
                                );
                        }
                      },

                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text(controller.isEditMode ? LangKeys.update.tr : LangKeys.save.tr),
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
