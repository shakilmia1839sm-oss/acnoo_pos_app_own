import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:searchfield/searchfield.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../data/products/capacity/capacities_model.dart' as pdcp;
import '../../../../../data/products/colors/colors_model.dart' as pdc;
import '../../../../../data/products/products/product_search_list_model.dart'
    as pslm;
import '../../../../../data/products/products/products_model.dart' as pdm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/sizes/sizes_model.dart' as pds;
import '../../../../../data/products/types/types_model.dart' as pdT;
import '../../../../../data/products/weight/weights_mode.dart' as pdw;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_search_item.dart';
import '../../../sales/add_items/widgets/serial_no_popup.dart';

class ItemSelector extends StatefulWidget {
  const ItemSelector({
    super.key,
    this.isEditMode = false,
    this.editValue,
    this.warehouseId,
    this.addedList = const <TransactionableProduct>[],
  });
  final bool isEditMode;
  final TransactionableProduct? editValue;

  final int? warehouseId;
  final List<TransactionableProduct> addedList;

  @override
  State<ItemSelector> createState() => ItemSelectorState();
}

class ItemSelectorState extends State<ItemSelector> {
  //----------------------Repository----------------------//
  final productsRepo = ProductRepoSingleton.instance;
  //----------------------Repository----------------------//

  //----------------------Get Products----------------------//
  Timer? _timer;
  Future<void> _debounceSearch(String? query) async {
    await handleSearch(query: query);
  }

  List<pslm.Product?> productList = [];
  Future<void> handleSearch({String? query}) async {
    try {
      final _data = await productsRepo.searchProductList(
        searchQuery: query,
        perPage: 100,
        warehouseId: widget.warehouseId,
        filter: "Sale",
      );

      if (_data == null) {
        setState(() => productList = []);
        return;
      }

      setState(() => productList = _data);
    } on Exception catch (error) {
      // Handle specific exceptions if needed
      print("Error fetching products: $error");
      setState(() => productList = []);
    }
  }
  //----------------------Get Products----------------------//

  //----------------------Add Products----------------------//
  List<String> availableSerial = <String>[];
  List<String> selectedSerial = <String>[];
  List<String> availableFreeSerial = <String>[];
  List<String> selectedFreeSerial = <String>[];
  void _clearIfProductisNull(TransactionableProduct? item) {
    if (item != null) return;

    availableSerial.clear();
    selectedSerial.clear();
    quantityController.clear();
    freeQuantityController.clear();
    descriptionController.clear();
  }

  void _handleItemChanging(pslm.Product? product) {
    if (product == null) return;
    availableSerial.clear();
    selectedSerial.clear();
    availableFreeSerial.clear();
    selectedFreeSerial.clear();
    quantityController.clear();
    freeQuantityController.clear();

    itemNameController.text = product.name ?? '';

    availableSerial.addAll(product.serialNo ?? []);
    availableFreeSerial.addAll(product.freeSerialNo ?? []);
    selectedProduct = _handleConvertingItem(product);
  }

  TransactionableProduct? _handleConvertingItem(pslm.Product? product) {
    if (product == null) return null;

    final _isStandardProduct =
        product.productType?.trim().toLowerCase() == 'standard';

    final _stock = pdm.CustomVariation(
      color: pdc.ProductColor(id: product.colorId, name: product.color),
      size: pds.ProductSize(id: product.sizeId, name: product.size),
      weight: pdw.Weight(id: product.weightId, name: product.weight),
      capacity: pdcp.Capacity(id: product.capacityId, name: product.capacity),
      type: pdT.Types(id: product.typeId, name: product.type),
      serialNo: product.serialNo,
      freeSerialNo: product.freeSerialNo,
      quantity: product.quantity,
      freeQuantity: product.freeQuantity,
      lowQuantity: product.lowQuantity,
      purchasePrice: product.purchasePrice,
      salePrice: product.salePrice,
      dealerPrice: product.dealerPrice,
      wholesalePrice: product.wholesalePrice,
      discountType: product.discountType,
      discount: product.discount,
    );
    return TransactionableProduct(
      productId: product.id.toString(),
      variationId: product.stockId,
      productName: product.name ?? '',
      productQuantity: product.quantity ?? 0,
      productFreeQuantity: (product.freeQuantity ?? 0).toInt(),
      quantity: 0,
      freeQuantity: 0,
      purchasePrice: product.purchasePrice ?? 0,
      salePrice: product.salePrice ?? 0,
      unitPrice: product.unitPrice ?? 0,
      wholesalePrice: product.wholesalePrice ?? 0,
      dealerPrice: product.dealerPrice ?? 0,
      productType: _isStandardProduct
          ? TransactionableProductType.STANDARD
          : TransactionableProductType.VARIATION,
      stockCode: product.stockCode,
      serialNo: product.serialNo ?? [],
      freeSerialNo: product.freeSerialNo ?? [],
      variation: [_stock],
      discount: product.discount,
      discountInPercent: product.discountPercent,
      isPercentDiscount: product.discountType?.trim().toLowerCase() != 'fixed',
      warehouseId: product.warehouseId,
    );
  }

  void _handleAddingProduct(TransactionableProduct? product) {
    if (product == null) {
      return showScaffoldToast(
        context: context,
        message: 'Please select a product first',
      );
    }

    final _alreadyAdded = widget.addedList.any(
      (element) =>
          element.stockCode == product.stockCode &&
          !(widget.isEditMode && element.stockCode == product.stockCode),
    );

    if (_alreadyAdded) {
      return showScaffoldToast(
        context: context,
        message: 'Product Already added to the list',
      );
    }

    final convertedProduct = product.copyWith(
      selectedSerialNo: selectedSerial,
      selectedfreeSerialNo: selectedFreeSerial,
      quantity: int.tryParse(quantityController.text.removeComma) ?? 0,
      freeQuantity: int.tryParse(freeQuantityController.text.removeComma) ?? 0,
    );

    Navigator.pop<TransactionableProduct>(context, convertedProduct);
  }

  num _calculateStockValue() {
    if (selectedProduct == null) return 0;

    num _stockValue = 0;

    final _qty = num.tryParse(quantityController.text.removeComma) ?? 0;
    _stockValue = selectedProduct!.purchasePrice * _qty;

    setState(() => _stockValue);
    return _stockValue;
  }
  //----------------------Add Products----------------------//

  //----------------------Edit Mode Method----------------------//
  Future<void> _checkIfEditMode(bool mode) async {
    if (!mode) return;

    itemNameController.text = widget.editValue?.productName ?? '';
    quantityController.text =
        (widget.editValue?.quantity ?? 0).addCommaSeparator;

    freeQuantityController.text =
        (widget.editValue?.freeQuantity ?? 0).addCommaSeparator;

    availableSerial = widget.editValue?.serialNo ?? [];
    availableFreeSerial = widget.editValue?.freeSerialNo ?? [];

    selectedSerial = widget.editValue?.selectedSerialNo ?? [];
    selectedFreeSerial = widget.editValue?.selectedfreeSerialNo ?? [];

    selectedProduct = widget.editValue;
    _calculateStockValue();
  }
  //----------------------Edit Mode Method----------------------//

  //----------------------Form Field Props----------------------//
  final formKey = GlobalKey<FormState>();
  late final itemNameController = TextEditingController();
  late final quantityController = TextEditingController();
  late final freeQuantityController = TextEditingController();
  late final stockValueController = TextEditingController();
  late final descriptionController = TextEditingController();

  TransactionableProduct? selectedProduct;
  //----------------------Form Field Props----------------------//

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        _checkIfEditMode(widget.isEditMode);
      },
    );

    itemNameController.addListener(
      () {
        _timer?.cancel();
        _timer = Timer(
          const Duration(milliseconds: 450),
          () => _debounceSearch.call(itemNameController.text),
        );
      },
    );

    quantityController.addListener(() => _calculateStockValue());
  }

  @override
  void dispose() {
    _timer?.cancel();
    itemNameController.dispose();
    quantityController.dispose();
    freeQuantityController.dispose();
    stockValueController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.isEditMode ? 'Edit Item' : 'Add Item'),
        ),

        // Action Button
        bottomNavigationBar: Container(
          color: AcnooAppColors.kWhite,
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: _screenYPadding,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: AcnooButtonStyle.kTertiaryButton,
                  child: Text('Cancel'),
                ),
              ),
              const RSizedBox(width: 20),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      _handleAddingProduct(selectedProduct);
                    }
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Save'),
                ),
              ),
            ],
          ),
        ),

        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  // Item Search Field
                  SearchField<pslm.Product?>(
                    controller: itemNameController,
                    searchInputDecoration: InputDecoration(
                      labelText: 'Item Name*',
                      hintText: 'Enter Item Name',
                    ),
                    emptyWidget: AcnooDropdownSearchItem.emptyItem(
                        notFoundText: 'Item Not Found!',
                        onTrailingTap: () {
                          FocusScope.of(context).unfocus();
                          Navigator.pushNamed(context, '/product-list');
                        }),
                    inputType: TextInputType.name,
                    itemHeight: 100,
                    offset: Offset(0, kToolbarHeight - 8),
                    maxSuggestionsInViewPort: 4,
                    suggestions: List.generate(
                      productList.length,
                      (index) {
                        final _sProduct = productList[index];
                        return AcnooDropdownSearchItem.productItems<
                            pslm.Product?>(
                          item: _sProduct,
                          searchKey: _sProduct?.name ?? '',
                          productName: Text(
                            _sProduct?.name ?? 'N/A',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          stockQuantity: Text.rich(
                            TextSpan(
                              text: 'Stock: ',
                              children: [
                                TextSpan(
                                  text: '${_sProduct?.quantity}',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 13,
                                    color: (_sProduct?.quantity ?? 0) <=
                                            (_sProduct?.lowQuantity ?? 0)
                                        ? AcnooAppColors.k05
                                        : AcnooAppColors.k09,
                                  ),
                                )
                              ],
                            ),
                          ),
                          purchasePrice:
                              (_sProduct?.purchasePrice ?? 0).addCommaSeparator,
                          salePrice:
                              (_sProduct?.salePrice ?? 0).addCommaSeparator,
                          color: _sProduct?.color,
                          size: _sProduct?.size,
                          weight: _sProduct?.weight,
                          capacity: _sProduct?.capacity,
                          productType: _sProduct?.type,
                        );
                      },
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select a product first";
                      }

                      if (selectedProduct?.productName != value) {
                        return "Please select a valid product";
                      }

                      return null;
                    },
                    onSearchTextChanged: (query) {
                      selectedProduct = null;
                      _clearIfProductisNull(selectedProduct);

                      return List.generate(
                        productList.length,
                        (index) {
                          final _sProduct = productList[index];
                          return AcnooDropdownSearchItem.productItems<
                              pslm.Product?>(
                            item: _sProduct,
                            searchKey: _sProduct?.name ?? '',
                            productName: Text(
                              _sProduct?.name ?? 'N/A',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                            stockQuantity: Text.rich(
                              TextSpan(
                                text: 'Stock: ',
                                children: [
                                  TextSpan(
                                    text: '${_sProduct?.quantity}',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13,
                                      color: (_sProduct?.quantity ?? 0) <=
                                              (_sProduct?.lowQuantity ?? 0)
                                          ? AcnooAppColors.k05
                                          : AcnooAppColors.k09,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            purchasePrice: (_sProduct?.purchasePrice ?? 0)
                                .addCommaSeparator,
                            salePrice:
                                (_sProduct?.salePrice ?? 0).addCommaSeparator,
                            color: _sProduct?.color,
                            size: _sProduct?.size,
                            weight: _sProduct?.weight,
                            capacity: _sProduct?.capacity,
                            productType: _sProduct?.type,
                          );
                        },
                      );
                    },
                    onSuggestionTap: (selected) {
                      FocusScope.of(context).unfocus();
                      _handleItemChanging(selected.item);
                    },
                  ),
                  const RSizedBox(height: 20),

                  // Quantity & Free Quantity
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Main Quantity Field
                      Expanded(
                        child: TextFormField(
                          controller: quantityController,
                          keyboardType: TextInputType.number,
                          readOnly: selectedProduct?.serialNo?.isNotEmpty ==
                                  true ||
                              selectedProduct?.freeSerialNo?.isNotEmpty == true,
                          decoration: InputDecoration(
                            labelText: 'Quantity*',
                            hintText: 'EX: 5',
                            suffixIcon: Visibility(
                              visible: selectedProduct?.serialNo?.isNotEmpty ==
                                      true ||
                                  selectedProduct?.freeSerialNo?.isNotEmpty ==
                                      true,
                              child: IconButton(
                                onPressed: () => _getSerialPopup(context),
                                icon: Icon(FeatherIcons.list),
                              ),
                            ),
                          ),
                          onTap: () {
                            AcnooUtils.clearIfZero(quantityController);
                            final _hasSerial =
                                selectedProduct?.serialNo?.isNotEmpty == true ||
                                    selectedProduct?.freeSerialNo?.isNotEmpty ==
                                        true;

                            if (_hasSerial) {
                              _getSerialPopup(context);
                              return;
                            }
                          },
                          validator: (value) {
                            if ((value == null || value.isEmpty) &&
                                freeQuantityController.text.isEmpty) {
                              return 'Quantity cannot be empty together';
                            }

                            if (value != null && value.isNotEmpty) {
                              final _enteredQty =
                                  num.tryParse(value.removeComma) ?? 0;

                              if ((selectedProduct?.productQuantity ?? 0) <
                                  _enteredQty) {
                                return "Insufficient quantity";
                              }
                            }

                            return null;
                          },
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly,
                            AcnooInputNumberFormatter.commaSeparator,
                          ],
                        ),
                      ),
                      const RSizedBox(width: 16),

                      // Free Quantity Field
                      Expanded(
                        child: TextFormField(
                          controller: freeQuantityController,
                          keyboardType: TextInputType.number,
                          readOnly: selectedProduct?.serialNo?.isNotEmpty ==
                                  true ||
                              selectedProduct?.freeSerialNo?.isNotEmpty == true,
                          decoration: InputDecoration(
                            labelText: 'Free Quantity',
                            hintText: 'EX: 2',
                            suffixIcon: Visibility(
                              visible: selectedProduct?.serialNo?.isNotEmpty ==
                                      true ||
                                  selectedProduct?.freeSerialNo?.isNotEmpty ==
                                      true,
                              child: IconButton(
                                onPressed: () => _getSerialPopup(context),
                                icon: Icon(FeatherIcons.list),
                              ),
                            ),
                          ),
                          onTap: () {
                            AcnooUtils.clearIfZero(freeQuantityController);
                            final _hasQuantity =
                                selectedProduct?.serialNo?.isNotEmpty == true ||
                                    selectedProduct?.freeSerialNo?.isNotEmpty ==
                                        true;

                            if (_hasQuantity) {
                              _getSerialPopup(context, isFree: true);
                              return;
                            }
                          },
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly,
                            AcnooInputNumberFormatter.commaSeparator,
                          ],
                          validator: (value) {
                            if ((value == null || value.isEmpty) &&
                                quantityController.text.isEmpty) {
                              return 'Quantity cannot be empty together';
                            }

                            if (value != null && value.isNotEmpty) {
                              final _enteredQty =
                                  num.tryParse(value.removeComma) ?? 0;

                              if ((selectedProduct?.productFreeQuantity ?? 0) <
                                  _enteredQty) {
                                return "Insufficient quantity";
                              }
                            }

                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const RSizedBox(height: 20),

                  // Stock Value
                  InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Stock Value',
                      fillColor: Colors.red,
                    ),
                    child: Text("${_calculateStockValue().addCommaSeparator}"),
                  ),
                  const RSizedBox(height: 20),

                  // Description Field
                  TextFormField(
                    controller: descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      hintText: 'Enter description...',
                    ),
                    maxLines: 3,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _getSerialPopup(
    BuildContext context, {
    bool isFree = false,
  }) async {
    if (selectedProduct == null) {
      return showScaffoldToast(
        context: context,
        message: "Please select a product first",
      );
    } else {
      var _slResult = await showDialog(
        context: context,
        builder: (popupContext) => SaleProductSerialNoPopup(
          productName: itemNameController.text,
          availableSerials: isFree ? availableFreeSerial : availableSerial,
          selectedSerials: isFree ? selectedFreeSerial : selectedSerial,
          showFreeSL: false,
          isEditMode: widget.isEditMode,
          onSave: (updatedSL) => setState(
            () {
              {
                isFree
                    ? selectedFreeSerial = updatedSL
                    : selectedSerial = updatedSL;
              }
            },
          ),
        ),
      );

      if (_slResult != null && _slResult is int) {
        final _qty = _slResult.addCommaSeparator;
        if (isFree) {
          freeQuantityController.text = _qty;
        } else {
          quantityController.text = _qty;
        }
      }
    }
  }
}
