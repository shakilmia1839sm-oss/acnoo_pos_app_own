import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/capacity/capacities_model.dart' as cp;
import '../../../../../data/products/capacity/capacity_repo.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/colors/colors_model.dart';
import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/product_brand_model/product_brand_model_model.dart'
    as brandModel;
import '../../product_list/controllers/product_list_controller.dart';
import '../../../../../data/products/product_brand_model/product_brand_model_repo.dart';
import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/sizes/sizes_model.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';
import '../../../../../data/products/types/types_model.dart';
import '../../../../../data/products/types/types_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/warranty/warranty_repo.dart';
import '../../../../../data/products/weight/weight_repo.dart';
import '../../../../../data/products/weight/weights_mode.dart' as wm;
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class AddNewProductController extends GetxController
    with GetTickerProviderStateMixin {
  //----------API Data Providers---------//
  final productRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final brandRepo = BrandRepositorySingleton.instance;
  final brandModelRepo = ProductBrandModelRepositorySingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;
  final productColorRepo = ProductColorRepoSingleton.instance;
  final productSizeRepo = ProductSizesRepoSingleton.instance;
  final productWeightRepo = ProductWeightRepoSingleton.instance;
  final productCapacityRepo = ProductCapacityRepoSingleton.instance;
  final productTypeRepo = ProductTypeRepoSingleton.instance;
  final productWarrantyRepo = ProductWarrantyRepoSingleton.instance;
  var productColor = <ProductColor>[].obs;
  Future<bool> updateColorList() async {
    productColorRepo.fetchColors().then((value) {
      productColor.clear();
      productColor.value = value;
      productColor.refresh();
      update();
    });
    return true;
  }

  List<num> deletedIndex = [];
  List<num> variationQuantity = [];
  List<ProductColor> colorList = [];
  List<ProductSize> sizeList = [];
  List<wm.Weight> weightList = [];
  List<cp.Capacity> capacityList = [];
  List<Types> typeList = [];

  RxBool isLoading = false.obs;
  Future<void> fetchRepoData() async {
    isLoading(true);

    // Loading Repos that are required immediately
    bool isComplete = await categoryRepo.getCategoryList();
    isComplete ? isLoading(false) : isLoading(true);
    update();

    await brandModelRepo.getProductBrandModelList() &&
        await brandRepo.getBrandList() &&
        await unitRepo.getUnitList() &&
        await warehouseRepo.getWarehouseList() &&
        await updateColorList() &&
        await productWeightRepo.getWeightList() &&
        await productSizeRepo.getSizeList() &&
        await productTypeRepo.getTypeList() &&
        await productSizeRepo.getSizeList() &&
        await productWarrantyRepo.getWarrantyList();
    update();
  }
  //----------API Data Providers---------//

  //-----------Providers----------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  //-----------Providers----------//

  final apiConf = AcnooAppApi();

  //----------UI Props---------//
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late TabController tabController;
  //----------UI Props---------//

  //----------Product Image Picker----------//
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
  //----------Product Image Picker----------//

  //-------------Product Editing Functions-------------//
  bool isEditMode = false;
  productsModel.Product? editProductValue;
  RxList<String> oldImages = <String>[].obs;
  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editProductValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is productsModel.Product) {
        editProductValue = argumentValue;

        //Basic Product Info
        productNameController.text = editProductValue?.name ?? '';

        articleCodeController.text = editProductValue?.skuCode ?? '';

        categoryRepo.getCategoryList().then(
              (value) => selectedCategory(editProductValue?.productCategoryId),
            );
        brandRepo.getBrandList().then(
              (value) => selectedBrand(editProductValue?.brandId),
            );
        brandModelRepo.getProductBrandModelList().then(
              (value) => selectedBrandModel(editProductValue?.pModelId),
            );
        productWarrantyRepo.getWarrantyList().then(
              (value) => selectedWarranty(editProductValue?.warrantyId),
            );
        unitRepo.getUnitList().then(
              (value) => selectedUnit(editProductValue?.unitId),
            );
        warehouseRepo.getWarehouseList().then(
              (value) => selectedWarehouse(editProductValue?.warehouseId),
            );

        if (editProductValue?.image != null) {
          for (var image in editProductValue!.image!) {
            oldImages.add(image);
          }
        }

        //Product Stock Info
        productQtyController.text =
            editProductValue?.quantity?.addCommaSeparator ?? '';
        freeQtyController.text =
            editProductValue?.freeQuantity?.addCommaSeparator ?? '';
        lowStockController.text =
            editProductValue?.lowQuantity?.addCommaSeparator ?? '';
        serialNumbers = editProductValue?.serialNo ?? [];

        if (editProductValue?.expireDate != null) {
          expireDateController.text =
              DateFormat('dd/MM/yyyy').format(editProductValue!.expireDate!);
        }
        manufactureController.text = editProductValue?.manufacturer ?? '';

        if (editProductValue?.manufacturerDate != null) {
          manufacturingDateController.text = DateFormat('dd/MM/yyyy')
              .format(editProductValue!.manufacturerDate!);
        }
        descriptionController.text = editProductValue?.description ?? '';

        //Product Pricing Info
        purchasePriceController.text =
            editProductValue?.purchasePrice?.addCommaSeparator ?? '';
        salesPriceController.text =
            editProductValue?.unitPrice?.addCommaSeparator ?? '';

        selectedDiscountType(editProductValue?.discountType);

        discountController.text = selectedDiscountType.value == "Fixed"
            ? (editProductValue?.discount?.addCommaSeparator ?? "")
            : (editProductValue?.discountPercent?.addCommaSeparator ?? "");

        dealerPriceController.text =
            editProductValue?.dealerPrice?.addCommaSeparator ?? '';
        wholeSalePriceController.text =
            editProductValue?.wholesalePrice?.addCommaSeparator ?? '';
      }
    }
  }
  //-------------Product Editing Functions-------------//

  //-------------Form Fields Props-------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController productNameController =
      TextEditingController();

  late final TextEditingController articleCodeController =
      TextEditingController();

  // Product Stock Info
  late final TextEditingController productQtyController =
      TextEditingController();
  late final TextEditingController freeQtyController = TextEditingController();
  late final TextEditingController lowStockController = TextEditingController();

  late final TextEditingController manufactureController =
      TextEditingController();
  late final TextEditingController expireDateController =
      TextEditingController();
  late final TextEditingController manufacturingDateController =
      TextEditingController();
  late final TextEditingController descriptionController =
      TextEditingController();
  // Product Stock Info

  // Product Pricing Info
  late final TextEditingController purchasePriceController =
      TextEditingController();
  late final TextEditingController salesPriceController =
      TextEditingController();
  late final TextEditingController discountController = TextEditingController();
  late final TextEditingController dealerPriceController =
      TextEditingController();
  late final TextEditingController wholeSalePriceController =
      TextEditingController();
  // Product Pricing Info

  //------Selected Options-------//
  // Basic Info
  Rx<num?> selectedCategory = Rx<num?>(null);
  Rx<String?> selectedProductType = Rx<String?>('Standard');
  Rx<num?> selectedBrand = Rx<num?>(null);
  Rx<num?> selectedBrandModel = Rx<num?>(null);
  Rx<num?> selectedWarranty = Rx<num?>(null);

  List<brandModel.BrandModel> getBrandModelList(num? brandID) {
    if (brandID == null) return [];

    var _tempList = brandModelRepo.productBrandModels
        .where((element) => element.brandId == brandID)
        .toList();

    return _tempList;
  }
  // Basic Info

  // Stock Info
  Rx<num?> selectedUnit = Rx<num?>(null);
  Rx<num?> selectedWarehouse = Rx<num?>(null);
  List<String> serialNumbers = <String>[];
  RxList<productsModel.CustomVariation> variations =
      <productsModel.CustomVariation>[].obs;
  // Stock Info

  // Pricing Info
  Rx<String?> selectedPurchasePrice = Rx<String?>(null);
  Rx<String?> selectedSalesPrice = Rx<String?>(null);
  Rx<String?> selectedDiscountType = Rx<String?>('Percentage');
  Rx<String?> selectedWholesalePrice = Rx<String?>(null);
  // Pricing Info

  //------Selected Options-------//

  //--------Variation Related Fields--------//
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

  List<productsModel.CustomVariation> dataList = [
    productsModel.CustomVariation(quantity: 0),
  ];
  //--------Variation Related Fields--------//
  //-------------Form Fields Props-------------//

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
      // "Variation": true.obs,
      "Size": true.obs,
      "Color": true.obs,
      "Weight": true.obs,
      "Capacity": true.obs,
      "Type": true.obs,
      "Warranty": false.obs,
      "Model": false.obs,
      "Low Stock QTY": false.obs,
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
      "Sale Price Tax": false.obs,
      "Purchase Price Tax": false.obs,
      "Dealer Price Tax": false.obs,
      "Wholesale Price Tax": false.obs,
      // "Tax Rate": true.obs,
    },
  };
  List<String> barcodeScannerType = [
    "USB Scanner",
    "Phone camera",
  ];
  RxString selectedBarcodeScannerType = ''.obs;

  //-------------Add Product Function--------------//
  void handleAddProduct({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await productRepo.addProduct(
            productName: productNameController.text,
            productCategoryID: selectedCategory.value!.toString(),
            skuCode: articleCodeController.text,
            productType: selectedProductType.value,
            brandID: selectedBrand.value?.toString(),
            pModelID: selectedBrandModel.value?.toString(),
            warrantyID: selectedWarranty.value?.toString(),
            images: productImages,

            // Stock Info
            quantity: productQtyController.text.removeComma,
            serialNo: serialNumbers.isNotEmpty ? serialNumbers : null,
            freeQuantity: freeQtyController.text.removeComma,
            unitID: selectedUnit.value?.toString(),
            warehouseID: selectedWarehouse.value?.toString(),
            lowQuantity: lowStockController.text.removeComma,
            expireDate: expireDateController.text,
            manufacturer: manufactureController.text,
            manufacturingDate: manufacturingDateController.text,
            description: descriptionController.text,

            // Stock Info

            // Pricing Info
            purchasePrice: purchasePriceController.text.removeComma,
            salePrice: salesPriceController.text.removeComma,
            discountType: selectedDiscountType.value,
            discount: discountController.text.isNotEmpty
                ? discountController.text.removeComma
                : "0",
            dealerPrice: dealerPriceController.text.removeComma,
            wholesalePrice: wholeSalePriceController.text.removeComma,
            // Pricing Info

            // TODO:Add Variation Later
            // variations:
          );

          if (result != null) {
            if (result['statusCode'] != 201) {
              showScaffoldToast(
                context: Get.context!,
                message: result['message']!['message'],
              );
            } else {
              await productRepo.updateProductList().then(
                    (value) => _updateDependency(),
                  );
              Get.back(closeOverlays: true, result: true);
            }
          }
        },
        loadingWidget: loadingWidget,
      );
  //-------------Add Product Function--------------//

  //-------------Edit Product Function--------------//
  void handleEditing({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await productRepo.editProduct(
            productID: editProductValue!.id!,
            productName: productNameController.text,
            productCategoryID: selectedCategory.value!.toString(),
            skuCode: articleCodeController.text,
            productType: selectedProductType.value,
            brandID: selectedBrand.value?.toString(),
            pModelID: selectedBrandModel.value?.toString(),
            warrantyID: selectedWarranty.value?.toString(),
            oldImages: oldImages,
            images: productImages,

            // Stock Info
            quantity: productQtyController.text.removeComma,
            serialNo: serialNumbers.isNotEmpty ? serialNumbers : null,
            freeQuantity: freeQtyController.text.removeComma,
            unitID: selectedUnit.value?.toString(),
            warehouseID: selectedWarehouse.value?.toString(),
            lowQuantity: lowStockController.text.removeComma,
            expireDate: expireDateController.text,
            manufacturer: manufactureController.text,
            manufacturingDate: manufacturingDateController.text,
            description: descriptionController.text,

            // Stock Info

            // Pricing Info
            purchasePrice: purchasePriceController.text.removeComma,
            salePrice: salesPriceController.text.removeComma,
            discountType: selectedDiscountType.value,
            discount: discountController.text.isNotEmpty
                ? discountController.text.removeComma
                : "0",
            dealerPrice: dealerPriceController.text.removeComma,
            wholesalePrice: wholeSalePriceController.text.removeComma,
            // Pricing Info

            // TODO:Add Variation Later
            // variations:
          );

          if (result != null) {
            if (result['statusCode'] != 200) {
              showScaffoldToast(
                context: Get.context!,
                message:
                    result['message']?['message'] ?? 'Unknown Error Occured',
              );
            } else {
              await productRepo.updateProductList().then(
                    (value) => _updateDependency(),
                  );
              var _decodedData = result['message']?['data'];

              productsModel.Product? _product =
                  productsModel.Product.fromJson(_decodedData);
              Get.back(closeOverlays: true, result: _product);
            }
          }
        },
        loadingWidget: loadingWidget,
      );
  //-------------Edit Product Function--------------//

  //-------Update Dependency--------//
  ProductListController? _productListController;
  void _findDepency() {
    if (Get.isRegistered<ProductListController>()) {
      _productListController = Get.find<ProductListController>();
    } else {
      _productListController =
          Get.put<ProductListController>(ProductListController());
    }
  }

  void _updateDependency() {
    _findDepency();
    if (_productListController != null) {
      _productListController!.handleSearch();
    }
  }
  //-------Update Dependency--------//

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
}
