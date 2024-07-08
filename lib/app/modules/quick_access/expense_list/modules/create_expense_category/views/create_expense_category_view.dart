import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../services/language/lang_keys.dart';
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/create_expense_category_controller.dart';

class CreateExpenseCategoryView extends StatelessWidget {
  const CreateExpenseCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<CreateExpenseCategoryController>(
      init: CreateExpenseCategoryController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(
            controller.isEditMode
                ? LangKeys.editCategory.tr
                : LangKeys.addCategory.tr,
          ),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.categoryNameController,
                    decoration: InputDecoration(
                      labelText: LangKeys.categoryName.tr,
                      hintText: LangKeys.enterCategoryName.tr,
                    ),
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return LangKeys.pleaseEnterCategoryName.tr;
                      }
                      return null;
                    },
                  ),
                  const RSizedBox(height: 14),
                  TextButton(
                    onPressed: () async {
                      FocusManager.instance.primaryFocus?.unfocus();
                      if (controller.formKey.currentState!.validate()) {
                        if (controller.isEditMode) {
                          await controller.updateExpenseCategory();
                        } else {
                          await controller.createExpenseCategory();
                        }
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text(
                      controller.isEditMode
                          ? LangKeys.update.tr
                          : LangKeys.save.tr,
                    ),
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
