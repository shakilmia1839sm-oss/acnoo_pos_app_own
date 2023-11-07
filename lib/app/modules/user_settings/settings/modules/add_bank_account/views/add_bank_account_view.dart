import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/add_bank_account_controller.dart';

class AddBankAccountView extends StatelessWidget {
  const AddBankAccountView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddBankAccountController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? 'Edit Bank' : 'Add New Bank'),
        ),
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () {
              if (controller.formKey.currentState!.validate()) {
                if (controller.isEditMode) {
                  controller.handleEditBank(
                    bankID: controller.editBankValue!.id,
                    statusWidget: SizedBox(),
                    loadingWidget: Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: AcnooAppColors.kPrimary,
                        size: 50,
                      ),
                    ),
                  );
                } else {
                  controller.handleAddingBank(
                    statusWidget: SizedBox(),
                    loadingWidget: Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: AcnooAppColors.kPrimary,
                        size: 50,
                      ),
                    ),
                  );
                }
              }
            },
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text("Save"),
          ),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  //Account Holder's Name
                  TextFormField(
                    controller: controller.accountHolderNameController,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: "Account Holder Name",
                      hintText: "Enter account holder name",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Account Holder Name";
                      }
                      return null;
                    },
                  ),
                  Gap(20),

                  //Bank Name
                  TextFormField(
                    controller: controller.bankNameController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: "Bank Name",
                      hintText: "Enter Bank Name",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Bank Name";
                      }
                      return null;
                    },
                  ),
                  Gap(20),

                  //Account Number
                  TextFormField(
                    controller: controller.accountNumberController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Account Number",
                      hintText: "Enter Account Number",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Account Number";
                      }
                      return null;
                    },
                  ),
                  Gap(20),

                  //Branch Name
                  TextFormField(
                    controller: controller.branchNameController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      labelText: "Branch Name",
                      hintText: "Enter Branch Name",
                    ),
                  ),
                  Gap(20),

                  //Routing Number
                  TextFormField(
                    controller: controller.routingNumberController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: "Routing/Swift Number",
                      hintText: "Enter swift number",
                    ),
                  ),
                  Gap(20),

                  //Opening Balance
                  TextFormField(
                    controller: controller.openingBalanceController,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Opening Balance",
                      hintText: "Enter opening blance",
                    ),
                  ),
                  Gap(20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
