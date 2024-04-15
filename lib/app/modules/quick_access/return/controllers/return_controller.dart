import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../data/business/parties/parties_model.dart' as partiesModel;
import '../../../../data/business/parties/parties_repo.dart';
import '../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../data/products/products/products_repo.dart';
import '../../../../data/products/products/transactionable_product_model.dart';
import '../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../data/user_info/user_info_repo.dart';
import '../../../../shared_controller/image_picker_controller.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class ReturnController extends GetxController {
  //--------API Repos---------//
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final partiesRepo = PartiesRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  //--------API Repos---------//

  SaleData? saleInvoice;
  PurchaseData? purchaseInvoice;
  int? selectedPaymentType;

  Future<void> getInvData() async {
    var _data = Get.arguments?['returnData'];
    print(_data.toJson());
    if (_data != null) {
      if (_data is SaleData) {
        saleInvoice = _data;
        retriveAddedItems(saleData: _data);
      } else {
        purchaseInvoice = _data;
        retriveAddedItems(purchaseData: _data);
      }
    }
  }

  void setInvoiceData() {
    //Return Invoice
    invoiceNoController.text =
        saleInvoice?.invoice ?? purchaseInvoice?.invoice ?? '';

    //Return Date
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());

    //Selected Party
    partyListController.text =
        saleInvoice?.party?.name ?? purchaseInvoice?.party?.name ?? '';
    selectedParty(
      partiesRepo.partiesList.firstWhere(
        (element) =>
            element?.id == (saleInvoice?.partyId ?? purchaseInvoice?.partyId),
      ),
    );
    invoiceTotalAmount =
        saleInvoice?.grandTotal ?? purchaseInvoice?.grandTotal ?? 0;
    invoicePaidAmount =
        saleInvoice?.paidAmount ?? purchaseInvoice?.paidAmount ?? 0;
    invoiceDueAmount =
        saleInvoice?.dueAmount ?? purchaseInvoice?.dueAmount ?? 0;
  }

  //--------Form Controller---------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController invoiceNoController =
      TextEditingController();
  late final TextEditingController dateController = TextEditingController();
  late final TextEditingController partyListController =
      TextEditingController();
  late final TextEditingController descriptionController =
      TextEditingController();
  //--------Form Controller---------//

  //-------Selected Options--------//
  List<partiesModel.Party?> customerList = <partiesModel.Party?>[];
  Rx<partiesModel.Party?> selectedParty = Rx<partiesModel.Party?>(null);

  void getCustomerList() {
    customerList = partiesRepo.partiesList
        .where((element) => element?.partyType != "1")
        .toList();
  }

  RxList<TransactionableProduct> addedItems = <TransactionableProduct>[].obs;
  List<TransactionableProduct> refItems = <TransactionableProduct>[];
  List<TransactionableProduct> returnItems = <TransactionableProduct>[];

  int calculateTotalQty() {
    int currQTY = addedItems.fold(
      0,
      (previousValue, element) => previousValue + element.quantity.toInt(),
    );
    return currQTY;
  }

  num calculcateSubtotal() {
    num total = addedItems.fold(0, (previousValue, element) {
      int _qty = element.quantity.toInt();
      num _salePrice = element.salePrice;
      num _itemPrice = _qty * _salePrice;

      return previousValue + _itemPrice;
    });

    return total;
  }

  void retriveAddedItems({
    SaleData? saleData,
    PurchaseData? purchaseData,
  }) {
    addedItems.clear();
    refItems.clear();
    var _selectedData = saleData ?? purchaseData;
    if (_selectedData is SaleData) {
      for (var _item in _selectedData.saleDetails!) {
        var _d = productRepo.productList
            .firstWhere((element) => element.id == _item.productId);
        //Adding Product to list
        addedItems.add(
          TransactionableProduct(
            productId: "${_item.productStock?.product?.id ?? 0}",
            productName: _item.productStock?.product?.name ?? '',
            quantity: 0, //"${_item.quantity}",
            freeQuantity: _item.freeQuantity?.toInt() ?? 0,
            purchasePrice: _item.purchasePrice ?? 0,
            salePrice: _item.salePrice ?? 0,

            //TODO:Need to fix this after api update
            wholesalePrice: 0, //"${sale}",
            dealerPrice: 0, //"${sale.dealerPrice}",
            serialNo: <String>[],
            discountInPercent: null,
            unit: _d.unit,
          ),
        );
        refItems.add(
          TransactionableProduct(
            productId: "${_item.productStock?.product?.id ?? 0}",
            productName: _item.productStock?.product?.name ?? '',
            quantity: _item.quantity ?? 0,
            freeQuantity: _item.freeQuantity ?? 0,
            purchasePrice: _item.purchasePrice ?? 0,
            salePrice: _item.salePrice ?? 0,

            //TODO:Need to fix this after api update
            wholesalePrice: 0, //"${sale}",
            dealerPrice: 0, //"${sale.dealerPrice}",
            serialNo: _item.serialNo,
            discountInPercent: null,
            unit: _d.unit,
          ),
        );
      }
    } else if (_selectedData is PurchaseData) {
      for (var _item in _selectedData.purchaseDetails!) {
        var _d = productRepo.productList
            .firstWhere((element) => element.id == _item.productId);
        //Adding Product to list
        addedItems.add(
          TransactionableProduct(
            productId: "${_item.product?.id ?? 0}",
            productName: _item.product?.name ?? '',
            quantity: 0, //"${_item.quantity}",
            freeQuantity: _item.freeQuantity?.toInt() ?? 0,
            purchasePrice: _item.purchasePrice ?? 0,
            salePrice: _item.salePrice ?? 0,

            //TODO:Need to fix this after api update
            wholesalePrice: 0, //"${sale}",
            dealerPrice: 0, //"${sale.dealerPrice}",
            serialNo: <String>[],
            discountInPercent: null,
            unit: _d.unit,
          ),
        );
        refItems.add(
          TransactionableProduct(
            productId: "${_item.product?.id ?? 0}",
            productName: _item.product?.name ?? '',
            quantity: _item.quantity ?? 0,
            freeQuantity: _item.freeQuantity ?? 0,
            purchasePrice: _item.purchasePrice ?? 0,
            salePrice: _item.salePrice ?? 0,

            //TODO:Need to fix this after api update
            wholesalePrice: 0, //"${sale}",
            dealerPrice: 0, //"${sale.dealerPrice}",
            serialNo: _item.serialNo,
            discountInPercent: null,
            unit: _d.unit,
          ),
        );
      }
    }
  }

  bool makeReturnItems(List<TransactionableProduct> addedItemList) {
    returnItems = addedItemList.where((item) => item.quantity > 0).toList();
    return returnItems.isEmpty;
  }

  num invoicePaidAmount = 0;
  num invoiceDueAmount = 0;
  num invoiceTotalAmount = 0;
  num calculateDueAmount() {
    return 0;
  }

  RxString selectedPayment = RxString('Cash');

  //--Image Picker Functions--//
  final imagePickerController =
      Get.put<AcnooImagePickerController>(AcnooImagePickerController());
  Rx<File?> image = Rx<File?>(null);
  void pickImage(bool isCamera) async {
    final tempImage = isCamera
        ? await imagePickerController.cameraImage()
        : await imagePickerController.galleryImage();

    if (tempImage != null) {
      image(tempImage);
      update();
    }
  }
  //--Image Picker Functions--//

  //-------Selected Options--------//

  //-------API Requests--------//
  void handleReturning() => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await salesRepo.returnSale(
            saleID: saleInvoice!.id!,
            partyID: saleInvoice!.partyId!,
            userID: userInfoRepo.userInfo!.id!,
            returnDate: dateController.text,
            items: addedItems,
            warehouseID: saleInvoice?.warehouseId,
            totalAmount: calculcateSubtotal(),
            grandTotal: calculcateSubtotal(),
            paidAmount: calculcateSubtotal(),
            paymentBy: selectedPayment.value,
            note: descriptionController.text,
            image: image.value,
            paymentTypeId: selectedPaymentType ?? 0,
          );
          if (result?["statusCode"] == 200) {
            ScaffoldMessenger.of(Get.context!).showSnackBar(SnackBar(
              content: Text("Sale Returned Successfully"),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 3),
            ));
            Get.back();
          } else {
            ScaffoldMessenger.of(Get.context!).showSnackBar(SnackBar(
              content: Text(result?["message"] ?? "Error Occured"),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ));
          }
        },
        loadingWidget: Center(
          child: AcnooLoadingWidget(),
        ),
      );
  //-------API Requests--------//

  @override
  void onInit() {
    getInvData().then((value) => setInvoiceData()).then((value) => update());
    super.onInit();
  }
}
