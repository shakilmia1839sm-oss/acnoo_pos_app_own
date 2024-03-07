import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/products/product_search_list_model.dart'
    as pslm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class AddItemsController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final productsRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;

  bool isEditMode = false;
  TransactionableProduct? editItem;
  bool fromPurchase = true;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      availableSerial.clear();
      selectedSerial.clear();
      // If in edit mode, try to get the value associated with the key
      editItem = Get.arguments?["item"];
      if (editItem != null && editItem is TransactionableProduct) {
        bool? _isPercent = editItem?.isPercentDiscount;
        var _baseProduct = productList.firstWhereOrNull(
          (element) => element?.id == int.tryParse(editItem?.productId ?? ''),
        );
        selectedProduct(_handleConvertingItem(_baseProduct));

        availableSerial.addAll(selectedProduct.value?.serialNo ?? []);
        selectedSerial.addAll(selectedProduct.value?.selectedSerialNo ?? []);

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
      }
    }
  }

  //--------Form Field Props---------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController itemNameController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController freeQuantityController = TextEditingController();
  final TextEditingController purchasePriceController = TextEditingController();
  final TextEditingController salesPriceController = TextEditingController();
  final TextEditingController dealerPriceController = TextEditingController();
  final TextEditingController wholesalePriceController =
      TextEditingController();
  final TextEditingController discountSalesPriceController =
      TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  //--------Form Field Props---------//

  //--------Get Product List---------//
  RxList<pslm.Product?> productList = RxList<pslm.Product?>([]);
  //--------Get Product List---------//

  //--------Selected Options---------//
  Rx<TransactionableProduct?> selectedProduct =
      Rx<TransactionableProduct?>(null);
  RxList<String> availableSerial = RxList(<String>[]);
  RxList<String> selectedSerial = RxList(<String>[]);
  String? selectedDiscountType;
  //--------Selected Options---------//

  //--------Handle Product Selection---------//
  TransactionableProduct? _handleConvertingItem(pslm.Product? product) {
    if (product == null) return null;

    return TransactionableProduct(
      productId: product.id.toString(),
      productName: product.name ?? '',
      quantity: product.quantity ?? 0,
      freeQuantity: product.freeQuantity ?? 0,
      purchasePrice: product.purchasePrice ?? 0,
      salePrice: product.salePrice ?? 0,
      wholesalePrice: product.wholesalePrice ?? 0,
      dealerPrice: product.dealerPrice ?? 0,
      // unit: product.unit,
      serialNo: product.serialNo ?? [],
    );
  }

  void handleItemChanging(pslm.Product? product) {
    if (product == null) return;
    availableSerial.clear();
    selectedSerial.clear();
    quantityController.clear();
    freeQuantityController.clear();

    itemNameController.text = product.name ?? '';
    purchasePriceController.text =
        "${product.purchasePrice?.addCommaSeparator ?? ""}";
    salesPriceController.text = "${product.salePrice?.addCommaSeparator ?? ""}";
    dealerPriceController.text =
        "${product.dealerPrice?.addCommaSeparator ?? ""}";
    wholesalePriceController.text =
        "${product.wholesalePrice?.addCommaSeparator ?? ""}";
    discountSalesPriceController.text =
        "${product.discount?.addCommaSeparator ?? ""}";
    selectedDiscountType = product.discountType?.trim() ?? 'Percentage';

    availableSerial.addAll(product.serialNo ?? []);

    selectedProduct(_handleConvertingItem(product));

    print("Product Cash Discount:${product.discount}");
    print("Product Percent Discount:${product.discountPercent}");
    print("TProduct Discount:${selectedProduct.value?.productName}");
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
    );

    // Get the list of items
    final List<TransactionableProduct> _addedItemList =
        fromPurchase ? purchaseRepo.items : salesRepo.items;

    // Check if the item is already added
    final bool _alreadyAdded = _addedItemList.any(
      (element) => element.productId == _currentItem.productId,
    );

    if (_currentItem.serialNo?.isNotEmpty ?? false) {
      final num _totalQTY = _currentItem.quantity + _currentItem.freeQuantity;

      if (_totalQTY > (_currentItem.selectedSerialNo ?? []).length) {
        showScaffoldToast(
          context: Get.context!,
          message: 'Please select ${_totalQTY} product serial numbers',
        );
        return;
      }
    }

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

    // Check if serial numbers are selected
    // if(!fromPurchase && selecte)

    if (isEditMode) {
      int itemIndex = _addedItemList.indexOf(editItem!);
      _addedItemList[itemIndex] = _currentItem;
    } else {
      _addedItemList.add(_currentItem);
    }
    Get.back();
  }
  //--------Handle Product Selection---------//

  //--------Handle Product Search---------//
  late Worker _worker;
  Rx<String?> searchKey = Rx<String?>(null);
  Future<void> handleSearch({String? query}) async {
    try {
      var _data = await productsRepo.searchProductList(
        searchQuery: query,
        perPage: 50,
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
        // if (_fieldsNeeded.contains(innerKey)) {
        if (innerValue is bool) {
          _temp[key]![innerKey] = innerValue;
        }
        // }
      });
      drawerSettings.addAll(_temp);
    });

    await productsRepo.searchProductList();
    fromPurchase = Get.arguments["fromPurchase"] ?? false;
    isEditMode = Get.arguments['isEditMode'] ?? false;
    // productList(await productsRepo.searchProductList());

    await handleSearch().then(
      (value) async =>
          await checkIfEditMode(isEditMode).then((value) => update()),
    );
    _worker = debounce(
      searchKey,
      (callback) {
        print(callback);
        return handleSearch(query: callback);
      },
      time: const Duration(milliseconds: 350),
    );

    super.onInit();
  }

  @override
  void onClose() {
    _worker.dispose();
    super.onClose();
  }
}
