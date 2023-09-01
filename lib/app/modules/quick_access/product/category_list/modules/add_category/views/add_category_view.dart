import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../controllers/add_category_controller.dart';

class AddCategoryView extends GetView<AddCategoryController> {
  const AddCategoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddCategoryController>(
      init: AddCategoryController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Add New Category')),
        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
            child: TextFormField(
              controller: controller.categoryNameController,
              decoration: InputDecoration(
                labelText: 'Category Name',
                hintText: 'Enter Category Name',
              ),
            ),
          ),
          child: SingleChildScrollView(
            padding: REdgeInsets.fromLTRB(24, 12, 24, 0),
            child: Column(
              children: [
                Wrap(
                  direction: Axis.horizontal,
                  runAlignment: WrapAlignment.end,
                  children: controller.variationValues.entries
                      .map(
                        (e) => RSizedBox(
                          width: ScreenUtil().screenWidth / 2,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Checkbox(
                                value: e.value!.value,
                                onChanged: (value) {
                                  e.value!.value = value!;
                                  controller.update();
                                },
                              ),
                              Text(
                                e.key,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                  color: AcnooAppColors.k03,
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
                RSizedBox.vertical(30),
                TextButton(
                  onPressed: () {
                    controller.isEditMode
                        ? controller.handleUpdate(
                            oldValue: controller.editCategoryValue!)
                        : controller.handleAddingNewCategory();
                    Get.back();
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Save'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
