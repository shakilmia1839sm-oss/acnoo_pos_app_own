import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../widgets/constants.dart';
import '../../../sales/add_items/widgets/serial_no_popup.dart';
import '../controllers/add_new_product_controller.dart';

class StockTab extends StatelessWidget {
  const StockTab({super.key, required this.controller});

  final AddNewProductController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        children: [
          // Product Quantity Field
          Visibility(
            visible:
                controller.drawerSettings['Items Stock']!['Quantity']!.value,
            child: TextFormField(
              controller: controller.productQtyController,
              keyboardType: TextInputType.number,
              // enabled: !controller.isEditMode,
              decoration: InputDecoration(
                labelText: 'Quantity*',
                hintText: 'Enter Quantity',

                // Add Serial No.
                suffixIcon: Visibility(
                  visible: controller
                      .drawerSettings['Items Stock']!['Serial No']!.value,
                  child: IconButton(
                    onPressed: () => _getSerialPopup(
                      context,
                      controller: controller,
                    ),
                    icon: Icon(FeatherIcons.list),
                  ),
                ),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                AcnooInputNumberFormatter.commaSeparator,
              ],
              onTap: () =>
                  AcnooUtils.clearIfZero(controller.productQtyController),
            ).marginOnly(bottom: 20),
          ),

          // Product Free Quantity
          Visibility(
            visible: controller
                .drawerSettings['Items Stock']!['Free Items Qty']!.value,
            child: TextFormField(
              controller: controller.freeQtyController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Free Quantity',
                hintText: 'Enter Free Quantity',
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                AcnooInputNumberFormatter.commaSeparator,
              ],
              onTap: () => AcnooUtils.clearIfZero(controller.freeQtyController),
            ).marginOnly(bottom: 20),
          ),

          // Product Unit
          Visibility(
            visible: controller
                .drawerSettings['Items Stock']!['Product Units']!.value,
            child: ObxValue(
              (selectedUnit) => DropdownButtonFormField2(
                buttonStyleData: AcnooDropdownStyle.buttonStyle,
                iconStyleData: AcnooDropdownStyle.iconStyle,
                dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                style: AcnooDropdownStyle.textStyle,
                decoration: InputDecoration(
                  labelText: 'Product Units',
                ),
                hint: Text('Select Unit'),
                isExpanded: true,
                value: selectedUnit.value,
                items: [
                  // First Item
                  AcnooDropdownStyle.firstItem(
                    title: 'Select Unit',
                    actionTitle: '+Add New',
                    onTap: () async {
                      controller.selectedUnit.value = null;

                      await Get.offNamed(
                        '/unit-list',
                        //Sending blank object to trigger !=null condition on UnitListView
                        arguments: {},
                      )?.then(
                        (value) {
                          value != null ? selectedUnit(value) : null;
                          controller.update();
                        },
                      );
                    },
                  ),

                  // Unit List
                  ...List.generate(controller.unitRepo.units.length, (index) {
                    final unit = controller.unitRepo.units[index];
                    return DropdownMenuItem(
                      child: Text(unit.name),
                      value: unit.id,
                    );
                  })
                ],
                onChanged: (value) => controller.selectedUnit(value),
              ).marginOnly(bottom: 20),
              controller.selectedUnit,
            ),
          ),

          // Warehouse Dropdown
          Visibility(
            visible:
                controller.drawerSettings['Items Stock']!['Warehouse']!.value,
            child: ObxValue(
              (selectedWarehourse) => DropdownButtonFormField2(
                buttonStyleData: AcnooDropdownStyle.buttonStyle,
                iconStyleData: AcnooDropdownStyle.iconStyle,
                dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                style: AcnooDropdownStyle.textStyle,
                decoration: InputDecoration(
                  labelText: 'Warehouse',
                ),
                hint: Text('Select Warehouse'),
                isExpanded: true,
                value: selectedWarehourse.value,
                items: [
                  // First Item
                  AcnooDropdownStyle.firstItem(
                    title: 'Select Warehouse',
                    actionTitle: '+Add New',
                    onTap: () async {
                      controller.selectedUnit.value = null;

                      await Get.offNamed(
                        '/warehouse-list',
                        //Sending blank object to trigger !=null condition on WarehouseListView
                        arguments: {},
                      )?.then(
                        (value) {
                          value != null ? selectedWarehourse(value) : null;
                          controller.update();
                        },
                      );
                    },
                  ),

                  // Warehouse List
                  ...List.generate(
                      controller.warehouseRepo.warehouseList.length, (index) {
                    final warehouse =
                        controller.warehouseRepo.warehouseList[index];

                    return DropdownMenuItem(
                      child: Text(warehouse.name),
                      value: warehouse.id,
                    );
                  })
                ],
                onChanged: (value) => controller.selectedWarehouse(value),
              ).marginOnly(bottom: 20),
              controller.selectedWarehouse,
            ),
          ),

          // Low Stock QTY & Expiry Date
          Visibility(
            visible: controller
                    .drawerSettings['Items Stock']!['Low Stock QTY']!.value ||
                controller.drawerSettings['Items Stock']!['Expire Date']!.value,
            child: Row(
              children: [
                // Low Stock Quantity
                Visibility(
                  visible: controller
                      .drawerSettings['Items Stock']!['Low Stock QTY']!.value,
                  child: Expanded(
                    child: TextFormField(
                      controller: controller.lowStockController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Low Stock Qty',
                        hintText: 'Enter Qty',
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        AcnooInputNumberFormatter.commaSeparator,
                      ],
                      onTap: () =>
                          AcnooUtils.clearIfZero(controller.lowStockController),
                    ),
                  ),
                ),

                // Middle Gap
                Visibility(
                  visible: controller
                          .drawerSettings['Items Stock']!['Low Stock QTY']!
                          .value &&
                      controller
                          .drawerSettings['Items Stock']!['Expire Date']!.value,
                  child: const Gap(16),
                ),

                // Expiry Date
                Visibility(
                  visible: controller
                      .drawerSettings['Items Stock']!['Expire Date']!.value,
                  child: Expanded(
                    child: TextFormField(
                      readOnly: true,
                      controller: controller.expireDateController,
                      decoration: InputDecoration(
                        labelText: 'Expire Date',
                        hintText: 'Select Date',
                        // suffixIcon: Icon(IconlyLight.calendar),
                      ),
                      onTap: () async => await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now().subtract(Duration(days: 365)),
                        lastDate: DateTime(2030),
                      ).then(
                        (value) => value != null
                            ? controller.expireDateController.text =
                                DateFormat('dd/MM/yyyy').format(value)
                            : null,
                      ),
                    ),
                  ),
                )
              ],
            ).marginOnly(bottom: 20),
          ),

          // Manufacturer & Manufacturing Date
          Visibility(
            visible: controller
                    .drawerSettings['Items Stock']!['Manufacture']!.value ||
                controller.drawerSettings['Items Stock']!['Manufacturing Date']!
                    .value,
            child: Row(
              children: [
                // Manufacture Field
                Visibility(
                  visible: controller
                      .drawerSettings['Items Stock']!['Manufacture']!.value,
                  child: Expanded(
                    child: TextFormField(
                      controller: controller.manufactureController,
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        labelText: 'Manufacturer',
                        hintText: 'Enter manufacture',
                      ),
                    ),
                  ),
                ),

                // Middle Gap
                Visibility(
                  visible: controller
                          .drawerSettings['Items Stock']!['Manufacture']!
                          .value &&
                      controller
                          .drawerSettings['Items Stock']!['Manufacturing Date']!
                          .value,
                  child: const Gap(16),
                ),

                // Manufacturing Date
                Visibility(
                  visible: controller
                      .drawerSettings['Items Stock']!['Manufacturing Date']!
                      .value,
                  child: Expanded(
                    child: TextFormField(
                      readOnly: true,
                      controller: controller.manufacturingDateController,
                      decoration: InputDecoration(
                        labelText: 'Manufacturing Date',
                        hintText: 'Select Date',
                        // suffixIcon: Icon(IconlyLight.calendar),
                      ),
                      onTap: () async => await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now().subtract(Duration(days: 365)),
                        lastDate: DateTime(2030),
                      ).then(
                        (value) => value != null
                            ? controller.manufacturingDateController.text =
                                DateFormat('dd/MM/yyyy').format(value)
                            : null,
                      ),
                    ),
                  ),
                )
              ],
            ).marginOnly(bottom: 20),
          ),

          //Description
          Visibility(
            visible: controller
                .drawerSettings['Items Section']!['Description']!.value,
            child: TextFormField(
              controller: controller.descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: 'Enter description',
              ),
            ),
          )
        ],
      ),
    );
  }

  Future<void> _getSerialPopup(
    BuildContext context, {
    required AddNewProductController controller,
  }) async {
    var _slResult = await showDialog(
      context: context,
      builder: (popupContext) => PurchaseProductSerialNoPopup(
        productName: controller.productNameController.text,
        previousSerialNumbers: controller.serialNumbers,
        newlyAddedSerials: controller.serialNumbers,
        isEditMode: controller.isEditMode,
        onSave: (updatedSL) {
          controller.serialNumbers = updatedSL;
          controller.update();
        },
      ),
    );

    if (_slResult != null && _slResult is int) {
      controller.productQtyController.text = _slResult.toString();
    }
  }
}
