import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/products/products_model.dart' as pdm;
import '../../../../../data/products/colors/colors_model.dart' as pdc;
import '../../../../../data/products/capacity/capacities_model.dart' as pdcp;
import '../../../../../data/products/types/types_model.dart' as pdT;
import '../../../../../data/products/products/product_search_list_model.dart'
    as pslm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/sizes/sizes_model.dart' as pds;
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/products/weight/weights_mode.dart' as pdw;

import '../../../../../widgets/common_widgets.dart';

class AddItemsController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final productsRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;

  bool isEditMode = false;
  TransactionableProduct? editItem;
  bool fromPurchase = true;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      availableSerial.clear();
      selectedSerial.clear();
      availableFreeSerial.clear();
      selectedFreeSerial.clear();

      // If in edit mode, try to get the value associated with the key
      editItem = Get.arguments?["item"];
      if (editItem != null && editItem is TransactionableProduct) {
        bool? _isPercent = editItem?.isPercentDiscount;
        selectedProduct(editItem);

        if (editItem?.productType == TransactionableProductType.VARIATION) {
          selectedSerial.addAll(editItem?.selectedSerialNo ?? []);
          availableSerial.addAll(editItem?.serialNo ?? []);
        } else {
          selectedSerial.addAll(editItem?.selectedSerialNo ?? []);
          availableSerial.addAll(editItem?.serialNo ?? []);
        }

        availableSerial.addAll(selectedProduct.value?.serialNo ?? []);
        itemNameController.text = editItem?.productName ?? '';
        quantityController.text = editItem?.quantity.addCommaSeparator ?? "";
        freeQuantityController.text =
            editItem?.freeQuantity.addCommaSeparator ?? "";
        purchasePriceController.text =
            editItem?.purchasePrice.addCommaSeparator ?? "";
        salesPriceController.text = editItem?.salePrice.addCommaSeparator ?? "";
        dealerPriceController.text =
            editItem?.dealerPrice.addCommaSeparator ?? "";
        wholesalePriceController.text =
            editItem?.wholesalePrice.addCommaSeparator ?? "";

        discountSalesPriceController.text = (_isPercent ?? false)
            ? editItem?.discountInPercent?.toString() ?? ''
            : editItem?.discount?.addCommaSeparator ?? '';
        selectedDiscountType =
            (editItem?.isPercentDiscount ?? false) ? 'Percentage' : 'Fixed';
        selectedWarehouse = editItem?.warehouseId;
      }
    }
  }

  //--------Form Field Props---------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final itemNameController = TextEditingController();
  late final quantityController = TextEditingController();
  late final freeQuantityController = TextEditingController();
  late final purchasePriceController = TextEditingController();
  late final salesPriceController = TextEditingController();
  late final dealerPriceController = TextEditingController();
  late final wholesalePriceController = TextEditingController();
  late final discountSalesPriceController = TextEditingController();
  late final descriptionController = TextEditingController();
  //--------Form Field Props---------//

  //--------Get Product List---------//
  RxList<pslm.Product?> productList = RxList<pslm.Product?>([]);
  //--------Get Product List---------//

  //--------Selected Options---------//
  Rx<TransactionableProduct?> selectedProduct =
      Rx<TransactionableProduct?>(null);
  RxList<String> availableSerial = RxList(<String>[]);
  RxList<String> selectedSerial = RxList(<String>[]);
  RxList<String> availableFreeSerial = RxList(<String>[]);
  RxList<String> selectedFreeSerial = RxList(<String>[]);
  String? selectedDiscountType;
  int? selectedWarehouse;
  //--------Selected Options---------//

  //--------Handle Product Selection---------//
  TransactionableProduct? _handleConvertingItem(pslm.Product? product) {
    if (product == null) return null;

    final _isStandardProduct =
        product.productType?.trim().toLowerCase() == 'standard';

    final _stock = pdm.CustomVariation(
      color: pdc.ProductColor(id: product.colorId),
      size: pds.ProductSize(id: product.sizeId),
      weight: pdw.Weight(id: product.weightId),
      capacity: pdcp.Capacity(id: product.capacityId),
      type: pdT.Types(id: product.typeId),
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
      variationId: product.variationId,
      productName: product.name ?? '',
      quantity: product.quantity ?? 0,
      freeQuantity: product.freeQuantity ?? 0,
      purchasePrice: product.purchasePrice ?? 0,
      salePrice: product.salePrice ?? 0,
      wholesalePrice: product.wholesalePrice ?? 0,
      dealerPrice: product.dealerPrice ?? 0,
      productType: _isStandardProduct
          ? TransactionableProductType.STANDARD
          : TransactionableProductType.VARIATION,
      serialNo: product.serialNo ?? [],
      freeSerialNo: product.freeSerialNo ?? [],
      variation: [_stock],
      discount: product.discount,
      discountInPercent: product.discountPercent,
      isPercentDiscount: product.discountType?.trim().toLowerCase() == 'fixed',
      warehouseId: isEditMode ? product.warehouseId : null,
    );
  }

  void handleItemChanging(pslm.Product? product) {
    if (product == null) return;
    availableSerial.clear();
    selectedSerial.clear();
    availableFreeSerial.clear();
    selectedFreeSerial.clear();
    quantityController.clear();
    freeQuantityController.clear();

    itemNameController.text = product.name ?? '';
    purchasePriceController.text =
        product.purchasePrice?.addCommaSeparator ?? "";
    salesPriceController.text = product.salePrice?.addCommaSeparator ?? "";
    dealerPriceController.text = product.dealerPrice?.addCommaSeparator ?? "";
    wholesalePriceController.text =
        product.wholesalePrice?.addCommaSeparator ?? "";

    if (product.discountType != null) {
      final _isPercent = product.discountType?.trim().toLowerCase() != 'fixed';

      discountSalesPriceController.text =
          (_isPercent ? product.discountPercent : product.discount)
                  ?.addCommaSeparator ??
              '';
      selectedDiscountType = product.discountType?.trim();
    }

    availableSerial.addAll(product.serialNo ?? []);
    availableFreeSerial.addAll(product.freeSerialNo ?? []);
    selectedProduct(_handleConvertingItem(product));
  }

  void clearIfProductisNull(TransactionableProduct? item) {
    availableSerial.clear();
    selectedSerial.clear();
    if (item != null) return;

    quantityController.clear();
    freeQuantityController.clear();
    purchasePriceController.clear();
    salesPriceController.clear();
    dealerPriceController.clear();
    wholesalePriceController.clear();
    discountSalesPriceController.clear();
    descriptionController.clear();
  }

  num _calculateDiscount({
    required num basePrice,
    required num value,
    bool isPercent = false,
  }) {
    if (isPercent) {
      // If the discount is in percentage
      if (value >= 0 && value <= 100) {
        num _discountInCash = (value * basePrice) / 100;
        return _discountInCash;
      }
    } else {
      // If the discount is a fixed value
      if (value >= 0) {
        num _discountInPercent = (value / basePrice) * 100;
        return _discountInPercent;
      }
    }

    return 0;
  }

  void handleAddingProduct(TransactionableProduct? selectedItem) {
    if (selectedItem == null) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Please select a product first',
      );
      return;
    }

    bool _isPercentage = selectedDiscountType == 'Percentage';

    num _discountAmount = _calculateDiscount(
      basePrice:
          fromPurchase ? selectedItem.purchasePrice : selectedItem.salePrice,
      value: 0,
      isPercent: _isPercentage,
    );

    final _warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
      (_w) => _w.id == selectedWarehouse,
    );

    final _currentItem = selectedItem.copyWith(
      quantity: num.tryParse(quantityController.text.removeComma) ?? 0,
      freeQuantity: freeQuantityController.text.isEmpty
          ? 0
          : num.tryParse(freeQuantityController.text) ?? 0,
      purchasePrice:
          num.tryParse(purchasePriceController.text.removeComma) ?? 0,
      salePrice: num.tryParse(salesPriceController.text.removeComma) ?? 0,
      wholesalePrice:
          num.tryParse(wholesalePriceController.text.removeComma) ?? 0,
      dealerPrice: num.tryParse(dealerPriceController.text.removeComma) ?? 0,
      unit: selectedItem.unit,
      selectedSerialNo: selectedSerial,
      discount: _isPercentage
          ? _discountAmount
          : (num.tryParse(discountSalesPriceController.text.removeComma) ?? 0),
      discountInPercent: _isPercentage
          ? (num.tryParse(discountSalesPriceController.text.removeComma) ?? 0)
          : _discountAmount,
      isPercentDiscount: _isPercentage,
      warehouseId: selectedWarehouse,
      warehouseName: _warehouse?.name,
    );

    // Get the list of items
    final List<TransactionableProduct> _addedItemList =
        fromPurchase ? purchaseRepo.items : salesRepo.items;

    // Check if the item is already added
    final bool _alreadyAdded = _addedItemList.any(
      (element) {
        bool _matched = false;
        final _isVariationProduct =
            element.productType == TransactionableProductType.VARIATION;
        if (_isVariationProduct) {
          _matched = element.variationId == selectedItem.variationId;
        } else {
          _matched = element.productId == selectedItem.productId;
        }
        return _matched;
      },
    );

    // if (_currentItem.serialNo?.isNotEmpty ?? false) {
    //   final num _totalQTY = _currentItem.quantity + _currentItem.freeQuantity;

    //   if (_totalQTY > (_currentItem.selectedSerialNo ?? []).length) {
    //     showScaffoldToast(
    //       context: Get.context!,
    //       message: 'Please select ${_totalQTY} product serial numbers',
    //     );
    //     return;
    //   }
    // }

    // Return if the item is already added
    if (!isEditMode) {
      if (_alreadyAdded) {
        showScaffoldToast(
          context: Get.context!,
          message: 'Product already added.',
          duration: Duration(seconds: 5),
        );
        return;
      }
    }

    if (isEditMode) {
      int itemIndex = _addedItemList.indexOf(editItem!);
      _addedItemList[itemIndex] = _currentItem;
    } else {
      _addedItemList.add(_currentItem);
    }
    Get.back(closeOverlays: true);
  }
  //--------Handle Product Selection---------//

  //--------Handle Product Search---------//
  late Worker _worker;
  Rx<String?> searchKey = Rx<String?>(null);
  int? _prevWarehouseId;
  Future<void> handleSearch({String? query}) async {
    try {
      var _data = await productsRepo.searchProductList(
        searchQuery: query,
        perPage: 50,
        warehouseId: !fromPurchase ? _prevWarehouseId : null,
        filter: fromPurchase ? 'Purchase' : null,
      );

      if (_data == null) {
        productList([]);
        return;
      }
      productList(_data);
    } catch (error) {
      print('Error fetching customer list: $error');
      productList([]);
    }
  }
  //--------Handle Product Search---------//

  //--------Drawer Settings---------//
  final businessSettings = Get.find<BusinessSettingsRepository>();
  Future<void> handleSavingSettings({
    required bool isOpened,
    Function(String error)? onError,
  }) async {
    if (!isOpened) {
      try {
        String? _savedSettings = await businessSettings.updateBusinessSettings(
          settingsType: ABSettingsType.PRODUCT,
          settings: drawerSettings,
        );

        if (_savedSettings != null) {
          await onError?.call(_savedSettings);
        }
      } catch (error) {
        print(error);
        await onError?.call(
          'An unexpected error occurred while saving settings.',
        );
      }
    }
  }

  Map<String, Map<String, bool>> drawerSettings = {};

  List<String> fieldsNeeded = [
    'free_quantity',
    // 'serial_no',
    'description',
    'product_discount',
    'dealer_price',
    'wholesale_price',
  ];
  //--------Drawer Settings---------//

  @override
  void onInit() async {
    businessSettings.cloudSettings?.product?.toJson().forEach((key, value) {
      Map<String, Map<String, bool>> _temp = {};
      _temp[key] = {};
      value.forEach((innerKey, innerValue) {
        if (innerValue is bool) {
          _temp[key]?[innerKey] = innerValue;
        }
      });
      drawerSettings.addAll(_temp);
    });

    fromPurchase = Get.arguments?["fromPurchase"] ?? false;
    isEditMode = Get.arguments?['isEditMode'] ?? false;

    _prevWarehouseId = Get.arguments?['warehouseId'];
    if (!isEditMode) selectedWarehouse = _prevWarehouseId;

    _worker = debounce(
      searchKey,
      (callback) async {
        return await handleSearch(query: callback);
      },
      time: const Duration(milliseconds: 350),
    );
    await warehouseRepo.getWarehouseList();
    // productList(await productsRepo.searchProductList());
    await checkIfEditMode(isEditMode).then((value) => update());
    await handleSearch();

    super.onInit();
  }

  @override
  void onClose() {
    _worker.dispose();
    super.onClose();
  }
}
