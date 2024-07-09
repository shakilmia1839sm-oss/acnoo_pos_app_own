import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_bank_account_controller.dart';

class AddBankAccountView extends StatelessWidget {
  const AddBankAccountView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetX<AddBankAccountController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? 'Edit Bank' : 'Add New Bank'),
        ),
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: _screenYPadding,
          ),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () {
              if (controller.formKey.currentState!.validate()) {
                if (controller.isEditMode) {
                  controller.handleEditBank(
                    bankID: controller.editBankValue!.id!,
                    statusWidget: SizedBox(),
                    loadingWidget: AcnooLoadingWidget(),
                  );
                } else {
                  controller.handleAddingBank(
                    statusWidget: SizedBox(),
                    loadingWidget: AcnooLoadingWidget(),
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
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  // Bank Account Type
                  ObxValue(
                    (selectedAccType) => DropdownButtonFormField2<String>(
                      style: AcnooDropdownStyle.textStyle,
                      iconStyleData: AcnooDropdownStyle.iconStyle,
                      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                      buttonStyleData: AcnooDropdownStyle.buttonStyle,
                      decoration: InputDecoration(
                        labelText: "Bank Account Type",
                        hintText: "Select Bank Account Type",
                      ),
                      validator: (value) {
                        if (value == null) {
                          return "Please Select Bank Account Type";
                        }
                        return null;
                      },
                      value: selectedAccType.value,
                      items: [
                        DropdownMenuItem<String>(
                            child: Text("Bank"), value: "Bank"),
                        DropdownMenuItem<String>(
                            child: Text("Mobile Banking"),
                            value: "Mobile Banking"),
                      ],
                      onChanged: (value) {
                        selectedAccType(value);

                        print(controller.accountType.value);
                      },
                    ).marginOnly(bottom: 20),
                    controller.accountType,
                  ),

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
                  ).marginOnly(bottom: 20),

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
                  ).marginOnly(bottom: 20),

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
                  ).marginOnly(bottom: 20),

                  //Branch Name
                  Visibility(
                    visible: controller.accountType.value == 'Bank',
                    child: TextFormField(
                      controller: controller.branchNameController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        labelText: "Branch Name",
                        hintText: "Enter Branch Name",
                      ),
                    ).marginOnly(bottom: 20),
                  ),

                  //Routing Number
                  Visibility(
                    visible: controller.accountType.value == 'Bank',
                    child: TextFormField(
                      controller: controller.routingNumberController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Routing/Swift Number",
                        hintText: "Enter swift number",
                      ),
                    ).marginOnly(bottom: 20),
                  ),

                  //Opening Balance
                  TextFormField(
                    controller: controller.openingBalanceController,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Opening Balance",
                      hintText: "Enter opening blance",
                    ),
                    onTap: () => AcnooUtils.clearIfZero(
                      controller.openingBalanceController,
                    ),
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
