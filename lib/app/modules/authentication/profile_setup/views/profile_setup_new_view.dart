import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../core/helpers/number_formatter.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/profile_setup_controller.dart';

class ProfileSetupNewView extends StatelessWidget {
  const ProfileSetupNewView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<ProfileSetupController>(
      init: ProfileSetupController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            leading: Get.arguments?['previousRoute'] == '/splash'
                ? SizedBox()
                : null,
            leadingWidth:
                Get.arguments?['previousRoute'] == '/splash' ? 24 : null,
            title: Text(LangKeys.setupProfile.tr),
          ),
          body: AcnooScaffoldContainer(
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 24),
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        children: [
                          // Business Name
                          TextFormField(
                            controller: controller.businessNameController,
                            keyboardType: TextInputType.name,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: LangKeys.companyAndBusinessName.tr,
                              hintText: LangKeys.enterCompanyAndBusinessName.tr,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return LangKeys.pleaseEnterCompanyOrBusinessName.tr;
                              }
                              return null;
                            },
                          ),
                          const Gap(20),
                          // Business category
                          DropdownButtonFormField2(
                            decoration: InputDecoration(
                              labelText: LangKeys.businessCategory.tr,
                              hintText: LangKeys.selectCategory.tr,
                            ),
                            // style: AcnooTextStyle.kSubtitleText
                            //     .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
                            iconStyleData: IconStyleData(
                                icon: Icon(UniconsLine.angle_down)),
                            dropdownStyleData: DropdownStyleData(
                              maxHeight: 300.h,
                            ),
                            buttonStyleData: ButtonStyleData(width: 0),
                            items: List.generate(
                              controller.categoryList.length,
                              (index) {
                                final businessCategory =
                                    controller.categoryList[index];
                                return DropdownMenuItem(
                                  child: Text(businessCategory.name ?? ''),
                                  value: businessCategory.id,
                                );
                              },
                            ),
                            value: controller.selectedCategoryId.value,
                            onChanged: controller.selectedCategoryId,
                            validator: (value) {
                              if (value == null) {
                                return LangKeys.pleaseSelectBusinessCategory.tr;
                              }
                              return null;
                            },
                          ),
                          const Gap(20),

                          // Opening Balance
                          TextFormField(
                            controller:
                                controller.businessOpeningBalanceController,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            decoration: InputDecoration(
                              labelText: LangKeys.openingBalance.tr,
                              hintText: LangKeys.enterBalance.tr,
                            ),
                            inputFormatters: [
                              AcnooInputNumberFormatter.commaSeparator,
                            ],
                            onTap: () => AcnooUtils.clearIfZero(
                                controller.businessOpeningBalanceController),
                          ),
                          const Gap(24),

                          // Action Button
                          TextButton(
                            onPressed: () {
                              if (controller.formKey.currentState!.validate()) {
                                FocusScope.of(context).unfocus();
                                controller.handleSubmit(
                                  loadingWidget: AcnooLoadingWidget(),
                                );
                              }
                            },
                            style: AcnooButtonStyle.kPrimaryTextButton,
                            child: Text(LangKeys.continues.tr),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }
}
