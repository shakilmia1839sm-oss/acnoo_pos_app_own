import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/products/products_model.dart'
    as productsModel;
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
        selectedProduct(
          fromPurchase
              ? editItem?.copyWith(selectedSerialNo: editItem?.serialNo)
              : editItem,
        );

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
  RxList<productsModel.Product> productList = RxList<productsModel.Product>([]);

  // ignore: unused_field
  late final Worker _debounceWorker;
  Rx<String?> searchKey = Rx<String?>(null);
  Future<void> getProductList({String? query}) async {
    try {
      var _data = await productsRepo.searchProductList(
        searchQuery: query,
        perPage: 25,
      );

      if (_data == null) {
        productList([]);
        return;
      }

      var _dataList = _data["data"] as productsModel.ProductsModel?;

      productList(_dataList?.data?.products?.data ?? <productsModel.Product>[]);
    } catch (error) {
      print('Error fetching product list: $error');
      productList([]);
    }
  }
  //--------Get Product List---------//

  //--------Selected Options---------//
  Rx<TransactionableProduct?> selectedProduct =
      Rx<TransactionableProduct?>(null);
  RxList<String> availableSerial = RxList(<String>[]);
  RxList<String> selectedSerial = RxList(<String>[]);
  String? selectedDiscountType;
  //--------Selected Options---------//

  //--------Handle Product Selection---------//
  TransactionableProduct _handleConvertingItem(productsModel.Product product) =>
      TransactionableProduct(
        productId: product.id.toString(),
        productName: product.name ?? '',
        quantity: product.quantity ?? 0,
        freeQuantity: product.freeQuantity ?? 0,
        purchasePrice: product.purchasePrice ?? 0,
        salePrice: product.salePrice ?? 0,
        wholesalePrice: product.wholesalePrice ?? 0,
        dealerPrice: product.dealerPrice ?? 0,
        unit: product.unit,
        serialNo: product.serialNo ?? [],
      );

  void handleItemChanging(productsModel.Product? product) {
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
    selectedDiscountType = product.discountType ?? 'Percentage';

    availableSerial.addAll(product.serialNo ?? []);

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

  void handleAddingProduct(TransactionableProduct? selectedItem) {
    if (selectedItem == null) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Please select a product first',
      );
      return;
    }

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
      discountInPercent: int.parse(
        discountSalesPriceController.text.isEmpty
            ? "0"
            : discountSalesPriceController.text.removeComma,
      ),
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

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Items Section': {
      'Item Name': true.obs,
      'Quantity': true.obs,
      "Free Items Quantity": true.obs,
      'Description': false.obs,
    },
    'Items Price': {
      "Sales Price": true.obs,
      "Discount sales price": true.obs,
      "Purchase Price": true.obs,
      "Dealer Price": true.obs,
      "Wholesale Price": true.obs,
      "Tax Rate": true.obs,
    },
  };

  @override
  void onInit() async {
    fromPurchase = Get.arguments["fromPurchase"] ?? false;
    isEditMode = Get.arguments['isEditMode'] ?? false;
    await checkIfEditMode(isEditMode).then((value) => update());

    await getProductList();
    //------------------Search Debouncer-------------------//
    _debounceWorker = debounce(
      searchKey,
      (callback) async => await getProductList(query: callback),
      time: Duration(milliseconds: 300),
    );
    //------------------Search Debouncer-------------------//

    super.onInit();
  }
}
