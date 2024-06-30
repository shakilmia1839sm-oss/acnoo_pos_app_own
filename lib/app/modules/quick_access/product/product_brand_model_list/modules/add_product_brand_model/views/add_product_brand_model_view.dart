import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/helper_widgets/loading_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../controllers/add_product_brand_model_controller.dart';

class AddProductBrandModelView extends StatelessWidget {
  const AddProductBrandModelView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductBrandModelController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? LangKeys.editModel.tr : LangKeys.addNewModel.tr),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  //Brand List Dropdown
                  DropdownButtonFormField2(
                    hint: Text(LangKeys.selectBrand.tr),
                    decoration: InputDecoration(labelText: LangKeys.brand.tr),
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.sp,
                      color: AcnooAppColors.k02,
                    ),
                    iconStyleData: IconStyleData(
                      icon: Icon(UniconsLine.angle_down),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      maxHeight: 300.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    buttonStyleData: ButtonStyleData(width: 0),
                    items: [
                      //First Item
                      DropdownMenuItem(
                        enabled: false,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '#',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                color: AcnooAppColors.k03,
                              ),
                            ),
                            Text.rich(
                              TextSpan(
                                text: '+ ${LangKeys.addNew.tr}',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.spMax,
                                  color: AcnooAppColors.kPrimary,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    controller.selectedBrand = null;
                                    controller.update();
                                    await Get.offNamed(
                                      '/brand-list',
                                      //Sending blank object to trigger !=null condition on CategoryListView
                                      arguments: {},
                                    )!
                                        .then(
                                      (value) {
                                        controller.selectedBrand = value;
                                        controller.update();
                                      },
                                    );
                                  },
                              ),
                            )
                          ],
                        ),
                      ),

                      //Brand List
                      ...List.generate(
                        controller.brandsRepo.brands.length,
                        (index) => DropdownMenuItem(
                          child: Text(
                              controller.brandsRepo.brands[index].name ?? ""),
                          value: controller.brandsRepo.brands[index].id,
                        ),
                      )
                    ],
                    value: controller.selectedBrand ?? null,
                    onChanged: (value) {
                      controller.selectedBrand = value;
                      controller.update();
                    },
                    validator: (value) {
                      if (value == null) {
                        return "Please select a brand";
                      }

                      return null;
                    },
                  ),
                  const Gap(24),

                  //Model Name
                  TextFormField(
                    controller: controller.modelNameController,
                    decoration: InputDecoration(
                      labelText: LangKeys.modelName.tr,
                      hintText: LangKeys.enterModelName.tr,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return LangKeys.pleaseEnterModelName.tr;
                      }
                      return null;
                    },
                  ),
                  RSizedBox(height: 30),
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        controller.isEditMode
                            ? controller.editBrandModel(
                                loadingWidget: AcnooLoadingWidget(),
                              )
                            : controller.addBrandModel(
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
    );
  }
}
