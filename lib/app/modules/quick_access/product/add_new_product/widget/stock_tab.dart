part of '../views/add_new_product_new_view.dart';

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
          TextFormField(
            controller: controller.productQtyController,
            keyboardType: TextInputType.number,
            enabled: controller.selectedProductType.value ==
                productModel.ProductType.Standard,
            readOnly: controller.serialNumbers.isNotEmpty ||
                (controller.isEditMode && controller.isInhouse),
            decoration: InputDecoration(
              labelText: controller.selectedProductType.value ==
                      productModel.ProductType.Variation
                  ? 'Total Qty'
                  : 'Quantity*',
              hintText: 'Enter Quantity',

              // Add Serial No.
              suffixIcon: Visibility(
                visible: controller.selectedProductType.value ==
                        productModel.ProductType.Standard &&
                    controller.drawerSettings["item_stock"]!["serial_no"]!,
                child: IconButton(
                  onPressed: () {
                    if (controller.isEditMode && !controller.isInhouse) {
                      return _showInhouseError(context);
                    }

                    _getSerialPopup(context, controller: controller);
                    return;
                  },
                  icon: Icon(FeatherIcons.list),
                ),
              ),
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              AcnooInputNumberFormatter.commaSeparator,
            ],
            onTap: () {
              AcnooUtils.clearIfZero(controller.productQtyController);
              if (controller.isEditMode && !controller.isInhouse) {
                return _showInhouseError(context);
              }
              if (controller.serialNumbers.isNotEmpty) {
                _getSerialPopup(context, controller: controller);
              }
            },
          ).marginOnly(bottom: 20),

          // Product Free Quantity
          Visibility(
            visible: controller.drawerSettings["item_stock"]
                    ?["free_quantity"] ??
                false,
            child: TextFormField(
              controller: controller.freeQtyController,
              keyboardType: TextInputType.number,
              enabled: controller.selectedProductType.value ==
                  productModel.ProductType.Standard,
              readOnly: controller.serialNumbers.isNotEmpty ||
                  (controller.isEditMode && controller.isInhouse),
              decoration: InputDecoration(
                labelText: controller.selectedProductType.value ==
                        productModel.ProductType.Variation
                    ? 'Total Free Qty'
                    : 'Free Quantity',
                hintText: 'Enter Free Quantity',
                // Add Serial No.
                suffixIcon: Visibility(
                  visible: controller.selectedProductType.value ==
                          productModel.ProductType.Standard &&
                      (controller.drawerSettings["item_stock"]?["serial_no"] ??
                          false),
                  child: IconButton(
                    onPressed: () {
                      if (controller.isEditMode && !controller.isInhouse) {
                        return _showInhouseError(context);
                      }

                      _getSerialPopup(
                        context,
                        controller: controller,
                        isFree: true,
                      );
                      return;
                    },
                    icon: Icon(FeatherIcons.list),
                  ),
                ),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                AcnooInputNumberFormatter.commaSeparator,
              ],
              onTap: () {
                AcnooUtils.clearIfZero(controller.freeQtyController);

                if (controller.isEditMode && !controller.isInhouse) {
                  return _showInhouseError(context);
                }
                if (controller.serialNumbers.isNotEmpty) {
                  _getSerialPopup(
                    context,
                    controller: controller,
                    isFree: true,
                  );
                }
              },
            ).marginOnly(bottom: 20),
          ),

          // Product Unit
          Visibility(
            visible: controller.drawerSettings["item_stock"]!["unit"]!,
            child: ObxValue(
              (selectedUnit) => DropdownButtonFormField2(
                buttonStyleData: AcnooDropdownStyle.buttonStyle,
                iconStyleData: AcnooDropdownStyle.iconStyle,
                dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                style: AcnooDropdownStyle.textStyle,
                menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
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
                      child: Text(unit.name ?? 'N/A'),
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
            visible: controller.drawerSettings["item_info"]!["warehouse"]! &&
                controller.drawerSettings["item_info"]!["warehouse"]! &&
                !controller.isEditMode &&
                controller.selectedProductType.value ==
                    productModel.ProductType.Standard,
            child: ObxValue(
              (selectedWarehourse) => DropdownButtonFormField2(
                buttonStyleData: AcnooDropdownStyle.buttonStyle,
                iconStyleData: AcnooDropdownStyle.iconStyle,
                dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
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
                      controller.selectedWarehouse.value = null;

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
                      child: Text(warehouse.name ?? 'N/A'),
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
            visible:
                controller.drawerSettings["item_stock"]!["low_quantity"]! ||
                    controller.drawerSettings["item_stock"]!["expire_date"]!,
            child: Row(
              children: [
                // Low Stock Quantity
                Visibility(
                  visible: controller
                          .drawerSettings["item_stock"]!["low_quantity"]! &&
                      controller.drawerSettings["item_info"]!["warehouse"]! &&
                      controller.selectedProductType.value ==
                          productModel.ProductType.Standard,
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
                    ).marginOnly(
                        right: (controller.drawerSettings["item_stock"]
                                    ?["expire_date"] ??
                                false)
                            ? 16
                            : 0),
                  ),
                ),

                // Expiry Date
                Visibility(
                  visible:
                      controller.drawerSettings["item_stock"]!["expire_date"]!,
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
                    .drawerSettings["item_stock"]!["manufacturer"]! ||
                controller.drawerSettings["item_stock"]!["manufacturer_date"]!,
            child: Row(
              children: [
                // Manufacture Field
                Visibility(
                  visible:
                      controller.drawerSettings["item_stock"]!["manufacturer"]!,
                  child: Expanded(
                    child: TextFormField(
                      controller: controller.manufactureController,
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        labelText: 'Manufacturer',
                        hintText: 'Enter manufacture',
                      ),
                    ).marginOnly(
                      right: (controller.drawerSettings["item_stock"]
                                  ?["manufacturer_date"] ??
                              false)
                          ? 16
                          : 0,
                    ),
                  ),
                ),

                // Manufacturing Date
                Visibility(
                  visible: controller
                      .drawerSettings["item_stock"]!["manufacturer_date"]!,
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
            visible: controller.drawerSettings["item_info"]!["description"]!,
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
    bool isFree = false,
  }) async {
    var _slResult = await showDialog(
      context: context,
      builder: (popupContext) => PurchaseProductSerialNoPopup(
        productName: controller.productNameController.text,
        previousSerialNumbers:
            isFree ? controller.freeSerialNumbers : controller.serialNumbers,
        newlyAddedSerials:
            isFree ? controller.freeSerialNumbers : controller.serialNumbers,
        isEditMode: controller.isEditMode,
        onSave: (updatedSL) {
          if (isFree) {
            controller.freeSerialNumbers = updatedSL;
          } else {
            controller.serialNumbers = updatedSL;
          }
          controller.update();
        },
      ),
    );

    if (_slResult != null && _slResult is int) {
      if (isFree) {
        controller.freeQtyController.text = _slResult.addCommaSeparator;
      } else {
        controller.productQtyController.text = _slResult.addCommaSeparator;
      }
    }
  }

  void _showInhouseError(BuildContext context) {
    return showScaffoldToast(
      context: context,
      message: 'Cannot updated warehouse product stock',
    );
  }
}
