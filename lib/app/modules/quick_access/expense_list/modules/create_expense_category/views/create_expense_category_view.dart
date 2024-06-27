import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/create_expense_category_controller.dart';

class CreateExpenseCategoryView extends StatelessWidget {
  const CreateExpenseCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateExpenseCategoryController>(
      init: CreateExpenseCategoryController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: Text(
                controller.isEditMode ? LangKeys.editCategory.tr : LangKeys.addCategory.tr,
              ),
            ),
            body: AcnooScaffoldContainer(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.fWidth(_size)),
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
                      SizedBox(height: 14.fHeight(_size)),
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
                          controller.isEditMode ? LangKeys.update.tr : LangKeys.save.tr,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
