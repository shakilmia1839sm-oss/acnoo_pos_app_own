import 'package:electronics_pos/app/data/products/products/products_model.dart';
import 'package:electronics_pos/app/data/products/purchase/add_purchase_model.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/purchase/add_purchase_repo.dart';

class AddItemsController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final productsRepo = ProductRepoSingleton.instance;
  final addPurchaseRepo = AddPurchaseRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getProducts() async {
    isLoading(true);
    bool complete = await productsRepo.getProductList();
    complete ? isLoading(false) : isLoading(true);
  }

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

  void handleItemChanging(Product? product) {
    selectedProduct(product);
    itemNameController.text = product?.name ?? '';
    purchasePriceController.text = "${product?.purchasePrice ?? 0}";
    salesPriceController.text = "${product?.salePrice ?? 0}";
    dealerPriceController.text = "${product?.dealerPrice ?? 0}";
    wholesalePriceController.text = "${product?.wholesalePrice ?? 0}";
    discountSalesPriceController.text = "${product?.discount ?? 0}";
    selectedDiscountType = product?.discountType ?? 'Percentage';
  }

  //--------Selected Options--------//
  Rx<Product?> selectedProduct = Rx<Product?>(null);
  String? selectedDiscountType;

  void handleAddingProduct(Product? product) {
    if (product != null) {
      final item = PurchaseItem(
        productId: product.id.toString(),
        productName: product.name ?? '',
        quantity: quantityController.text,
        freeQuantity: freeQuantityController.text.isEmpty
            ? "0"
            : freeQuantityController.text,
        purchasePrice: purchasePriceController.text,
        salePrice: salesPriceController.text,
        wholesalePrice: wholesalePriceController.text,
        dealerPrice: dealerPriceController.text,
        serialNo: product.serialNo ?? [],
        unit: product.unit,
        discountInPercent: int.parse(
          discountSalesPriceController.text.isEmpty
              ? "0"
              : discountSalesPriceController.text,
        ),

        //TODO:Fix variation later

        // variation: product.
      );

      final bool alreadyAdded = addPurchaseRepo.items.any((element) {
        return element.productId == item.productId;
      });

      if (!alreadyAdded) {
        addPurchaseRepo.items.add(item);
        Get.back();
      } else {
        showScaffoldToast(
          context: Get.context!,
          message: 'Product already added to list',
        );
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'Please select a product first',
      );
    }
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
    await getProducts().then((value) => update());
    super.onInit();
  }
}
