part of '../views/add_new_product_new_view.dart';

/*
class __AddVariationPage extends StatefulWidget {
  const __AddVariationPage({
    super.key,
    required this.previousList,
    //------------------Fields Repos------------------//
    required this.controller,
    //------------------Fields Repos------------------//
    this.isEditProduct = false,
    this.variation,
    required this.onSave,
  });
  final bool isEditProduct;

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
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  //------------------Visibility Props------------------//
  bool _hasColor = false;
  bool _hasSize = false;
  bool _hasWeight = false;
  bool _hasCapacity = false;
  bool _hasType = false;
  bool _hasSerialNo = false;
  bool _hasFreeQty = false;
  bool _hasLowQty = false;
  bool _hasWarehouse = false;
  bool _hasDealerPrice = false;
  bool _hasWholePrice = false;
  bool _hasDiscount = false;

  void _handleUpdatingVisibility() {
    _hasColor = _controller.drawerSettings['variation']?['color'] ?? false;
    _hasSize = _controller.drawerSettings['variation']?['size'] ?? false;
    _hasWeight = _controller.drawerSettings['variation']?['weight'] ?? false;
    _hasCapacity =
        _controller.drawerSettings['variation']?['capacity'] ?? false;
    _hasType = _controller.drawerSettings['variation']?['type'] ?? false;
    _hasSerialNo =
        _controller.drawerSettings['variation']?['serial_no'] ?? false;
    _hasFreeQty =
        _controller.drawerSettings['item_stock']?['free_quantity'] ?? false;
    _hasLowQty =
        _controller.drawerSettings['item_stock']?['low_quantity'] ?? false;
    _hasWarehouse =
        _controller.drawerSettings['item_info']?['warehouse'] ?? false;
    _hasDealerPrice =
        _controller.drawerSettings['price']?['dealer_price'] ?? false;
    _hasWholePrice =
        _controller.drawerSettings['price']?['wholesale_price'] ?? false;
    _hasDiscount =
        _controller.drawerSettings['price']?['product_discount'] ?? false;
  }
  //------------------Visibility Props------------------//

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
    bool _isValid = currentVariation.color != null ||
        currentVariation.size != null ||
        currentVariation.weight != null ||
        currentVariation.capacity != null ||
        currentVariation.type != null;
    if (!_isValid) {
      return "Variation must have at least 1 field";
    }

    bool _alreadyAdded = widget.previousList.any((element) {
      return (element?.color?.id == currentVariation.color?.id &&
              element?.size?.id == currentVariation.size?.id &&
              element?.weight?.id == currentVariation.weight?.id &&
              element?.capacity?.id == currentVariation.capacity?.id &&
              element?.type?.id == currentVariation.type?.id) &&
          (element?.id != widget.variation?.id);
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
      _handleUpdatingVisibility();
      _initRepos().then((_) => !mounted ? null : setState(() {}));
      _isEditMode = widget.variation != null;
      _checkIfEditMode(_isEditMode);
    }
    super.initState();
  }

  @override
  void dispose() {
    if (mounted) {
      _qtyController.dispose();
      _purchasePriceController.dispose();
      _salesPriceController.dispose();
      _dealerPriceController.dispose();
      _wholeSalePriceController.dispose();
      _discountController.dispose();
    }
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
            key: _scaffoldKey,
            appBar: AppBar(
              title: Text(_isEditMode ? 'Edit Variation' : 'Add Variation'),
              actions: [
                // Settings Drawer Button
                IconButton(
                  onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                  icon: Icon(IconlyLight.setting, size: 24),
                )
              ],
            ),

            endDrawer: SafeArea(
              child: _buildDrawer(
                context,
                onChanged: (entry, value) => setState(() {
                  _controller.drawerSettings[entry.key]?[entry.value] = value;
                  _controller.update();
                  _handleUpdatingVisibility();
                }),
              ),
            ),
            onEndDrawerChanged: (isOpened) {
              _controller.handleSavingSettings(
                isOpened: isOpened,
                onError: (error) => showScaffoldToast(
                  context: context,
                  message: error,
                ),
              );
            },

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
                    showScaffoldToast(
                      context: context,
                      message: _status,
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
                          _hasColor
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
                                  right: _hasSize ||
                                          _hasWeight ||
                                          _hasCapacity ||
                                          _hasType
                                      ? _size.width * 0.024
                                      : 0,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Size Dropodown
                          _hasSize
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
                                                  .productSizeRepo.productSize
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
                                      ..._controller.productSizeRepo.productSize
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
                                  right: _hasWeight || _hasCapacity || _hasType
                                      ? _size.width * 0.024
                                      : 0,
                                  bottom: _size.height * 0.020,
                                )
                              : SizedBox.shrink(),

                          // Weight Dropdown
                          _hasWeight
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
                          _hasCapacity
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
                          _hasType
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
                              readOnly: (widget.isEditProduct
                                      ? !_isInHouse
                                      : false) ||
                                  (mainQtySerial.isNotEmpty ||
                                      freeQtySerial.isNotEmpty),
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Qty',
                                hintText: 'EX: 5',
                                suffixIcon: !_hasSerialNo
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
                                suffixIconConstraints: BoxConstraints.tightFor(
                                  height: 56 / 1.5,
                                  width: 24 * 2,
                                ),
                              ),
                              onTap: () {
                                AcnooUtils.clearIfZero(_qtyController);
                                if (_isEditMode && !_isInHouse) {
                                  return _showInhouseError(context);
                                }
                                if (mainQtySerial.isNotEmpty ||
                                    freeQtySerial.isNotEmpty) {
                                  _getSerialNoPopup(context);
                                }
                              },
                              /*
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Quantity cannot be empty';
                                }
                                return null;
                              },
                              */
                              inputFormatters: [
                                AcnooInputNumberFormatter.commaSeparator,
                              ],
                            ),
                          ).marginOnly(
                            right: _size.width * 0.024,
                            bottom: _size.height * 0.020,
                          ),

                          // Free Quantity
                          _hasFreeQty
                              ? SizedBox(
                                  width:
                                      (_size.width / 2) - (_size.width * 0.056),
                                  child: TextFormField(
                                    controller: _freeQtyController,
                                    readOnly: (widget.isEditProduct
                                            ? !_isInHouse
                                            : false) ||
                                        (mainQtySerial.isNotEmpty ||
                                            freeQtySerial.isNotEmpty),
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Free Qty',
                                      hintText: 'Ex: 10',
                                      suffixIcon: !_hasSerialNo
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
                                      suffixIconConstraints:
                                          BoxConstraints.tightFor(
                                        height: 56 / 1.5,
                                        width: 24 * 2,
                                      ),
                                    ),
                                    onTap: () {
                                      AcnooUtils.clearIfZero(
                                        _freeQtyController,
                                      );
                                      if (_isEditMode && !_isInHouse) {
                                        return _showInhouseError(context);
                                      }
                                      if (mainQtySerial.isNotEmpty ||
                                          freeQtySerial.isNotEmpty) {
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
                          _hasLowQty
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
                            visible: _hasWarehouse && !widget.isEditProduct,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                  validator: (value) {
                                    final qty =
                                        int.tryParse(_qtyController.text) ?? 0;

                                    if (qty > 0 &&
                                        (value == null || value.isEmpty)) {
                                      return "Purchase price is required";
                                    }

                                    return null;
                                  },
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
                                    _salesPriceController,
                                  ),
                                  validator: (value) {
                                    final _qty =
                                        int.tryParse(_qtyController.text) ?? 0;

                                    if (_qty > 0 &&
                                        (value == null || value.isEmpty)) {
                                      return "Sale price is required";
                                    }

                                    return null;
                                  },
                                ),
                              )
                            ],
                          ).marginOnly(bottom: 20.fHeight(_size)),

                          // Dealer & Wholesale Price
                          Visibility(
                            visible: _hasDealerPrice || _hasWholePrice,
                            child: Row(
                              children: [
                                // Wholesale price
                                Visibility(
                                  visible: _hasWholePrice,
                                  child: Expanded(
                                    child: TextFormField(
                                      controller: _wholeSalePriceController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        labelText: 'Wholesale Price',
                                        hintText: 'EX: 130',
                                      ),
                                      inputFormatters: [
                                        AcnooInputNumberFormatter
                                            .commaSeparator,
                                      ],
                                      onTap: () => AcnooUtils.clearIfZero(
                                          _wholeSalePriceController),
                                    ).marginOnly(
                                      right:
                                          (_controller.drawerSettings['price']
                                                      ?['dealer_price'] ??
                                                  false)
                                              ? 12.fWidth(_size)
                                              : 0,
                                    ),
                                  ),
                                ),

                                // Dealer Price
                                Visibility(
                                  visible: _hasDealerPrice,
                                  child: Expanded(
                                    child: TextFormField(
                                      controller: _dealerPriceController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        labelText: 'Dealer Price',
                                        hintText: 'EX: 140',
                                      ),
                                      inputFormatters: [
                                        AcnooInputNumberFormatter
                                            .commaSeparator,
                                      ],
                                      onTap: () => AcnooUtils.clearIfZero(
                                          _dealerPriceController),
                                    ),
                                  ),
                                )
                              ],
                            ).marginOnly(bottom: 20.fHeight(_size)),
                          ),

                          // Discount Dropdown
                          Visibility(
                            visible: _hasDiscount,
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

  Widget _buildDrawer(
    BuildContext context, {
    required void Function(MapEntry data, bool value) onChanged,
  }) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AcnooAppColors.kLine,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Variation Settings',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Icon(Icons.close),
                ),
              ],
            ),
          ),

          // Items
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Variation Fields
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: Color(0xffDFE7FF),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          'Product Items Variation',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (_controller.drawerSettings["variation"] != null)
                        ..._controller.drawerSettings["variation"]!.entries.map(
                          (entry) => entry.key.toLowerCase().contains('menu')
                              ? SizedBox.shrink()
                              : BuildToggleRow(
                                  title: _controller.businessSettings.titleDict
                                          .getSettingsTitle(
                                        ABSettingsType.PRODUCT.titlePrefix +
                                            entry.key,
                                      ) ??
                                      '',
                                  value: entry.value,
                                  onChanged: (value) => onChanged.call(
                                    MapEntry('variation', entry.key),
                                    value,
                                  ),
                                ),
                        ),

                      // Variation Stock
                      if (_controller.drawerSettings["item_stock"] != null)
                        ..._controller.drawerSettings["item_stock"]!.entries
                            .map(
                          (entry) {
                            final _requiredList = [
                              'free_quantity',
                              'low_quantity',
                            ];

                            if (_requiredList.contains(entry.key)) {
                              return BuildToggleRow(
                                title: _controller.businessSettings.titleDict
                                        .getSettingsTitle(
                                      ABSettingsType.PRODUCT.titlePrefix +
                                          entry.key,
                                    ) ??
                                    '',
                                value: entry.value,
                                onChanged: (value) => onChanged.call(
                                  MapEntry("item_stock", entry.key),
                                  value,
                                ),
                              );
                            }
                            return SizedBox.shrink();
                          },
                        ),

                      // Item Info
                      if (_controller.drawerSettings["item_info"] != null)
                        ..._controller.drawerSettings["item_info"]!.entries.map(
                          (entry) {
                            final _requiredList = ['warehouse'];

                            if (_requiredList.contains(entry.key)) {
                              return BuildToggleRow(
                                title: _controller.businessSettings.titleDict
                                        .getSettingsTitle(
                                      ABSettingsType.PRODUCT.titlePrefix +
                                          entry.key,
                                    ) ??
                                    '',
                                value: entry.value,
                                onChanged: (value) => onChanged.call(
                                  MapEntry("item_info", entry.key),
                                  value,
                                ),
                              );
                            }
                            return SizedBox.shrink();
                          },
                        ),
                    ],
                  ),
                  const RSizedBox(height: 20),

                  // Variation Pricing
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: Color(0xffDFE7FF),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          'Pricing',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (_controller.drawerSettings["price"] != null)
                        ..._controller.drawerSettings["price"]!.entries.map(
                          (entry) => BuildToggleRow(
                            title: _controller.businessSettings.titleDict
                                    .getSettingsTitle(
                                  ABSettingsType.PRODUCT.titlePrefix +
                                      entry.key,
                                ) ??
                                '',
                            value: entry.value,
                            onChanged: (value) => onChanged.call(
                              MapEntry("price", entry.key),
                              value,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Future<void> _getSerialNoPopup(
    BuildContext context, {
    bool isFree = false,
  }) async {
    var _slResult = await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (popupContext) => PurchaseProductSerialNoPopup(
        productName: '',
        checkList: isFree ? mainQtySerial : freeQtySerial,
        isFree: isFree,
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
      final _isProductQtyNotEmpty = _qtyController.text.isNotEmpty;
      final _isProductFreeQtyNotEmpty = _freeQtyController.text.isNotEmpty;
      if (isFree) {
        if (mainQtySerial.isEmpty && _isProductQtyNotEmpty) {
          _qtyController.clear();
        }
        _freeQtyController.text = _slResult.addCommaSeparator;
      } else {
        if (freeQtySerial.isEmpty && _isProductFreeQtyNotEmpty) {
          _freeQtyController.clear();
        }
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
*/
class __AddVariationModal extends StatefulWidget {
  const __AddVariationModal({
    super.key,
    required this.previousList,
    //------------------Fields Repos------------------//
    required this.controller,
    //------------------Fields Repos------------------//
    this.isEditProduct = false,
    this.variation,
    required this.onSave,
  });

  final bool isEditProduct;

  //------------------Fields Repos------------------//
  final AddNewProductController controller;
  //------------------Fields Repos------------------//

  final productModel.CustomVariation? variation;

  final List<productModel.CustomVariation?> previousList;

  // For Validation Only
  final void Function(productModel.CustomVariation? newVariation) onSave;

  @override
  State<__AddVariationModal> createState() => ___AddVariationModalState();
}

class ___AddVariationModalState extends State<__AddVariationModal> {
  late final _controller = widget.controller;

  //------------------Visibility Props------------------//
  bool _hasColor = false;
  bool _hasSize = false;
  bool _hasWeight = false;
  bool _hasCapacity = false;
  bool _hasType = false;
  bool _hasSerialNo = false;
  bool _hasFreeQty = false;
  bool _hasLowQty = false;
  bool _hasWarehouse = false;
  bool _hasDealerPrice = false;
  bool _hasWholePrice = false;
  bool _hasDiscount = false;

  void _handleUpdatingVisibility() {
    _hasColor = _controller.drawerSettings['variation']?['color'] ?? false;
    _hasSize = _controller.drawerSettings['variation']?['size'] ?? false;
    _hasWeight = _controller.drawerSettings['variation']?['weight'] ?? false;
    _hasCapacity =
        _controller.drawerSettings['variation']?['capacity'] ?? false;
    _hasType = _controller.drawerSettings['variation']?['type'] ?? false;
    _hasSerialNo =
        _controller.drawerSettings['variation']?['serial_no'] ?? false;
    _hasFreeQty =
        _controller.drawerSettings['item_stock']?['free_quantity'] ?? false;
    _hasLowQty =
        _controller.drawerSettings['item_stock']?['low_quantity'] ?? false;
    _hasWarehouse =
        _controller.drawerSettings['item_info']?['warehouse'] ?? false;
    _hasDealerPrice =
        _controller.drawerSettings['price']?['dealer_price'] ?? false;
    _hasWholePrice =
        _controller.drawerSettings['price']?['wholesale_price'] ?? false;
    _hasDiscount =
        _controller.drawerSettings['price']?['product_discount'] ?? false;
  }
  //------------------Visibility Props------------------//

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
  String? _selectedDiscountType = 'Percentage';
  //------------------Pricing Controllers------------------//

  String? _handleVariationValidation(
    productModel.CustomVariation currentVariation,
  ) {
    bool _isValid = currentVariation.color != null ||
        currentVariation.size != null ||
        currentVariation.weight != null ||
        currentVariation.capacity != null ||
        currentVariation.type != null;
    if (!_isValid) {
      return "Variation must have at least 1 field";
    }

    bool _alreadyAdded = widget.previousList.any((element) {
      return (element?.color?.id == currentVariation.color?.id &&
              element?.size?.id == currentVariation.size?.id &&
              element?.weight?.id == currentVariation.weight?.id &&
              element?.capacity?.id == currentVariation.capacity?.id &&
              element?.type?.id == currentVariation.type?.id) &&
          (element?.id != widget.variation?.id);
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

  void _closeDropdownOverlay(BuildContext context) {
    final _overlay = Overlay.of(context);
    if (!_overlay.mounted) return;
    Navigator.pop(_overlay.context);
  }

  @override
  void initState() {
    if (mounted) {
      _handleUpdatingVisibility();
      _initRepos().then((_) => !mounted ? null : setState(() {}));
      _isEditMode = widget.variation != null;
      _checkIfEditMode(_isEditMode);
    }
    super.initState();
  }

  @override
  void dispose() {
    if (mounted) {
      _qtyController.dispose();
      _purchasePriceController.dispose();
      _salesPriceController.dispose();
      _dealerPriceController.dispose();
      _wholeSalePriceController.dispose();
      _discountController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Modal Header
              Container(
                padding: REdgeInsets.fromLTRB(16, 12, 16, 8),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AcnooAppColors.kLine),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _isEditMode ? 'Edit Variation' : 'Add Variation',
                      style: Theme.of(context).appBarTheme.titleTextStyle,
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close),
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                    ),
                  ],
                ),
              ),

              // Modal Content
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 12, 0, 20),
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
                            _hasColor
                                ? SizedBox(
                                    width: (_size.width / 2) -
                                        (_size.width * 0.056),
                                    child: DropdownButtonFormField2<
                                        colorModel.ProductColor?>(
                                      decoration:
                                          InputDecoration(labelText: 'Color'),
                                      hint: Text('Select Color'),
                                      isExpanded: true,
                                      style: AcnooDropdownStyle.textStyle,
                                      iconStyleData:
                                          AcnooDropdownStyle.iconStyle,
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
                                            _closeDropdownOverlay(context);

                                            final _result =
                                                await Navigator.pushNamed(
                                              context,
                                              '/product-color-list',
                                              arguments: {},
                                            );
                                            if (_result != null &&
                                                _result is int?) {
                                              final _color = _controller
                                                  .productColorRepo.productColor
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == _result,
                                              );
                                              selectedColor = _color;
                                            }
                                            setState(() {});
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
                                    right: _size.width * 0.024,
                                    bottom: _size.height * 0.020,
                                  )
                                : SizedBox.shrink(),

                            // Size Dropodown
                            _hasSize
                                ? SizedBox(
                                    width: (_size.width / 2) -
                                        (_size.width * 0.056),
                                    child: DropdownButtonFormField2<
                                        sizeModel.ProductSize?>(
                                      decoration:
                                          InputDecoration(labelText: 'Size'),
                                      hint: Text('Select Size'),
                                      isExpanded: true,
                                      style: AcnooDropdownStyle.textStyle,
                                      iconStyleData:
                                          AcnooDropdownStyle.iconStyle,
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
                                            _closeDropdownOverlay(context);

                                            final _result =
                                                await Navigator.pushNamed(
                                              context,
                                              '/product-size-list',
                                              arguments: {},
                                            );
                                            if (_result != null &&
                                                _result is int?) {
                                              var _pSize = _controller
                                                  .productSizeRepo.productSize
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == _result,
                                              );
                                              selectedSize = _pSize;
                                            }
                                            setState(() {});
                                          },
                                        ),

                                        // Size List
                                        ..._controller
                                            .productSizeRepo.productSize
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
                                    right: _size.width * 0.024,
                                    bottom: _size.height * 0.020,
                                  )
                                : SizedBox.shrink(),

                            // Weight Dropdown
                            _hasWeight
                                ? SizedBox(
                                    width: (_size.width / 2) -
                                        (_size.width * 0.056),
                                    child: DropdownButtonFormField2<
                                        weightModel.Weight?>(
                                      decoration:
                                          InputDecoration(labelText: 'Weight'),
                                      hint: Text('Select Weight'),
                                      isExpanded: true,
                                      style: AcnooDropdownStyle.textStyle,
                                      iconStyleData:
                                          AcnooDropdownStyle.iconStyle,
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

                                            _closeDropdownOverlay(context);

                                            final _result =
                                                await Navigator.pushNamed(
                                              context,
                                              '/product-weight-list',
                                              arguments: {},
                                            );
                                            if (_result != null &&
                                                _result is int?) {
                                              final _weight = _controller
                                                  .productWeightRepo
                                                  .productWeights
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == _result,
                                              );
                                              selectedWeight = _weight;
                                            }
                                            setState(() {});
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
                            _hasCapacity
                                ? SizedBox(
                                    width: (_size.width / 2) -
                                        (_size.width * 0.056),
                                    child: DropdownButtonFormField2<
                                        capacityModel.Capacity?>(
                                      decoration: InputDecoration(
                                          labelText: 'Capacity'),
                                      hint: Text('Select Capacity'),
                                      isExpanded: true,
                                      style: AcnooDropdownStyle.textStyle,
                                      iconStyleData:
                                          AcnooDropdownStyle.iconStyle,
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

                                            _closeDropdownOverlay(context);

                                            final _result =
                                                await Navigator.pushNamed(
                                              context,
                                              '/product-capacity-list',
                                              arguments: {},
                                            );
                                            if (_result != null &&
                                                _result is int?) {
                                              var _pCapacity = _controller
                                                  .productCapacityRepo
                                                  .productCapacitys
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == _result,
                                              );
                                              selectedCapacity = _pCapacity;
                                            }
                                            setState(() {});
                                          },
                                        ),

                                        // Capacity List
                                        ..._controller.productCapacityRepo
                                            .productCapacitys
                                            .map(
                                          (pCapacity) => DropdownMenuItem(
                                            key: Key(pCapacity.id.toString()),
                                            child:
                                                Text(pCapacity.name ?? 'N/A'),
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
                            _hasType
                                ? SizedBox(
                                    width: (_size.width / 2) -
                                        (_size.width * 0.056),
                                    child: DropdownButtonFormField2<
                                        typeModel.Types?>(
                                      decoration:
                                          InputDecoration(labelText: 'Type'),
                                      hint: Text('Select Type'),
                                      isExpanded: true,
                                      style: AcnooDropdownStyle.textStyle,
                                      iconStyleData:
                                          AcnooDropdownStyle.iconStyle,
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

                                            _closeDropdownOverlay(context);

                                            final _result =
                                                await Navigator.pushNamed(
                                              context,
                                              '/product-type-list',
                                              arguments: {},
                                            );
                                            if (_result != null &&
                                                _result is int?) {
                                              var _pType = _controller
                                                  .productTypeRepo.productTypes
                                                  .firstWhere(
                                                (element) =>
                                                    element.id == _result,
                                              );
                                              selectedType = _pType;
                                            }
                                            setState(() {});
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
                                readOnly: (widget.isEditProduct
                                        ? !_isInHouse
                                        : false) ||
                                    (mainQtySerial.isNotEmpty ||
                                        freeQtySerial.isNotEmpty),
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: 'Qty',
                                  hintText: 'EX: 5',
                                  suffixIcon: !_hasSerialNo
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
                                  suffixIconConstraints:
                                      BoxConstraints.tightFor(
                                    height: 56 / 1.5,
                                    width: 24 * 2,
                                  ),
                                ),
                                onTap: () {
                                  AcnooUtils.clearIfZero(_qtyController);
                                  if (_isEditMode && !_isInHouse) {
                                    return _showInhouseError(context);
                                  }
                                  if (mainQtySerial.isNotEmpty ||
                                      freeQtySerial.isNotEmpty) {
                                    _getSerialNoPopup(context);
                                  }
                                },
                                /*
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Quantity cannot be empty';
                                  }
                                  return null;
                                },
                                */
                                inputFormatters: [
                                  AcnooInputNumberFormatter.commaSeparator,
                                ],
                              ),
                            ).marginOnly(
                              right: _size.width * 0.024,
                              bottom: _size.height * 0.020,
                            ),

                            // Free Quantity
                            _hasFreeQty
                                ? SizedBox(
                                    width: (_size.width / 2) -
                                        (_size.width * 0.056),
                                    child: TextFormField(
                                      controller: _freeQtyController,
                                      readOnly: (widget.isEditProduct
                                              ? !_isInHouse
                                              : false) ||
                                          (mainQtySerial.isNotEmpty ||
                                              freeQtySerial.isNotEmpty),
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        labelText: 'Free Qty',
                                        hintText: 'Ex: 10',
                                        suffixIcon: !_hasSerialNo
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
                                        suffixIconConstraints:
                                            BoxConstraints.tightFor(
                                          height: 56 / 1.5,
                                          width: 24 * 2,
                                        ),
                                      ),
                                      onTap: () {
                                        AcnooUtils.clearIfZero(
                                          _freeQtyController,
                                        );
                                        if (_isEditMode && !_isInHouse) {
                                          return _showInhouseError(context);
                                        }
                                        if (mainQtySerial.isNotEmpty ||
                                            freeQtySerial.isNotEmpty) {
                                          _getSerialNoPopup(
                                            context,
                                            isFree: true,
                                          );
                                        }
                                      },
                                      inputFormatters: [
                                        AcnooInputNumberFormatter
                                            .commaSeparator,
                                      ],
                                    ),
                                  ).marginOnly(
                                    right: _size.width * 0.024,
                                    bottom: _size.height * 0.020,
                                  )
                                : SizedBox.shrink(),

                            // Low Stock Quantity
                            _hasLowQty
                                ? SizedBox(
                                    width: (_size.width / 2) -
                                        (_size.width * 0.056),
                                    child: TextFormField(
                                      controller: _lowQtyController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        labelText: 'Low Qty',
                                        hintText: 'Ex: 5',
                                      ),
                                      inputFormatters: [
                                        AcnooInputNumberFormatter
                                            .commaSeparator,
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
                              visible: _hasWarehouse && !widget.isEditProduct,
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

                                      _closeDropdownOverlay(context);

                                      final _result = await Navigator.pushNamed(
                                        context,
                                        '/warehouse-list',
                                        arguments: {},
                                      );
                                      if (_result != null && _result is int?) {
                                        var _warehouse = _controller
                                            .warehouseRepo.warehouseList
                                            .firstWhere(
                                          (element) => element.id == _result,
                                        );
                                        selectedWarehouse = _warehouse;
                                      }
                                      setState(() {});
                                    },
                                  ),

                                  // Warehouse List
                                  ..._controller.warehouseRepo.warehouseList
                                      .map(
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
                              crossAxisAlignment: CrossAxisAlignment.start,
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
                                    validator: (value) {
                                      final qty =
                                          int.tryParse(_qtyController.text) ??
                                              0;

                                      if (qty > 0 &&
                                          (value == null || value.isEmpty)) {
                                        return "Purchase price is required";
                                      }

                                      return null;
                                    },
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
                                      _salesPriceController,
                                    ),
                                    validator: (value) {
                                      final _qty =
                                          int.tryParse(_qtyController.text) ??
                                              0;

                                      if (_qty > 0 &&
                                          (value == null || value.isEmpty)) {
                                        return "Sale price is required";
                                      }

                                      return null;
                                    },
                                  ),
                                )
                              ],
                            ).marginOnly(bottom: 20.fHeight(_size)),

                            // Dealer & Wholesale Price
                            Visibility(
                              visible: _hasDealerPrice || _hasWholePrice,
                              child: Row(
                                children: [
                                  // Wholesale price
                                  Visibility(
                                    visible: _hasWholePrice,
                                    child: Expanded(
                                      child: TextFormField(
                                        controller: _wholeSalePriceController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          labelText: 'Wholesale Price',
                                          hintText: 'EX: 130',
                                        ),
                                        inputFormatters: [
                                          AcnooInputNumberFormatter
                                              .commaSeparator,
                                        ],
                                        onTap: () => AcnooUtils.clearIfZero(
                                            _wholeSalePriceController),
                                      ).marginOnly(
                                        right:
                                            (_controller.drawerSettings['price']
                                                        ?['dealer_price'] ??
                                                    false)
                                                ? 12.fWidth(_size)
                                                : 0,
                                      ),
                                    ),
                                  ),

                                  // Dealer Price
                                  Visibility(
                                    visible: _hasDealerPrice,
                                    child: Expanded(
                                      child: TextFormField(
                                        controller: _dealerPriceController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          labelText: 'Dealer Price',
                                          hintText: 'EX: 140',
                                        ),
                                        inputFormatters: [
                                          AcnooInputNumberFormatter
                                              .commaSeparator,
                                        ],
                                        onTap: () => AcnooUtils.clearIfZero(
                                            _dealerPriceController),
                                      ),
                                    ),
                                  )
                                ],
                              ).marginOnly(bottom: 20.fHeight(_size)),
                            ),

                            // Discount Dropdown
                            Visibility(
                              visible: _hasDiscount,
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
                                  if (value == null || value.isEmpty)
                                    return null;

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
                                      (_inputAmount < 0 ||
                                          _inputAmount > 100)) {
                                    return "Invalid Discount Percent";
                                  }

                                  return null;
                                },
                                inputFormatters: _selectedDiscountType ==
                                        "Fixed"
                                    ? [AcnooInputNumberFormatter.commaSeparator]
                                    : [
                                        AcnooInputNumberFormatter
                                            .percentSeparator
                                      ],
                                onTap: () =>
                                    AcnooUtils.clearIfZero(_discountController),
                              ).marginOnly(bottom: 20.fHeight(_size)),
                            ),
                          ],
                        ).marginOnly(right: 20.fWidth(_size)),

                        // Save Button
                        TextButton(
                          onPressed: () {
                            if (!_formKey.currentState!.validate()) return;

                            int _qty = (int.tryParse(
                                    _qtyController.text.removeComma) ??
                                0);
                            int _freeQty = (int.tryParse(
                                    _freeQtyController.text.removeComma) ??
                                0);
                            int _lowQty = (int.tryParse(
                                    _lowQtyController.text.removeComma) ??
                                0);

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
                              purchasePrice: num.tryParse(
                                  _purchasePriceController.text.removeComma),
                              salePrice: num.tryParse(
                                  _salesPriceController.text.removeComma),
                              wholesalePrice: num.tryParse(
                                  _wholeSalePriceController.text.removeComma),
                              dealerPrice: num.tryParse(
                                  _dealerPriceController.text.removeComma),
                              discount: num.tryParse(
                                  _discountController.text.removeComma),
                              discountType: _selectedDiscountType,
                            );

                            var _status =
                                _handleVariationValidation(_newVariation);

                            if (_status != null) {
                              Get.rawSnackbar(
                                title: 'Error!',
                                message: _status,
                                backgroundColor: AcnooAppColors.kPrimary,
                                padding: REdgeInsets.fromLTRB(16, 12, 16, 16),
                                animationDuration:
                                    const Duration(milliseconds: 350),
                              );
                              return;
                            }

                            widget.onSave.call(_newVariation);
                            Navigator.pop(context);
                          },
                          style: AcnooButtonStyle.kPrimaryTextButton,
                          child: Text('Save'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Keyboard Spacer
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom)
            ],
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
      barrierDismissible: false,
      builder: (popupContext) => PurchaseProductSerialNoPopup(
        productName: '',
        checkList: isFree ? mainQtySerial : freeQtySerial,
        isFree: isFree,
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
      final _isProductQtyNotEmpty = _qtyController.text.isNotEmpty;
      final _isProductFreeQtyNotEmpty = _freeQtyController.text.isNotEmpty;
      if (isFree) {
        if (mainQtySerial.isEmpty && _isProductQtyNotEmpty) {
          _qtyController.clear();
        }
        _freeQtyController.text = _slResult.addCommaSeparator;
      } else {
        if (freeQtySerial.isEmpty && _isProductFreeQtyNotEmpty) {
          _freeQtyController.clear();
        }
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
