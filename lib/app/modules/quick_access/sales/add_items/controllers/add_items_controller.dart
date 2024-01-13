import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/products/products_model.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/purchase/add_purchase_model.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class AddItemsController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final productsRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;

  bool isEditMode = false;
  PurchaseItem? editItem;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      editItem = Get.arguments?["item"];
      if (editItem != null && editItem is PurchaseItem) {
        selectedProduct(
          productsRepo.productList.firstWhere(
            (element) => element.id == int.parse(editItem!.productId),
          ),
        );

        handleItemChanging(selectedProduct.value);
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

        serialNumbers = fromPurchase
            ? (editItem?.serialNo ?? [])
            : (selectedProduct.value?.serialNo ?? []);

        saleSerialNumbers = fromPurchase ? [] : (editItem?.serialNo ?? []);
      }
    }
  }

  RxBool isLoading = false.obs;
  Future<void> getProducts() async {
    isLoading(true);
    bool complete = await productsRepo.getProductList();
    complete ? isLoading(false) : isLoading(true);
  }

  bool fromPurchase = true;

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

  List<String> serialNumbers = <String>[];
  List<String> saleSerialNumbers = <String>[];

  void handleItemChanging(Product? product) {
    serialNumbers.clear();
    selectedProduct(product);
    !fromPurchase ? serialNumbers.addAll(product?.serialNo ?? []) : null;
    itemNameController.text = product?.name ?? '';
    purchasePriceController.text =
        "${product?.purchasePrice?.addCommaSeparator ?? ""}";
    salesPriceController.text =
        "${product?.salePrice?.addCommaSeparator ?? ""}";
    dealerPriceController.text =
        "${product?.dealerPrice?.addCommaSeparator ?? ""}";
    wholesalePriceController.text =
        "${product?.wholesalePrice?.addCommaSeparator ?? ""}";
    discountSalesPriceController.text =
        "${product?.discount?.addCommaSeparator ?? ""}";
    selectedDiscountType = product?.discountType ?? 'Percentage';
  }

  //--------Selected Options--------//
  Rx<Product?> selectedProduct = Rx<Product?>(null);
  String? selectedDiscountType;

  void handleAddingProduct(Product? product) {
    if (product == null) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Please select a product first',
      );
      return;
    }

    final item = PurchaseItem(
      productId: product.id.toString(),
      productName: product.name ?? '',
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
      serialNo: fromPurchase ? serialNumbers : saleSerialNumbers,
      unit: product.unit,
      discountInPercent: int.parse(
        discountSalesPriceController.text.isEmpty
            ? "0"
            : discountSalesPriceController.text.removeComma,
      ),
    );

    final List<PurchaseItem> itemList =
        fromPurchase ? purchaseRepo.items : salesRepo.items;

    final bool alreadyAdded = itemList.any((element) {
      return element.productId == item.productId;
    });

    if (!isEditMode) {
      if (alreadyAdded) {
        showScaffoldToast(
          context: Get.context!,
          message: 'Product already added.',
          duration: Duration(seconds: 5),
        );
        return;
      }
    }

    if (product.serialNo!.isNotEmpty ||
        (editItem?.serialNo?.isNotEmpty ?? false)) {
      if (item.serialNo == null || item.serialNo!.isEmpty) {
        showScaffoldToast(
          context: Get.context!,
          message: 'Please select serial numbers.',
        );
        return;
      }
      if (item.serialNo!.length !=
          int.parse(quantityController.text) +
              (int.tryParse(freeQuantityController.text) ?? 0)) {
        showScaffoldToast(
          context: Get.context!,
          message:
              'Please select ${int.parse(quantityController.text) + (int.tryParse(freeQuantityController.text) ?? 0)} serial numbers',
        );
        return;
      }
    }

    if (isEditMode) {
      int itemIndex = itemList.indexOf(editItem!);
      itemList[itemIndex] = item;
    } else {
      itemList.add(item);
    }
    Get.back();
  }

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
    await getProducts().then((value) => update());
    super.onInit();
  }

  @override
  void onReady() async {
    checkIfEditMode(isEditMode).then((value) => update());
    super.onReady();
  }
}
