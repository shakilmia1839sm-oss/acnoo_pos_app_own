import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_category_controller.dart';

class AddCategoryView extends StatelessWidget {
  const AddCategoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddCategoryController>(
      init: AddCategoryController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(
                controller.isEditMode ? LangKeys.editCategory.tr : LangKeys.addNewCategory.tr),
          ),
          body: AcnooScaffoldContainer(
            child: Form(
              key: controller.formKey,
              child: SingleChildScrollView(
                padding: REdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Column(
                  children: [
                    TextFormField(
                      controller: controller.categoryNameController,
                      decoration: InputDecoration(
                        labelText: LangKeys.categoryName.tr,
                        hintText: LangKeys.enterCategoryName.tr,
                      ),
                      validator: (value) => controller.handleValidation(value),
                    ),

                    // Wrap(
                    //   direction: Axis.horizontal,
                    //   runAlignment: WrapAlignment.end,
                    //   children: controller.variationValues.entries
                    //       .map(
                    //         (e) => RSizedBox(
                    //           width: ScreenUtil().screenWidth / 2,
                    //           child: Row(
                    //             mainAxisSize: MainAxisSize.min,
                    //             children: [
                    //               Checkbox(
                    //                 value: e.value!.value,
                    //                 onChanged: (value) {
                    //                   e.value!.value = value!;
                    //                   controller.update();
                    //                 },
                    //               ),
                    //               Text(
                    //                 e.key,
                    //                 style: AcnooTextStyle.kSubtitleText.copyWith(
                    //                   fontSize: 16.spMax,
                    //                   fontWeight: FontWeight.w500,
                    //                   color: AcnooAppColors.k03,
                    //                 ),
                    //               )
                    //             ],
                    //           ),
                    //         ),
                    //       )
                    //       .toList(),
                    // ),
                    RSizedBox.vertical(16),
                    TextButton(
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          FocusScope.of(context).unfocus();
                          !controller.isEditMode
                              ? controller.addCategory(
                                  loadingWidget: AcnooLoadingWidget(),
                                )
                              : controller.editCategory(
                                  newValue:
                                      controller.categoryNameController.text,
                                  loadingWidget: AcnooLoadingWidget(),
                                );
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text(LangKeys.save.tr),
                    )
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
