import 'package:electronics_pos/app/data/business/sales/sale/sales_repo.dart';
import 'package:electronics_pos/app/data/products/products/products_model.dart';
import 'package:electronics_pos/app/data/products/purchase/add_purchase_model.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';

class AddItemsController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final productsRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;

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
    serialNumbers.addAll(product?.serialNo ?? []);
    itemNameController.text = product?.name ?? '';
    purchasePriceController.text = "${product?.purchasePrice ?? ""}";
    salesPriceController.text = "${product?.salePrice ?? ""}";
    dealerPriceController.text = "${product?.dealerPrice ?? ""}";
    wholesalePriceController.text = "${product?.wholesalePrice ?? ""}";
    discountSalesPriceController.text = "${product?.discount ?? ""}";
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
        serialNo: fromPurchase ? serialNumbers : saleSerialNumbers,
        unit: product.unit,
        discountInPercent: int.parse(
          discountSalesPriceController.text.isEmpty
              ? "0"
              : discountSalesPriceController.text,
        ),

        //TODO:Fix variation later

        // variation: product.
      );

      final bool alreadyAdded =
          (fromPurchase ? purchaseRepo.items : salesRepo.items).any((element) {
        return element.productId == item.productId;
      });

      if (!alreadyAdded) {
        (fromPurchase ? purchaseRepo.items : salesRepo.items).add(item);
        Get.back();
      } else {
        showScaffoldToast(
            context: Get.context!,
            message: 'Product already added. Want to update?',
            duration: Duration(seconds: 5),
            action: SnackBarAction(
              label: 'Yes',
              textColor: AcnooAppColors.kPrimary,
              backgroundColor: AcnooAppColors.kWhite,
              onPressed: () {
                final int index =
                    (fromPurchase ? purchaseRepo.items : salesRepo.items)
                        .indexWhere(
                  (element) => element.productId == item.productId,
                );
                if (index != -1) {
                  (fromPurchase ? purchaseRepo.items : salesRepo.items)[index] =
                      item;
                  Get.closeCurrentSnackbar().then((value) => Get.back());
                }
              },
            ));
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
    fromPurchase = Get.arguments["fromPurchase"] ?? false;
    await getProducts().then((value) => update());
    super.onInit();
  }
}
