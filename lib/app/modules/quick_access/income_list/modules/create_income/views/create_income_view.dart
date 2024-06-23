import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/core/helpers/number_formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/create_income_controller.dart';

class CreateIncomeView extends StatelessWidget {
  const CreateIncomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateIncomeController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  controller.isEditMode ? 'Edit Income' : 'Create Income',
                ),
              ),
              bottomNavigationBar: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.fWidth(_size),
                  vertical: 16.fWidth(_size),
                ),
                color: AcnooAppColors.kWhite,
                child: TextButton(
                  onPressed: () async {
                    FocusManager.instance.primaryFocus?.unfocus();
                    if (controller.formKey.currentState!.validate()) {
                      if (controller.isEditMode) {
                        await controller.updateIncome();
                      } else {
                        await controller.createIncome();
                      }
                    }
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text(controller.isEditMode ? 'Update' : 'Save'),
                ),
              ),
              body: AcnooScaffoldContainer(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20.fWidth(_size)),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            // Date Field
                            Expanded(
                              child: TextFormField(
                                controller: controller.dateController,
                                readOnly: true,
                                decoration: InputDecoration(
                                  labelText: 'Date',
                                  hintText: 'Select Date',
                                ),
                                keyboardType: TextInputType.datetime,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Please select Date";
                                  }
                                  return null;
                                },
                                onTap: () async => await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime(2035),
                                ).then((value) {
                                  if (value != null) {
                                    controller.dateController.text =
                                        DateFormat("dd/MM/yyyy").format(value);
                                  }
                                }),
                              ),
                            ),
                            SizedBox(width: 8.fWidth(_size)),

                            // Time Field
                            Expanded(
                              child: TextFormField(
                                controller: controller.timeController,
                                readOnly: true,
                                keyboardType: TextInputType.datetime,
                                decoration: InputDecoration(
                                  labelText: 'Time',
                                  hintText: 'Select Time',
                                ),
                                onTap: () async => await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                ).then((value) {
                                  if (value != null) {
                                    controller.timeController.text =
                                        value.format(context);
                                  }
                                }),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.fHeight(_size)),

                        // Income title
                        TextFormField(
                          controller: controller.incomeTitleController,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: 'Income Title',
                            hintText: 'Enter income name',
                          ),
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter income name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.fHeight(_size)),

                        // Income Category
                        ObxValue(
                          (incomeCategories) => DropdownButtonFormField2<int?>(
                            style: AcnooDropdownStyle.textStyle,
                            iconStyleData: AcnooDropdownStyle.iconStyle,
                            buttonStyleData: AcnooDropdownStyle.buttonStyle,
                            dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                            menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                            decoration: InputDecoration(
                              labelText: 'Income Category',
                            ),
                            hint: Text('Select category'),
                            value: controller.incomeCategoryId,
                            items: [
                              // First Item
                              AcnooDropdownStyle.firstItem(
                                title: 'Select Category',
                                actionTitle: '+ Add New',
                                value: null,
                                enabled: false,
                                onTap: () async {
                                  controller.incomeCategoryId = null;
                                  await Get.offNamed(
                                    '/create-income-category',
                                    //Sending blank object to trigger !=null condition
                                    arguments: {},
                                  )?.then(
                                    (value) {
                                      controller.getCategory();
                                      controller.incomeCategoryId = value;
                                    },
                                  );
                                },
                              ),

                              ...incomeCategories.map<DropdownMenuItem<int?>>(
                                (category) => DropdownMenuItem(
                                  child: Text(category?.name ?? 'N/A'),
                                  value: category?.id,
                                ),
                              )
                            ],
                            onChanged: (value) {
                              controller.incomeCategoryId = value;
                              controller.update();
                            },
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (value) {
                              if (value == null) {
                                return 'Please select income category';
                              }
                              return null;
                            },
                          ),
                          controller.incomeCategories,
                        ),
                        SizedBox(height: 16.fHeight(_size)),

                        // Amount
                        TextFormField(
                          controller: controller.amountController,
                          decoration: InputDecoration(
                            labelText: 'Amount',
                            hintText: 'Ex. ${AcnooUtils.businessCurrency}150',
                          ),
                          // keyboardType: TextInputType.number,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          keyboardType: TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter an amount';
                            }
                            return null;
                          },
                          inputFormatters: [
                            AcnooInputNumberFormatter.commaSeparator,
                          ],
                        ),
                        SizedBox(height: 16.fHeight(_size)),

                        // Payment Method
                        DropdownButtonFormField2<String?>(
                          style: AcnooDropdownStyle.textStyle,
                          iconStyleData: AcnooDropdownStyle.iconStyle,
                          buttonStyleData: AcnooDropdownStyle.buttonStyle,
                          dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                          menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                          decoration: InputDecoration(
                            labelText: 'Payment Method',
                            hintText: 'Select payment method',
                          ),
                          value: controller.selectedPaymentType,
                          items: ['Credit', 'Cash']
                              .map<DropdownMenuItem<String?>>((v) =>
                                  DropdownMenuItem(child: Text(v), value: v))
                              .toList(),
                          onChanged: (value) {
                            controller.selectedPaymentType = value;
                            controller.update();
                          },
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) {
                            if (value == null) {
                              return 'Please select payment method';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.fHeight(_size)),

                        // Note
                        TextFormField(
                          controller: controller.noteController,
                          decoration: InputDecoration(
                            labelText: 'Note (Optional)',
                            hintText: 'Enter note',
                          ),
                          maxLines: 3,
                          keyboardType: TextInputType.text,
                        )
                      ],
                    ),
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
