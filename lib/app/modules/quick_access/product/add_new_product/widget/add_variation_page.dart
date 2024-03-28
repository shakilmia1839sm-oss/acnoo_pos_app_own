part of '../views/add_new_product_new_view.dart';

class __AddVariationPage extends StatefulWidget {
  const __AddVariationPage({
    super.key,
    required this.previousList,
    //------------------Visibility Props------------------//
    this.hasColor = true,
    this.hasSize = true,
    this.hasWeight = true,
    this.hasCapacity = true,
    this.hasType = true,
    this.hasSerialNo = true,
    this.hasFreeQty = true,
    this.hasLowQty = true,
    //------------------Visibility Props------------------//
    //------------------Fields Repos------------------//
    required this.controller,
    //------------------Fields Repos------------------//

    this.variation,
    required this.onSave,
  });
  //------------------Visibility Props------------------//
  final bool hasColor;
  final bool hasSize;
  final bool hasWeight;
  final bool hasCapacity;
  final bool hasType;
  final bool hasSerialNo;
  final bool hasFreeQty;
  final bool hasLowQty;
  //------------------Visibility Props------------------//
  //------------------Fields Repos------------------//
  final AddNewProductController controller;
  //------------------Fields Repos------------------//

  final productModel.CustomVariation? variation;

  final List<productModel.CustomVariation?> previousList;

  // For Validation Only
  final void Function(productModel.CustomVariation? newVariation) onSave;

  @override
  State<__AddVariationPage> createState() => __AddVariationPageState();
}

class __AddVariationPageState extends State<__AddVariationPage> {
  colorModel.ProductColor? selectedColor;
  sizeModel.ProductSize? selectedSize;
  weightModel.Weight? selectedWeight;
  capacityModel.Capacity? selectedCapacity;
  typeModel.Types? selectedType;
  List<String> mainQtySerial = [];
  List<String> freeQtySerial = [];
  warehouseModel.Warehouse? selectedWarehouse;

  late final _qtyController = TextEditingController();
  late final _freeQtyController = TextEditingController();
  late final _lowQtyController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  //------------------Pricing Controllers------------------//
  late final _purchasePriceController = TextEditingController();
  late final _salesPriceController = TextEditingController();
  late final _dealerPriceController = TextEditingController();
  late final _wholeSalePriceController = TextEditingController();
  late final _discountController = TextEditingController();
  String? _selectedDiscountType = 'Fixed';
  //------------------Pricing Controllers------------------//

  String? _handleVariationValidation(
    productModel.CustomVariation currentVariation,
  ) {
    bool _alreadyAdded = widget.previousList.any((element) {
      return (element?.color?.id == currentVariation.color?.id &&
              element?.size?.id == currentVariation.size?.id &&
              element?.weight?.id == currentVariation.weight?.id &&
              element?.capacity?.id == currentVariation.capacity?.id &&
              element?.type?.id == currentVariation.type?.id) &&
          (element!.id != widget.variation!.id);
    });

    if (_alreadyAdded) {
      return 'Duplicate Found!. This variaton is already added to the list';
    }

    return null;
  }

  bool _isEditMode = false;
  bool _isInHouse = false;

  void _checkIfEditMode(bool mode) {
    if (!mode) return;

    _isInHouse = widget.variation?.warehouse == null;
    selectedColor = widget.variation?.color;
    selectedSize = widget.variation?.size;
    selectedWeight = widget.variation?.weight;
    selectedCapacity = widget.variation?.capacity;
    selectedType = widget.variation?.type;
    mainQtySerial = widget.variation?.serialNo ?? [];
    freeQtySerial = widget.variation?.freeSerialNo ?? [];
    selectedWarehouse = widget.variation?.warehouse;
    _qtyController.text = widget.variation?.quantity?.addCommaSeparator ?? '';
    _freeQtyController.text =
        widget.variation?.freeQuantity?.addCommaSeparator ?? '';
    _lowQtyController.text =
        widget.variation?.lowQuantity?.addCommaSeparator ?? '';

    // Pricing Fields
    _purchasePriceController.text =
        widget.variation?.purchasePrice?.addCommaSeparator ?? '';
    _salesPriceController.text =
        widget.variation?.salePrice?.addCommaSeparator ?? '';
    _dealerPriceController.text =
        widget.variation?.dealerPrice?.addCommaSeparator ?? '';
    _wholeSalePriceController.text =
        widget.variation?.wholesalePrice?.addCommaSeparator ?? '';
    _discountController.text =
        widget.variation?.discount?.addCommaSeparator ?? '';
    _selectedDiscountType = widget.variation?.discountType;
  }

  late final _controller = widget.controller;

  Future<void> _initRepos() async {
    try {
      await _controller.productColorRepo.getColorList();
      await _controller.productSizeRepo.getSizeList();
      await _controller.productWeightRepo.getWeightList();
      await _controller.productCapacityRepo.getCapacityList();
      await _controller.productTypeRepo.getTypeList();
      await _controller.warehouseRepo.getWarehouseList();
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    if (mounted) {
      _initRepos().then((value) => setState(() {}));
      _isEditMode = widget.variation != null;
      _checkIfEditMode(_isEditMode);
    }
    super.initState();
  }

  @override
  void dispose() {
    if (!mounted) return;
    _qtyController.dispose();
    _purchasePriceController.dispose();
    _salesPriceController.dispose();
    _dealerPriceController.dispose();
    _wholeSalePriceController.dispose();
    _discountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Scaffold(
            appBar: AppBar(
              title: Text(_isEditMode ? 'Edit Variation' : 'Add Variation'),
            ),

            // Action Button
            bottomNavigationBar: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              color: AcnooAppColors.kWhite,
              child: TextButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

                  int _qty =
                      (int.tryParse(_qtyController.text.removeComma) ?? 0);
                  int _freeQty =
                      (int.tryParse(_freeQtyController.text.removeComma) ?? 0);
                  int _lowQty =
                      (int.tryParse(_lowQtyController.text.removeComma) ?? 0);

                  var _newVariation = productModel.CustomVariation(
                    id: _isEditMode
                        ? widget.variation?.id
                        : (widget.previousList.length + 1),
                    color: selectedColor,
                    size: selectedSize,
                    weight: selectedWeight,
                    capacity: selectedCapacity,
                    type: selectedType,
                    serialNo: mainQtySerial,
                    freeSerialNo: freeQtySerial,
                    warehouse: selectedWarehouse,
                    quantity: _qty,
                    freeQuantity: _freeQty,
                    lowQuantity: _lowQty,
                    purchasePrice:
                        num.tryParse(_purchasePriceController.text.removeComma),
                    salePrice:
                        num.tryParse(_salesPriceController.text.removeComma),
                    wholesalePrice: num.tryParse(
                        _wholeSalePriceController.text.removeComma),
                    dealerPrice:
                        num.tryParse(_dealerPriceController.text.removeComma),
                    discount:
                        num.tryParse(_discountController.text.removeComma),
                    discountType: _selectedDiscountType,
                  );

                  var _status = _handleVariationValidation(_newVariation);

                  if (_status != null) {
                    Get.rawSnackbar(
                      messageText: Text(
                        _status,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AcnooAppColors.kWhite,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      animationDuration: const Duration(milliseconds: 350),
                      duration: const Duration(milliseconds: 2500),
                      backgroundColor: AcnooAppColors.kPrimary,
                    );
                    return;
                  }

                  widget.onSave.call(_newVariation);
                  Navigator.pop(context);
                },
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('Save'),
              ),
            ),

            body: AcnooScaffoldContainer(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 24, 0, 20),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Variation Fields
                      Wrap(
                        runAlignment: WrapAlignment.start,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        children: [
                          // Color Dropdown
                          widget.hasColor
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: DropdownButtonFormField2<
                                      colorModel.ProductColor?>(
                                    decoration:
                                        InputDecoration(labelText: 'Color'),
                                    hint: Text('Select Color'),
                                    isExpanded: true,
                                    style: AcnooDropdownStyle.textStyle,
                                    iconStyleData: AcnooDropdownStyle.iconStyle,
                                    buttonStyleData:
                                        AcnooDropdownStyle.buttonStyle,
                                    dropdownStyleData:
                                        AcnooDropdownStyle.dropdownStyle,
                                    menuItemStyleData:
                                        AcnooDropdownStyle.menuItemStyle,
                                    value: selectedColor,
                                    items: [
                                      // First Item
                                      AcnooDropdownStyle.firstItem(
                                        title: '#',
                                        actionTitle: '+ Add New',
                                        value: null,
                                        onTap: () async {
                                          selectedColor = null;
                                          await Get.offNamed(
                                            '/product-color-list',
                                            //Sending blank object to trigger !=null condition on CategoryListView
                                            arguments: {},
                                          )?.then((value) {
                                            if (value != null &&
                                                value is int?) {
                                              var _color = _controller
                                                  .productColorRepo.productColor
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == value,
                                              );
                                              selectedColor = _color;
                                            }
                                            setState(() {});
                                          });
                                        },
                                      ),

                                      // Colors List
                                      ..._controller
                                          .productColorRepo.productColor
                                          .map(
                                        (color) => DropdownMenuItem(
                                          key: Key(color.id.toString()),
                                          child: Text(color.name ?? 'N/A'),
                                          value: color,
                                        ),
                                      ),
                                    ],
                                    onChanged: (value) => setState(
                                      () => selectedColor = value,
                                    ),
                                  ),
                                ).marginOnly(
                                  right: widget.hasSize ||
                                          widget.hasWeight ||
                                          widget.hasCapacity ||
                                          widget.hasType
                                      ? _size.width * 0.024
                                      : 0,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Size Dropodown
                          widget.hasSize
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: DropdownButtonFormField2<
                                      sizeModel.ProductSize?>(
                                    decoration:
                                        InputDecoration(labelText: 'Size'),
                                    hint: Text('Select Size'),
                                    isExpanded: true,
                                    style: AcnooDropdownStyle.textStyle,
                                    iconStyleData: AcnooDropdownStyle.iconStyle,
                                    buttonStyleData:
                                        AcnooDropdownStyle.buttonStyle,
                                    dropdownStyleData:
                                        AcnooDropdownStyle.dropdownStyle,
                                    menuItemStyleData:
                                        AcnooDropdownStyle.menuItemStyle,
                                    value: selectedSize,
                                    items: [
                                      // First Item
                                      AcnooDropdownStyle.firstItem(
                                        title: '#',
                                        actionTitle: '+ Add New',
                                        value: null,
                                        onTap: () async {
                                          selectedSize = null;
                                          await Get.offNamed(
                                            '/product-size-list',
                                            //Sending blank object to trigger !=null condition on CategoryListView
                                            arguments: {},
                                          )?.then((value) {
                                            if (value != null &&
                                                value is int?) {
                                              var _pSize = _controller
                                                  .productSizeRepo.productSizes
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == value,
                                              );
                                              selectedSize = _pSize;
                                            }
                                            setState(() {});
                                          });
                                        },
                                      ),

                                      // Size List
                                      ..._controller
                                          .productSizeRepo.productSizes
                                          .map(
                                        (pSize) => DropdownMenuItem(
                                          key: Key(pSize.id.toString()),
                                          child: Text(pSize.name ?? 'N/A'),
                                          value: pSize,
                                        ),
                                      )
                                    ],
                                    onChanged: (value) => setState(
                                      () => selectedSize = value,
                                    ),
                                  ),
                                ).marginOnly(
                                  right: widget.hasWeight ||
                                          widget.hasCapacity ||
                                          widget.hasType
                                      ? _size.width * 0.024
                                      : 0,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Weight Dropdown
                          widget.hasWeight
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: DropdownButtonFormField2<
                                      weightModel.Weight?>(
                                    decoration:
                                        InputDecoration(labelText: 'Weight'),
                                    hint: Text('Select Weight'),
                                    isExpanded: true,
                                    style: AcnooDropdownStyle.textStyle,
                                    iconStyleData: AcnooDropdownStyle.iconStyle,
                                    buttonStyleData:
                                        AcnooDropdownStyle.buttonStyle,
                                    dropdownStyleData:
                                        AcnooDropdownStyle.dropdownStyle,
                                    menuItemStyleData:
                                        AcnooDropdownStyle.menuItemStyle,
                                    value: selectedWeight,
                                    items: [
                                      // First Item
                                      AcnooDropdownStyle.firstItem(
                                        title: '#',
                                        actionTitle: '+ Add New',
                                        value: null,
                                        onTap: () async {
                                          selectedWeight = null;
                                          await Get.offNamed(
                                            '/product-weight-list',
                                            //Sending blank object to trigger !=null condition on CategoryListView
                                            arguments: {},
                                          )?.then((value) {
                                            if (value != null &&
                                                value is int?) {
                                              var _weight = _controller
                                                  .productWeightRepo
                                                  .productWeights
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == value,
                                              );
                                              selectedWeight = _weight;
                                            }
                                            setState(() {});
                                          });
                                        },
                                      ),

                                      // Weight List
                                      ..._controller
                                          .productWeightRepo.productWeights
                                          .map(
                                        (pWeight) => DropdownMenuItem(
                                          key: Key(pWeight.id.toString()),
                                          child: Text(pWeight.name ?? 'N/A'),
                                          value: pWeight,
                                        ),
                                      )
                                    ],
                                    onChanged: (value) => setState(
                                      () => selectedWeight = value,
                                    ),
                                  ),
                                ).marginOnly(
                                  right: _size.width * 0.024,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Capacity Dropdown
                          widget.hasCapacity
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: DropdownButtonFormField2<
                                      capacityModel.Capacity?>(
                                    decoration:
                                        InputDecoration(labelText: 'Capacity'),
                                    hint: Text('Select Capacity'),
                                    isExpanded: true,
                                    style: AcnooDropdownStyle.textStyle,
                                    iconStyleData: AcnooDropdownStyle.iconStyle,
                                    buttonStyleData:
                                        AcnooDropdownStyle.buttonStyle,
                                    dropdownStyleData:
                                        AcnooDropdownStyle.dropdownStyle,
                                    menuItemStyleData:
                                        AcnooDropdownStyle.menuItemStyle,
                                    value: selectedCapacity,
                                    items: [
                                      // First Item
                                      AcnooDropdownStyle.firstItem(
                                        title: '#',
                                        actionTitle: '+ Add New',
                                        value: null,
                                        onTap: () async {
                                          selectedCapacity = null;
                                          await Get.offNamed(
                                            '/product-capacity-list',
                                            //Sending blank object to trigger !=null condition on CategoryListView
                                            arguments: {},
                                          )?.then((value) {
                                            if (value != null &&
                                                value is int?) {
                                              var _pCapacity = _controller
                                                  .productCapacityRepo
                                                  .productCapacitys
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == value,
                                              );
                                              selectedCapacity = _pCapacity;
                                            }
                                            setState(() {});
                                          });
                                        },
                                      ),

                                      // Capacity List
                                      ..._controller
                                          .productCapacityRepo.productCapacitys
                                          .map(
                                        (pCapacity) => DropdownMenuItem(
                                          key: Key(pCapacity.id.toString()),
                                          child: Text(pCapacity.name ?? 'N/A'),
                                          value: pCapacity,
                                        ),
                                      )
                                    ],
                                    onChanged: (value) => setState(
                                      () => selectedCapacity = value,
                                    ),
                                  ),
                                ).marginOnly(
                                  right: _size.width * 0.024,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Types Dropdown
                          widget.hasType
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: DropdownButtonFormField2<
                                      typeModel.Types?>(
                                    decoration:
                                        InputDecoration(labelText: 'Type'),
                                    hint: Text('Select Type'),
                                    isExpanded: true,
                                    style: AcnooDropdownStyle.textStyle,
                                    iconStyleData: AcnooDropdownStyle.iconStyle,
                                    buttonStyleData:
                                        AcnooDropdownStyle.buttonStyle,
                                    dropdownStyleData:
                                        AcnooDropdownStyle.dropdownStyle,
                                    menuItemStyleData:
                                        AcnooDropdownStyle.menuItemStyle,
                                    value: selectedType,
                                    items: [
                                      // First Item
                                      AcnooDropdownStyle.firstItem(
                                        title: '#',
                                        actionTitle: '+ Add New',
                                        value: null,
                                        onTap: () async {
                                          selectedType = null;
                                          await Get.offNamed(
                                            '/product-type-list',
                                            //Sending blank object to trigger !=null condition on CategoryListView
                                            arguments: {},
                                          )?.then((value) {
                                            if (value != null &&
                                                value is int?) {
                                              var _pType = _controller
                                                  .productTypeRepo.productTypes
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == value,
                                              );
                                              selectedType = _pType;
                                            }
                                            setState(() {});
                                          });
                                        },
                                      ),

                                      // Capacity List
                                      ..._controller
                                          .productTypeRepo.productTypes
                                          .map(
                                        (pType) => DropdownMenuItem(
                                          key: Key(pType.id.toString()),
                                          child: Text(pType.name ?? 'N/A'),
                                          value: pType,
                                        ),
                                      )
                                    ],
                                    onChanged: (value) => setState(
                                      () => selectedType = value,
                                    ),
                                  ),
                                ).marginOnly(
                                  right: _size.width * 0.024,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Qty & Serial No.
                          SizedBox(
                            width: (_size.width / 2) - (_size.width * 0.056),
                            child: TextFormField(
                              controller: _qtyController,
                              readOnly: mainQtySerial.isNotEmpty,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Qty',
                                hintText: 'EX: 5',
                                suffixIcon: !widget.hasSerialNo
                                    ? null
                                    : IconButton(
                                        onPressed: () {
                                          if (_isEditMode && !_isInHouse) {
                                            return _showInhouseError(context);
                                          }

                                          _getSerialNoPopup(context);
                                          return;
                                        },
                                        icon: Icon(FeatherIcons.list),
                                      ),
                              ),
                              onTap: () {
                                AcnooUtils.clearIfZero(_qtyController);
                                if (_isEditMode && !_isInHouse) {
                                  return _showInhouseError(context);
                                }
                                if (mainQtySerial.isNotEmpty) {
                                  _getSerialNoPopup(context);
                                }
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Quantity cannot be empty';
                                }
                                return null;
                              },
                              inputFormatters: [
                                AcnooInputNumberFormatter.commaSeparator,
                              ],
                            ),
                          ).marginOnly(
                            right: _size.width * 0.024,
                            bottom: _size.height * 0.020,
                          ),

                          // Free Quantity
                          widget.hasFreeQty
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: TextFormField(
                                    controller: _freeQtyController,
                                    readOnly: mainQtySerial.isNotEmpty,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Free Qty',
                                      hintText: 'Ex: 10',
                                      suffixIcon: !widget.hasSerialNo
                                          ? null
                                          : IconButton(
                                              onPressed: () {
                                                if (_isEditMode &&
                                                    !_isInHouse) {
                                                  return _showInhouseError(
                                                      context);
                                                }
                                                _getSerialNoPopup(
                                                  context,
                                                  isFree: true,
                                                );

                                                return;
                                              },
                                              icon: Icon(FeatherIcons.list),
                                              visualDensity: VisualDensity(
                                                horizontal: -4,
                                                vertical: -4,
                                              ),
                                            ),
                                    ),
                                    onTap: () {
                                      AcnooUtils.clearIfZero(
                                        _freeQtyController,
                                      );
                                      if (_isEditMode && !_isInHouse) {
                                        return _showInhouseError(context);
                                      }
                                      if (mainQtySerial.isNotEmpty) {
                                        _getSerialNoPopup(
                                          context,
                                          isFree: true,
                                        );
                                      }
                                    },
                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                  ),
                                ).marginOnly(
                                  right: _size.width * 0.024,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Low Stock Quantity
                          widget.hasLowQty
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: TextFormField(
                                    controller: _lowQtyController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Low Qty',
                                      hintText: 'Ex: 5',
                                    ),
                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    onTap: () => AcnooUtils.clearIfZero(
                                      _lowQtyController,
                                    ),
                                  ),
                                ).marginOnly(
                                  right: _size.width * 0.024,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Warehouse
                          Visibility(
                            visible: !_isEditMode,
                            child: DropdownButtonFormField2<
                                warehouseModel.Warehouse?>(
                              decoration:
                                  InputDecoration(labelText: 'Warehouse'),
                              hint: Text('Select Warehouse'),
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              value: selectedWarehouse,
                              items: [
                                // First Item
                                AcnooDropdownStyle.firstItem(
                                  title: '#',
                                  actionTitle: '+ Add New',
                                  value: null,
                                  onTap: () async {
                                    selectedWarehouse = null;
                                    await Get.offNamed(
                                      '/warehouse-list',
                                      //Sending blank object to trigger !=null condition on CategoryListView
                                      arguments: {},
                                    )?.then((value) {
                                      if (value != null && value is int?) {
                                        var _warehouse = _controller
                                            .warehouseRepo.warehouseList
                                            .firstWhere(
                                          (element) => element.id == value,
                                        );
                                        selectedWarehouse = _warehouse;
                                      }
                                      setState(() {});
                                    });
                                  },
                                ),

                                // Warehouse List
                                ..._controller.warehouseRepo.warehouseList.map(
                                  (pType) => DropdownMenuItem(
                                    key: Key(pType.id.toString()),
                                    child: Text(pType.name ?? 'N/A'),
                                    value: pType,
                                  ),
                                )
                              ],
                              onChanged: (value) => setState(
                                () => selectedWarehouse = value,
                              ),
                            ).marginOnly(
                              right: _size.width * 0.034,
                              bottom: _size.height * 0.024,
                            ),
                          )
                        ],
                      ),

                      // Pricing Fields
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Pricing Fields
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Pricing',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          SizedBox(height: 12.fHeight(_size)),

                          // Purchase & Sales Price
                          Row(
                            children: [
                              // Purchase Price
                              Expanded(
                                child: TextFormField(
                                  controller: _purchasePriceController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Purchase Price*',
                                    hintText: 'EX: 100',
                                  ),
                                  inputFormatters: [
                                    AcnooInputNumberFormatter.commaSeparator,
                                  ],
                                  onTap: () => AcnooUtils.clearIfZero(
                                      _purchasePriceController),
                                ).marginOnly(right: 12.fWidth(_size)),
                              ),

                              // Sale Price
                              Expanded(
                                child: TextFormField(
                                  controller: _salesPriceController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: 'Sale Price*',
                                    hintText: 'EX: 120',
                                  ),
                                  inputFormatters: [
                                    AcnooInputNumberFormatter.commaSeparator,
                                  ],
                                  onTap: () => AcnooUtils.clearIfZero(
                                      _salesPriceController),
                                ),
                              )
                            ],
                          ).marginOnly(bottom: 16.fHeight(_size)),

                          // Dealer & Wholesale Price
                          Row(
                            children: [
                              // Wholesale price
                              Visibility(
                                visible: _controller.drawerSettings['price']
                                        ?['wholesale_price'] ??
                                    false,
                                child: Expanded(
                                  child: TextFormField(
                                    controller: _wholeSalePriceController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Wholesale Price',
                                      hintText: 'EX: 130',
                                    ),
                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    onTap: () => AcnooUtils.clearIfZero(
                                        _wholeSalePriceController),
                                  ).marginOnly(
                                    right: (_controller.drawerSettings['price']
                                                ?['dealer_price'] ??
                                            false)
                                        ? 12.fWidth(_size)
                                        : 0,
                                  ),
                                ),
                              ),

                              // Dealer Price
                              Visibility(
                                visible: _controller.drawerSettings['price']
                                        ?['dealer_price'] ??
                                    false,
                                child: Expanded(
                                  child: TextFormField(
                                    controller: _dealerPriceController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Dealer Price',
                                      hintText: 'EX: 140',
                                    ),
                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    onTap: () => AcnooUtils.clearIfZero(
                                        _dealerPriceController),
                                  ),
                                ),
                              )
                            ],
                          ).marginOnly(bottom: 16.fHeight(_size)),

                          // Discount Dropdown
                          Visibility(
                            visible: _controller
                                .drawerSettings["price"]!["product_discount"]!,
                            child: TextFormField(
                              controller: _discountController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Discount',
                                hintText: 'Enter Discount',
                                suffixIcon: AcnooDropdownSuffix<String?>(
                                  value: _selectedDiscountType,
                                  items: ['Fixed', 'Percentage']
                                      .map((e) => DropdownMenuItem<String?>(
                                          child: Text(e), value: e))
                                      .toList(),
                                  onChanged: (value) => setState(
                                      () => _selectedDiscountType = value),
                                ).marginAll(8),
                                suffixIconConstraints: BoxConstraints.loose(
                                  Size(136 + 8, 40 + 8),
                                ),
                                counterText: '',
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) return null;

                                final _isFixed =
                                    _selectedDiscountType == "Fixed";
                                final _salesPrice = num.tryParse(
                                      _salesPriceController.text.removeComma,
                                    ) ??
                                    0;
                                final _inputAmount =
                                    num.tryParse(value.removeComma);

                                if (_inputAmount == null) {
                                  return "Invalid input. Please enter a valid number.";
                                }

                                if (_isFixed && _inputAmount > _salesPrice) {
                                  return "Invalid Discount Price";
                                } else if (!_isFixed &&
                                    (_inputAmount < 0 || _inputAmount > 100)) {
                                  return "Invalid Discount Percent";
                                }

                                return null;
                              },
                              inputFormatters: _selectedDiscountType == "Fixed"
                                  ? [AcnooInputNumberFormatter.commaSeparator]
                                  : [
                                      AcnooInputNumberFormatter.percentSeparator
                                    ],
                              onTap: () =>
                                  AcnooUtils.clearIfZero(_discountController),
                            ),
                          ),
                        ],
                      ).marginOnly(right: 20.fWidth(_size))
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _getSerialNoPopup(
    BuildContext context, {
    bool isFree = false,
  }) async {
    var _slResult = await showDialog(
      context: context,
      builder: (popupContext) => PurchaseProductSerialNoPopup(
        productName: '',
        previousSerialNumbers: isFree ? freeQtySerial : mainQtySerial,
        newlyAddedSerials: isFree ? freeQtySerial : mainQtySerial,
        onSave: (updatedSL) => setState(() {
          if (isFree) {
            freeQtySerial = updatedSL;
          } else {
            mainQtySerial = updatedSL;
          }
        }),
      ),
    );

    if (_slResult != null && _slResult is int) {
      if (isFree) {
        _freeQtyController.text = _slResult.addCommaSeparator;
      } else {
        _qtyController.text = _slResult.addCommaSeparator;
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
