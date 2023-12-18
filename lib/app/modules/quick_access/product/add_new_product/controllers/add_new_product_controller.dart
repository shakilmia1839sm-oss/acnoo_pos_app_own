import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'package:electronics_pos/app/data/products/category/categories_repo.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:electronics_pos/app/data/products/warehouse/warehouse_repo.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';

import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/products/products_model.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';
import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/products/brands/brands_model.dart' as brand;
import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';

class AddNewProductController extends GetxController
    with GetTickerProviderStateMixin {
  final apiConf = AcnooAppApi();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void addToList() {
    dataList.add(CustomVariation(quantity: 0, colorID: 0, sizeID: 0));
    update();
  }

  Rx<String?> selectedPurchasePrice = Rx<String?>(null);
  Rx<String?> selectedSalesPrice = Rx<String?>(null);
  Rx<String?> selectedDiscountType = Rx<String?>(null);
  Rx<String?> selectedWholesalePrice = Rx<String?>(null);

  List<int> variationIndex = [];
  var variationList = 1.obs;

  bool validateVariation() {
    variationIndex.clear();
    for (int i = 0; i < dataList.length; i++) {
      if (dataList[i].quantity <= 0) {
        variationIndex.add(i);
      }
    }

    update();
    return variationIndex.isEmpty;
  }

  List<CustomVariation> dataList = [
    CustomVariation(quantity: 0),
  ];

  bool isEditMode = false;
  Product? editProductValue;
  RxList<String> oldImages = <String>[].obs;
  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editProductValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is Product) {
        editProductValue = argumentValue;

        //Basic Product Info
        productNameController.text = editProductValue?.name ?? '';
        selectedCategory(editProductValue?.productCategoryId);
        articleCodeController.text = editProductValue?.skuCode ?? '';
        selectedBrand(editProductValue?.brandId);

        if (editProductValue?.image != null) {
          for (var image in editProductValue!.image!) {
            oldImages.add(image);
          }
        }

        //Product Stock Info
        productQtyController.text = editProductValue?.quantity.toString() ?? '';
        freeQtyController.text =
            editProductValue?.freeQuantity.toString() ?? '';
        lowStockController.text =
            editProductValue?.lowQuantity.toString() ?? '';
        serialNumbers = editProductValue?.serialNo ?? [];
        selectedUnit(editProductValue?.unitId);

        selectedWarehouse(editProductValue?.warehouseId);

        //Product Pricing Info
        purchasePriceController.text =
            editProductValue?.purchasePrice.toString() ?? '';
        salesPriceController.text =
            editProductValue?.salePrice.toString() ?? '';
        discountSalesPriceController.text =
            editProductValue?.discount.toString() ?? '';
        dealerPriceController.text =
            editProductValue?.dealerPrice.toString() ?? '';
        wholeSalePriceController.text =
            editProductValue?.wholesalePrice.toString() ?? '';
      }
    }
  }

  //----------API Data Repo---------//
  final productRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final brandRepo = BrandRepositorySingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;
  final productColorRepo = ProductColorRepoSingleton.instance;
  final productSizeRepo = ProductSizesRepoSingleton.instance;
  //----------API Data Repo---------//

  //Fetch Data From Repo
  RxBool isLoading = false.obs;
  Future<void> fetchRepoData() async {
    isLoading(true);
    bool isComplete = await categoryRepo.getCategoryList();
    isComplete ? isLoading(false) : isLoading(true);
    update();

    await brandRepo.getBrandList() &&
        await unitRepo.getUnitList() &&
        await warehouseRepo.getWarehouseList() &&
        await productColorRepo.getColorList() &&
        await productSizeRepo.getSizeList();

    update();
  }

  //Stock & Pricing Tab Controller
  late TabController tabController;

  //----------Product Image Picker----------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  RxList<File?> productImages = <File?>[].obs;

  Future<void> addProductImage(bool isCamera) async {
    if (isCamera) {
      final File? image = await imagePickerController.cameraImage();
      if (image != null) {
        productImages.add(image);
      }
    } else {
      // final List<File?>? images =
      //     await imagePickerController.pickMultipleImages();

      // if (images != null && images.isNotEmpty) {
      //   productImages.addAll(images);
      // }
      final File? image = await imagePickerController.galleryImage();
      if (image != null) {
        productImages.add(image);
      }
    }
    update();
  }

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Items Section': {
      "Item Category": true.obs,
      "Description": false.obs,
      "Brand": false.obs,
      "Barcode scanning for items": false.obs,
    },
    'Items Stock': {
      "Quantity": true.obs,
      "Serial No": false.obs,
      "Free Items Qty": false.obs,
      "Product Units": false.obs,
      "Warehouse": false.obs,
      "Low Stock QTY": false.obs,
      "Expire Date": false.obs,
      "Manufacture": false.obs,
      "Manufacturing Date": false.obs,
    },
    'Items Variation': {
      "Variation": false.obs,
      "Size": false.obs,
      "Color": false.obs,
      "Weight": false.obs,
      "Capacity": false.obs,
      "Type": false.obs,
      "Warranty": false.obs,
      "Model": false.obs,
      "Low Stock": false.obs,
      "Expire Date": false.obs,
    },
    'Items Price': {
      "Sale Price": true.obs,
      "Purchase Price": true.obs,
      "Discount Sales Price": false.obs,
      "Dealer Price": false.obs,
      "Wholesale Price": false.obs,
    },
    'Taxes & Discount': {
      "Sale Price Tax": true.obs,
      "Purchase Price Tax": true.obs,
      "Dealer Price Tax": true.obs,
      "Wholesale Price Tax": true.obs,
      // "Tax Rate": false.obs,
    },
  };
  List<String> barcodeScannerType = [
    "USB Scanner",
    "Phone camera",
  ];
  RxString selectedBarcodeScannerType = ''.obs;
  List<String> warrantyDuration = [
    "7 Days",
    "1  Month",
    "3 Month",
    "6 Month",
    "1 Year",
    "3 Years",
    "5 Years",
  ];

  //----------Form Field Controllers------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController productNameController = TextEditingController();
  final TextEditingController articleCodeController = TextEditingController();
  final TextEditingController modelNameController = TextEditingController();
  final TextEditingController productWeightController = TextEditingController();
  final TextEditingController productSizeController = TextEditingController();
  final TextEditingController productColorController = TextEditingController();
  final TextEditingController productCapacityController =
      TextEditingController();
  final TextEditingController productTypeController = TextEditingController();
  final TextEditingController productQtyController = TextEditingController();
  final TextEditingController freeQtyController = TextEditingController();
  final TextEditingController lowStockController = TextEditingController();
  final TextEditingController serialNumberController = TextEditingController();
  final TextEditingController expireDateController = TextEditingController();
  final TextEditingController manufactureController = TextEditingController();
  final TextEditingController manufacturingDateController =
      TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController purchasePriceController = TextEditingController();
  final TextEditingController salesPriceController = TextEditingController();
  final TextEditingController discountSalesPriceController =
      TextEditingController();
  final TextEditingController dealerPriceController = TextEditingController();
  final TextEditingController wholeSalePriceController =
      TextEditingController();
  final TextEditingController variationQtyController = TextEditingController();

  //-----------Selected Options-----------//
  Rx<int?> selectedCategory = Rx<int?>(null);
  Rx<int?> selectedBrand = Rx<int?>(null);
  Rx<int?> selectedBrandModel = Rx<int?>(null);
  Rx<int?> selectedUnit = Rx<int?>(null);
  Rx<int?> selectedWarehouse = Rx<int?>(null);
  Rx<String?> selectedProductType = Rx<String?>('Standard');
  Rx<int?> selectedWarranty = Rx<int?>(null);

  List<String> serialNumbers = <String>[];
  RxList<brand.Model> brandModel = <brand.Model>[].obs;
  RxList<CustomVariation> variations = <CustomVariation>[].obs;

  getModels(int id) {
    print(id);
    selectedBrandModel(null);
    brandRepo.brands.forEach((element) {
      print(element.models?.length);
      if (element.id == id) {
        brandModel.value = element.models ?? [];
      }
    });
    brandModel.refresh();
  }

  void handleAddingVariation(
      {int? colorID, int? sizeID, required String quantity}) {
    if (colorID == null && quantity.isEmpty ||
        sizeID == null && quantity.isEmpty) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Color or Size with Quantity is required',
      );
    }
  }

  //-----------Selected Options-----------//

  Future<void> handleAddProduct({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }
    await Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await productRepo.addProduct(
          productName: productNameController.text,
          productCategoryID: selectedCategory.value!.toString(),
          brandID: selectedBrand.value?.toString(),
          pModelID: modelNameController.text,
          unitID: selectedUnit.value?.toString(),
          warehouseID: selectedWarehouse.value?.toString(),
          serialNo: serialNumbers.isNotEmpty ? serialNumbers : null,
          skuCode: articleCodeController.text,
          quantity: productQtyController.text,
          freeQuantity: freeQtyController.text,
          lowQuantity: lowStockController.text,
          purchasePrice: purchasePriceController.text,
          salePrice: salesPriceController.text,
          dealerPrice: dealerPriceController.text,
          wholesalePrice: wholeSalePriceController.text,
          discountType: selectedDiscountType.value,
          discount: discountSalesPriceController.text,
          // warranty: selectedWarranty,
          manufacturer: manufactureController.text,
          capacity: productCapacityController.text,
          variations: dataList,
          // ignore: invalid_use_of_protected_member
          images: productImages.value,
        );

        if (result != null) {
          if (result['statusCode'] != 201) {
            showScaffoldToast(
              context: Get.context!,
              message: result['message']!['message'],
            );
          } else {
            await productRepo.updateProductList().then((value) => Get.back());
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  Future<void> handleEditing({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }
    await Get.showOverlay(
      asyncFunction: () async {
        print('inage: ${oldImages.toString()}');
        Map<String, dynamic>? result = await productRepo.editProduct(
          productID: editProductValue!.id!,
          productName: productNameController.text,
          productCategoryID: selectedCategory.value!.toString(),
          brandID: selectedBrand.value?.toString(),
          pModelID: modelNameController.text,
          unitID: selectedUnit.value?.toString(),
          warehouseID: selectedWarehouse.value?.toString(),
          serialNo: serialNumbers.isNotEmpty ? serialNumbers : null,
          skuCode: articleCodeController.text,
          quantity: productQtyController.text,
          freeQuantity: freeQtyController.text,
          lowQuantity: lowStockController.text,
          purchasePrice: purchasePriceController.text,
          salePrice: salesPriceController.text,
          dealerPrice: dealerPriceController.text,
          wholesalePrice: wholeSalePriceController.text,
          discountType: selectedDiscountType.value,
          discount: discountSalesPriceController.text,
          // warranty: selectedWarranty,
          manufacturer: manufactureController.text,
          capacity: productCapacityController.text,
          variations: dataList,
          // ignore: invalid_use_of_protected_member
          images: productImages.value,
          oldImages: oldImages,
        );

        if (result != null) {
          if (result['statusCode'] != 200) {
            showScaffoldToast(
              context: Get.context!,
              message: result['message']?['message'] ?? 'Something went wrong',
            );
          } else {
            await productRepo.updateProductList().then((value) => Get.back());
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  @override
  void onInit() async {
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() => update());
    selectedBarcodeScannerType.value = barcodeScannerType.first;

    isEditMode = Get.arguments['isEditMode'] ?? false;
    checkIfEditMode(isEditMode).then((value) => update());

    await fetchRepoData().then((value) => update());

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }
}
