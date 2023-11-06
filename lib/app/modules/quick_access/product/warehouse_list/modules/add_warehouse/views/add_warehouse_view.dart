import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/add_warehouse_controller.dart';

class AddWarehouseView extends StatelessWidget {
  const AddWarehouseView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddWarehouseController>(
      init: AddWarehouseController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(
                controller.isEditMode ? 'Edit Warehouse' : 'Add New Warehouse'),
          ),
          bottomNavigationBar: Container(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: AcnooAppColors.kWhite,
            child: TextButton(
              onPressed: () {
                if (controller.formKey.currentState!.validate()) {
                  FocusScope.of(context).unfocus();
                  !controller.isEditMode
                      ? controller.addWarehouse(
                          loadingWidget: Center(
                            child: LoadingAnimationWidget.inkDrop(
                              color: AcnooAppColors.kPrimary,
                              size: 50,
                            ),
                          ),
                        )
                      : controller.editWarehouse(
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
              child: Text(
                controller.isEditMode ? 'Update' : 'Save',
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
                        labelText: 'Name',
                        hintText: 'Enter name',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter warehouse name';
                        }
                        return null;
                      },
                    ),
                    RSizedBox.vertical(20),
                    TextFormField(
                      controller: controller.phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'Phone',
                        hintText: 'Enter phone number',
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
                        labelText: 'Email',
                        hintText: 'Enter email',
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
                        labelText: 'Address',
                        hintText: 'Enter address',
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
                        labelText: 'City',
                        hintText: 'Enter city',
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
                        labelText: 'Zip Code',
                        hintText: 'Enter zip code',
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
