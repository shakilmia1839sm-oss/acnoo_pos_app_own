part of '../views/add_new_product_new_view.dart';

class StockTab extends StatelessWidget {
  const StockTab({super.key, required this.controller});

  final AddNewProductController controller;

  @override
  Widget build(BuildContext context) {
    final _screenHP = 12.0;
    final _screenVP = 20.0;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: _screenHP,
        vertical: _screenVP,
      ),
      child: Column(
        children: [
          // Product Main & Free Quantity
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Quantity Field
              Expanded(
                child: TextFormField(
                  controller: controller.productQtyController,
                  keyboardType: TextInputType.number,
                  enabled: controller.selectedProductType.value ==
                      productModel.ProductType.Standard,
                  readOnly: (controller.serialNumbers.isNotEmpty ||
                          controller.freeSerialNumbers.isNotEmpty) ||
                      (controller.isEditMode && !controller.isInhouse),
                  decoration: InputDecoration(
                    labelText: controller.selectedProductType.value ==
                            productModel.ProductType.Variation
                        ? LangKeys.totalQuantity.tr
                        : LangKeys.quantities.tr,
                    hintText: 'EX: 10',

                    // Add Serial No.
                    suffixIcon: Visibility(
                      visible: controller.selectedProductType.value ==
                              productModel.ProductType.Standard &&
                          controller
                              .drawerSettings["item_stock"]!["serial_no"]!,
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
                    if (controller.serialNumbers.isNotEmpty ||
                        controller.freeSerialNumbers.isNotEmpty) {
                      _getSerialPopup(context, controller: controller);
                    }
                  },
                ).marginOnly(
                    right: (controller.drawerSettings["item_stock"]
                                ?["free_quantity"] ??
                            false)
                        ? 12
                        : 0),
              ),

              // Product Free Quantity
              Visibility(
                visible: controller.drawerSettings["item_stock"]
                        ?["free_quantity"] ??
                    false,
                child: Expanded(
                  child: TextFormField(
                    controller: controller.freeQtyController,
                    keyboardType: TextInputType.number,
                    enabled: controller.selectedProductType.value ==
                        productModel.ProductType.Standard,
                    readOnly: (controller.serialNumbers.isNotEmpty ||
                            controller.freeSerialNumbers.isNotEmpty) ||
                        (controller.isEditMode && !controller.isInhouse),
                    decoration: InputDecoration(
                      labelText: controller.selectedProductType.value ==
                              productModel.ProductType.Variation
                          ? LangKeys.totalFreeQuantity.tr
                          : LangKeys.freeQuantity.tr,
                      hintText: 'EX: 5',

                      // Add Serial No.
                      suffixIcon: Visibility(
                        visible: controller.selectedProductType.value ==
                                productModel.ProductType.Standard &&
                            (controller.drawerSettings["item_stock"]
                                    ?["serial_no"] ??
                                false),
                        child: IconButton(
                          onPressed: () {
                            if (controller.isEditMode &&
                                !controller.isInhouse) {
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
                      if (controller.serialNumbers.isNotEmpty ||
                          controller.freeSerialNumbers.isNotEmpty) {
                        _getSerialPopup(
                          context,
                          controller: controller,
                          isFree: true,
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ).marginOnly(bottom: 20),

          // Low Stock & Product Unit
          Visibility(
            visible:
                (controller.drawerSettings["item_stock"]!["low_quantity"]! &&
                        controller.selectedProductType.value ==
                            productModel.ProductType.Standard) ||
                    controller.drawerSettings["item_stock"]!["unit"]!,
            child: Row(
              children: [
                // Low Stock Quantity
                Visibility(
                  visible: controller
                          .drawerSettings["item_stock"]!["low_quantity"]! &&
                      // controller.drawerSettings["item_info"]!["warehouse"]! &&
                      controller.selectedProductType.value ==
                          productModel.ProductType.Standard,
                  child: Expanded(
                    child: TextFormField(
                      controller: controller.lowStockController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: LangKeys.lowStockQuantity.tr,
                        hintText: 'EX: 3',
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        AcnooInputNumberFormatter.commaSeparator,
                      ],
                      onTap: () =>
                          AcnooUtils.clearIfZero(controller.lowStockController),
                    ).marginOnly(
                      right: (controller.drawerSettings["item_stock"]
                                  ?["unit"] ??
                              false)
                          ? 12
                          : 0,
                    ),
                  ),
                ),

                // Product Unit
                Visibility(
                  visible: controller.drawerSettings["item_stock"]!["unit"]!,
                  child: Expanded(
                    child: ObxValue(
                      (selectedUnit) => DropdownButtonFormField2(
                        buttonStyleData: AcnooDropdownStyle.buttonStyle,
                        iconStyleData: AcnooDropdownStyle.iconStyle,
                        dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                        style: AcnooDropdownStyle.textStyle,
                        menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                        decoration: InputDecoration(
                          labelText: LangKeys.productUnit.tr,
                        ),
                        hint: Text(
                          LangKeys.selectUnit.tr,
                          style:
                              Theme.of(context).inputDecorationTheme.hintStyle,
                        ),
                        isExpanded: true,
                        value: selectedUnit.value,
                        items: [
                          // First Item
                          AcnooDropdownStyle.firstItem(
                            title: (controller.drawerSettings["item_stock"]
                                        ?["low_quantity"] ??
                                    false)
                                ? '#'
                                : LangKeys.selectUnit.tr,
                            actionTitle: '+${LangKeys.addNew.tr}',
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
                          ...List.generate(controller.unitRepo.units.length,
                              (index) {
                            final unit = controller.unitRepo.units[index];
                            return DropdownMenuItem(
                              child: Text(unit.name ?? 'N/A'),
                              value: unit.id,
                            );
                          })
                        ],
                        onChanged: (value) => controller.selectedUnit(value),
                      ),
                      controller.selectedUnit,
                    ),
                  ),
                )
              ],
            ).marginOnly(bottom: 20),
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
                  labelText: LangKeys.wareHouse.tr,
                ),
                hint: Text(
                  LangKeys.selectWareHouse.tr,
                  style: Theme.of(context).inputDecorationTheme.hintStyle,
                ),
                isExpanded: true,
                value: selectedWarehourse.value,
                items: [
                  // First Item
                  AcnooDropdownStyle.firstItem<int?>(
                    title: LangKeys.selectWareHouse.tr,
                    actionTitle: '+${LangKeys.addNew.tr}',
                    value: -1,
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

                  // In-house
                  DropdownMenuItem<int?>(
                    child: Text(LangKeys.inHouse.tr),
                    value: null,
                  ),

                  // Warehouse List
                  ...List.generate(
                    controller.warehouseRepo.warehouseList.length,
                    (index) {
                      final warehouse =
                          controller.warehouseRepo.warehouseList[index];

                      return DropdownMenuItem<int?>(
                        child: Text(warehouse.name ?? 'N/A'),
                        value: warehouse.id,
                      );
                    },
                  )
                ],
                onChanged: (value) => controller.selectedWarehouse(value),
              ).marginOnly(bottom: 20),
              controller.selectedWarehouse,
            ),
          ),

          // Manufacturing Date & Expiry Date
          Visibility(
            visible: controller
                    .drawerSettings["item_stock"]!["manufacturer_date"]! ||
                controller.drawerSettings["item_stock"]!["expire_date"]!,
            child: Row(
              children: [
                // Manufacturing Date
                Visibility(
                  visible: controller
                      .drawerSettings["item_stock"]!["manufacturer_date"]!,
                  child: Expanded(
                    child: TextFormField(
                      readOnly: true,
                      controller: controller.manufacturingDateController,
                      decoration: InputDecoration(
                        labelText: LangKeys.manufacturingDate.tr,
                        hintText: LangKeys.selectDate.tr,
                        suffixIcon: Icon(IconlyLight.calendar),
                        suffixIconConstraints: BoxConstraints.tightFor(
                          height: 56 / 2,
                          width: 24 * 1.5,
                        ),
                      ),
                      onTap: () async => await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now().subtract(
                          const Duration(days: 365),
                        ),
                        lastDate: DateTime(2035, 12, 31),
                      ).then(
                        (value) => value != null
                            ? controller.manufacturingDateController.text =
                                DateFormat('dd/MM/yyyy').format(value)
                            : null,
                      ),
                    ).marginOnly(
                        right: (controller.drawerSettings["item_stock"]![
                                    "expire_date"] ??
                                false)
                            ? 12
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
                        labelText: LangKeys.expireDate.tr,
                        hintText: LangKeys.selectDate.tr,
                        suffixIcon: Icon(IconlyLight.calendar),
                        suffixIconConstraints: BoxConstraints.tightFor(
                          height: 56 / 2,
                          width: 24 * 1.5,
                        ),
                      ),
                      onTap: () async => await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now().subtract(
                          const Duration(days: 365),
                        ),
                        lastDate: DateTime(2035, 12, 31),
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

          // Manufacturer
          Visibility(
            visible: controller.drawerSettings["item_stock"]!["manufacturer"]!,
            child: TextFormField(
              controller: controller.manufactureController,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                labelText: LangKeys.manufacturer.tr,
                hintText: LangKeys.enterManufacturer.tr,
              ),
            ).marginOnly(bottom: 20),
          ),

          //Description
          Visibility(
            visible: controller.drawerSettings["item_info"]!["description"]!,
            child: TextFormField(
              controller: controller.descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: LangKeys.description.tr,
                hintText: LangKeys.enterDescription.tr,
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
      barrierDismissible: false,
      builder: (popupContext) => PurchaseProductSerialNoPopup(
        productName: controller.productNameController.text,
        checkList:
            isFree ? controller.serialNumbers : controller.freeSerialNumbers,
        isFree: isFree,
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
      final isProductQtyNotEmpty =
          controller.productQtyController.text.isNotEmpty;
      final isFreeQtyNotEmpty = controller.freeQtyController.text.isNotEmpty;

      if (isFree) {
        if (controller.serialNumbers.isEmpty && isProductQtyNotEmpty) {
          controller.productQtyController.clear();
        }
        controller.freeQtyController.text = _slResult.addCommaSeparator;
      } else {
        if (controller.freeSerialNumbers.isEmpty && isFreeQtyNotEmpty) {
          controller.freeQtyController.clear();
        }
        controller.productQtyController.text = _slResult.addCommaSeparator;
      }
    }
  }

  void _showInhouseError(BuildContext context) {
    return showScaffoldToast(
      context: context,
      message: LangKeys.cannotUpdateWarehouseProductStock.tr,
    );
  }
}
