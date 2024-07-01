import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../controllers/add_warehouse_controller.dart';

class AddWarehouseView extends StatelessWidget {
  const AddWarehouseView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddWarehouseController>(
      init: AddWarehouseController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(
                controller.isEditMode ? LangKeys.editWarehouse.tr : LangKeys.addNewWarehouse.tr),
          ),
          bottomNavigationBar: Container(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: AcnooAppColors.kWhite,
            child: TextButton(
              onPressed: () {
                if (controller.formKey.currentState!.validate()) {
                  FocusScope.of(context).unfocus();
                  !controller.isEditMode
                      ? controller.addWarehouse()
                      : controller.editWarehouse();
                }
              },
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text(
                controller.isEditMode ? LangKeys.update.tr : LangKeys.save.tr,
              ),
            ),
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: REdgeInsets.all(20),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: controller.nameController,
                      decoration: InputDecoration(
                        labelText: LangKeys.name.tr,
                        hintText: LangKeys.enterName.tr,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.pleaseEnterWarehouseName.tr;
                        }
                        return null;
                      },
                    ),
                    RSizedBox.vertical(20),
                    TextFormField(
                      controller: controller.phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: LangKeys.phone.tr,
                        hintText: LangKeys.enterPhoneNumber.tr,
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter phone number';
                      //   }
                      //   return null;
                      // },
                    ),
                    RSizedBox.vertical(20),
                    TextFormField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: LangKeys.email.tr,
                        hintText: LangKeys.enterEmail.tr,
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter email';
                      //   }
                      //   return null;
                      // },
                    ),
                    RSizedBox.vertical(20),
                    TextFormField(
                      controller: controller.addressController,
                      keyboardType: TextInputType.streetAddress,
                      decoration: InputDecoration(
                        labelText: LangKeys.address.tr,
                        hintText: LangKeys.enterAddress.tr,
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter address';
                      //   }
                      //   return null;
                      // },
                    ),
                    RSizedBox.vertical(20),
                    TextFormField(
                      controller: controller.cityController,
                      decoration: InputDecoration(
                        labelText: LangKeys.city.tr,
                        hintText: LangKeys.enterCity.tr,
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter city';
                      //   }
                      //   return null;
                      // },
                    ),
                    RSizedBox.vertical(20),
                    TextFormField(
                      controller: controller.zipCodeController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: LangKeys.zipCode.tr,
                        hintText: LangKeys.enterZipCode.tr,
                      ),
                      // validator: (value) {
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter zip code';
                      //   }
                      //   return null;
                      // },
                    ),
                    RSizedBox.vertical(20),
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
