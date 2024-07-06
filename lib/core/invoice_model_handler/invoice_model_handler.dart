import 'package:invoice_generator/invoice_generator.dart';

import '../../app/data/business/due_list/due_invoice_model.dart';
import '../../app/data/business/sales/sale/return_sales_model.dart' as rsm;
import '../../app/data/business/sales/sale/sales_list_model.dart';
import '../../app/data/products/purchase/purchase_list_model.dart';
import '../../app/data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../app/data/products/warehouse/stock_transfer_list_model.dart'
    as stlm;
import '../../app/data/user_info/user_info_model.dart';
import '../../services/api_services/api_const.dart';

SalePurcahsePDFModel? convertToInvoiceModel(
  UserInfo userInfo, {
  SaleData? saleData,
  rsm.SaleReturnData? saleReturn,
  PurchaseData? purchaseData,
  prlm.PurchaseReturn? purchaseReturn,
}) {
  assert(
    saleData == null ||
        purchaseData == null ||
        saleReturn == null ||
        purchaseReturn == null,
    'Sale Data or Purchase Data both cannot be null together',
  );

  List<rsm.SaleDetail>? _saleReturnItems() {
    if (saleReturn?.sale?.saleDetails == null ||
        saleReturn?.saleReturnDetails == null) {
      return null;
    }

    List<rsm.SaleDetail> _returnedList = [];

    saleReturn?.sale?.saleDetails?.forEach((saleItem) {
      saleReturn.saleReturnDetails?.forEach((returnedItem) {
        if (saleItem.stockCode == returnedItem.stockCode) {
          _returnedList.add(saleItem.copyWith(
            quantity: (returnedItem.quantity ?? 0) +
                (returnedItem.saleFreeQuantity ?? 0),
            freeQuantity: returnedItem.freeQuantity,
            serialNo: [
              ...(returnedItem.serialNo ?? []),
              ...(returnedItem.saleFreeSerialNo ?? [])
            ],
            freeSerialNo: returnedItem.freeSerialNo,
            totalPrice: returnedItem.totalPrice,
          ));
        }
      });
    });

    return _returnedList;
  }

  List<prlm.PurchaseDetail>? _purchaseReturnItems() {
    if (purchaseReturn?.purchase?.purchaseDetails == null ||
        purchaseReturn?.purchaseReturnDetails == null) {
      return null;
    }

    List<prlm.PurchaseDetail> _returnedList = [];

    purchaseReturn?.purchase?.purchaseDetails?.forEach((purchaseItem) {
      purchaseReturn.purchaseReturnDetails?.forEach((returnedItem) {
        if (purchaseItem.stockCode == returnedItem.stockCode) {
          _returnedList.add(purchaseItem.copyWith(
            purchasePrice: returnedItem.purchasePrice,
            quantity: returnedItem.quantity,
            freeQuantity: returnedItem.freeQuantity,
            serialNo: returnedItem.serialNo,
            freeSerialNo: returnedItem.freeSerialNo,
            totalPrice: returnedItem.totalPrice,
          ));
        }
      });
    });

    return _returnedList;
  }

  String? _invoiceNumber() {
    String? prefix;
    String? invoice;

    if (saleData != null) {
      prefix = saleData.prefix;
      invoice = saleData.invoice;
    }

    if (saleReturn != null) {
      prefix = saleReturn.prefix;
      invoice = saleReturn.invoice;
    }

    if (purchaseData != null) {
      prefix = purchaseData.prefix;
      invoice = purchaseData.invoice;
    }

    if (purchaseReturn != null) {
      prefix = purchaseReturn.prefix;
      invoice = purchaseReturn.invoice;
    }

    if (prefix != null && invoice != null) {
      return prefix + invoice;
    }

    return null;
  }

  String? _invoiceFlag() {
    if (saleReturn != null) return 'Sales Return';
    if (purchaseReturn != null) return 'Purchase Return';
    return null;
  }

  int? _billType() {
    final paymentBy = saleReturn?.paymentBy?.trim().toLowerCase() ??
        purchaseReturn?.paymentBy?.trim().toLowerCase();

    if (paymentBy != null) {
      final match = {
        'cash': 1,
        'wallet': 7,
        'due-cash': 99,
        'due-wallet': 100,
      };
      return match[paymentBy];
    }
    return null;
  }

  Map<String, dynamic> _getCustomerDetails() {
    String? _customerName;
    String? _customerMobile;
    String? _customerAddress;

    if (saleData != null) {
      if (saleData.creditCash?.trim().toLowerCase() == 'cash' &&
          saleData.partyId == null) {
        _customerName = 'Cash';
      } else {
        _customerName = saleData.party?.name;
      }
      _customerMobile = saleData.party?.phone;
      _customerAddress = saleData.party?.address;
    }

    if (saleReturn != null) {
      _customerName = saleReturn.party?.name;
      _customerMobile = saleReturn.party?.phone;
      _customerAddress = saleReturn.party?.address;
    }

    if (purchaseData != null) {
      _customerName = purchaseData.party?.name;
      _customerMobile = purchaseData.party?.phone;
      _customerAddress = purchaseData.party?.address;
    }

    if (purchaseReturn != null) {
      _customerName = purchaseReturn.party?.name;
      _customerMobile = purchaseReturn.party?.phone;
      _customerAddress = purchaseReturn.party?.address;
    }

    return {
      "name": _customerName,
      "mobile": _customerMobile,
      "address": _customerAddress,
    };
  }

  num _getPartyCurrentDue() {
    // saleData?.payableDueAmount ??
    //       saleReturn?.paidDue ??
    //       purchaseData?.payableDueAmount ??
    //       purchaseReturn?.paidDue
    if (saleData != null) {
      return (saleData.previousDue ?? 0) + (saleData.payableDueAmount ?? 0);
    }

    if (purchaseData != null) {
      return (purchaseData.previousDueAmount ?? 0) +
          (purchaseData.payableDueAmount ?? 0);
    }

    if (saleReturn != null) {
      // TODO: Add Calculation when `previous_due` field is added from backend
    }
    if (purchaseReturn != null) {
      // TODO: Add Calculation when `previous_due` field is added from backend
    }
    return 0;
  }

  return SalePurcahsePDFModel(
    companyInfoPDFModel: CompanyInfoPDFModel(
      companyName: userInfo.business?.name,
      companyMobile: userInfo.phone,
      companyAddress: userInfo.business?.businessAddress,
      companyEmail: userInfo.email,
      companyLogoUrl: (userInfo.business?.image != null)
          ? AcnooAppApi().imageBaseUrl + userInfo.business!.image!
          : null,
    ),
    invoiceHeaderPDFModel: InvoiceHeaderPDFModel(
      customerName: _getCustomerDetails()['name'] as String?,
      customerMobile: _getCustomerDetails()['mobile'] as String?,
      customerAddress: _getCustomerDetails()['address'] as String?,
      invoiceNo: _invoiceNumber(),
      date: saleData?.saleDate ??
          saleReturn?.returnDate ??
          purchaseData?.purchaseDate ??
          purchaseReturn?.returnDate,
      billType:
          saleData?.paymentTypeId ?? purchaseData?.paymentTypeId ?? _billType(),
      soldBy: userInfo.name,
      // saleBy: userInfo.name,
      invoiceFlag: _invoiceFlag(),
      customerRemarks: saleData?.note ??
          purchaseData?.note ??
          saleReturn?.note ??
          purchaseReturn?.note,
    ),
    invoiceOverViewPDFModel: InvoiceOverViewPDFModel(
      items:
          // Sales Items
          saleData?.saleDetails?.map((item) {
                final _stock = item.productStock;
                final _productName =
                    "${_stock?.product?.name}, ${_stock?.color?.name ?? ''} ${_stock?.size?.name ?? ''} ${_stock?.weight?.name ?? ''} ${_stock?.capacity?.name ?? ''} ${_stock?.type?.name ?? ''}";

                return InvoiceItemPDFModel(
                  itemName: _productName,
                  quantity: (item.quantity ?? 0) + (item.saleFreeQuantity ?? 0),
                  unitPrice: item.salePrice,
                  subtotalAmount: item.totalPrice,
                  discount: item.discount,
                  isPercentDiscount: _checkIfPercentDiscount(item.discountType),
                  serialNo: [
                    ...(item.serialNo ?? []),
                    ...(item.saleFreeSerialNo ?? []),
                  ],
                  warranty: item.warranty,
                );
              }).toList() ??

              // Sales Return Items
              _saleReturnItems()?.map((item) {
                final _stock = item.productStock;
                final _productName =
                    "${_stock?.product?.name}, ${_stock?.color?.name ?? ''} ${_stock?.size?.name ?? ''} ${_stock?.weight?.name ?? ''} ${_stock?.capacity?.name ?? ''} ${_stock?.type?.name ?? ''}";
                return InvoiceItemPDFModel(
                  itemName: _productName,
                  quantity: item.quantity,
                  unitPrice: item.salePrice,
                  subtotalAmount: item.totalPrice,
                  discount: item.discount,
                  isPercentDiscount: _checkIfPercentDiscount(item.discountType),
                  serialNo: item.serialNo,
                  warranty: item.warranty,
                );
              }).toList() ??

              // Purchase Items
              purchaseData?.purchaseDetails?.map((item) {
                final _stock = item.productStock;
                final _productName =
                    "${_stock?.product?.name}, ${_stock?.color?.name ?? ''} ${_stock?.size?.name ?? ''} ${_stock?.weight?.name ?? ''} ${_stock?.capacity?.name ?? ''} ${_stock?.type?.name ?? ''}";

                return InvoiceItemPDFModel(
                  itemName: _productName,
                  quantity: item.quantity,
                  unitPrice: item.purchasePrice,
                  subtotalAmount: item.totalPrice,
                  discount: item.discount,
                  isPercentDiscount: _checkIfPercentDiscount(item.discountType),
                  serialNo: item.serialNo,
                  warranty: item.productStock?.product?.warranty?.name,
                );
              }).toList() ??

              // Purchase Return Items
              _purchaseReturnItems()?.map((item) {
                final _stock = item.productStock;
                final _productName =
                    "${_stock?.product?.name}, ${_stock?.color?.name ?? ''} ${_stock?.size?.name ?? ''} ${_stock?.weight?.name ?? ''} ${_stock?.capacity?.name ?? ''} ${_stock?.type?.name ?? ''}";

                return InvoiceItemPDFModel(
                  itemName: _productName,
                  quantity: item.quantity,
                  unitPrice: item.purchasePrice,
                  subtotalAmount: item.totalPrice,
                  discount: item.discount,
                  isPercentDiscount: _checkIfPercentDiscount(item.discountType),
                  serialNo: item.serialNo,
                  warranty: item.warranty,
                );
              }).toList(),
      invoiceSubtotal: saleData?.totalAmount ??
          saleReturn?.totalAmount ??
          purchaseData?.totalAmount ??
          purchaseReturn?.totalAmount,
      invoiceDiscount: saleData?.discount ??
          saleReturn?.discount ??
          purchaseData?.discount ??
          purchaseReturn?.discount,
      invoiceDiscountPercentage:
          saleData?.discountPercent ?? purchaseData?.discountPercent,
      invoiceVat: saleData?.vatAmount ?? purchaseData?.vat,
      invoiceVatPercentage: saleData?.vatPercent ?? purchaseData?.vatPercent,
      invoiceServiceCharge:
          saleData?.serviceCharge ?? purchaseData?.serviceCharge,
      invoiceGrandTotal: saleData?.grandTotal ??
          saleReturn?.grandTotal ??
          purchaseData?.grandTotal ??
          purchaseReturn?.grandTotal,
      paidAmount: saleData?.paidAmount ??
          saleReturn?.paidAmount ??
          purchaseData?.paidAmount ??
          purchaseReturn?.paidAmount,
      currentDueAmount: _getPartyCurrentDue(),
      previousDueAmount:
          saleData?.previousDue ?? purchaseData?.previousDueAmount,
    ),
  );
}

StockTransferHeaderPDFModel? convertTransferInvoiceModel(
  UserInfo userInfo, {
  stlm.StockTransfer? transferData,
}) {
  if (transferData == null) return null;

  final _fromWarehouse = transferData.fromWarehouse;
  final _toWarehouse = transferData.toWarehouse;

  final _model = StockTransferHeaderPDFModel(
    transferInvoice:
        (transferData.prefix != null && transferData.invoice != null)
            ? "${transferData.prefix}-${transferData.invoice}"
            : "",
    fromWarehouseName: _fromWarehouse?.name ?? 'In-House',
    fromWarehousePhone: _fromWarehouse?.phone ?? 'N/A',
    fromWarehouseAddress: _fromWarehouse?.address ?? 'N/A',
    toWarehouseName: _toWarehouse?.name ?? 'In-House',
    toWarehousePhone: _toWarehouse?.phone ?? 'N/A',
    toWarehouseAddress: _toWarehouse?.address ?? 'N/A',
    companyInfoPDFModel: CompanyInfoPDFModel(
      companyName: userInfo.business?.name,
      companyEmail: userInfo.email,
      companyMobile: userInfo.phone,
      companyAddress: userInfo.business?.businessAddress,
      companyLogoUrl: (userInfo.business?.image != null)
          ? AcnooAppApi().imageBaseUrl + userInfo.business!.image!
          : null,
    ),
    items: transferData.stockTransferDetails?.map((item) {
      return InvoiceItemPDFModel(
        itemName: item.fromStock?.product?.name,
        quantity: item.quantity,
        subtotalAmount: (item.quantity ?? 0) * (item.purchasePrice ?? 0),
        serialNo: item.serialNo,
        discount: item.discount,
        isPercentDiscount: _checkIfPercentDiscount(item.discountType),
        unitPrice: item.purchasePrice,
      );
    }).toList(),
    totalQty: transferData.quantity ?? 0,
    totalStockValue: transferData.amount ?? 0,
  );

  return _model;
}

DueCollectionReceiptPDFModel? convertToReceiptModel(
  UserInfo userInfo, {
  List<DueInvoice?>? dueInvoice,
}) {
  assert(
    dueInvoice != null,
    'Due receipt data cannot be null or empty',
  );

  String _getReceiptInvoice() {
    if (dueInvoice == null) return "N/A";

    if (dueInvoice.firstOrNull?.prefix != null &&
        dueInvoice.firstOrNull?.invoice != null) {
      return "${dueInvoice.firstOrNull?.prefix}${dueInvoice.firstOrNull?.invoice}";
    }
    return "N/A";
  }

  return DueCollectionReceiptPDFModel(
    companyInfoPDFModel: CompanyInfoPDFModel(
      companyName: userInfo.business?.name,
      companyMobile: userInfo.phone,
      companyAddress: userInfo.business?.businessAddress,
      companyEmail: userInfo.email,
      companyLogoUrl: (userInfo.image != null && userInfo.image!.isNotEmpty)
          ? AcnooAppApi().imageBaseUrl + userInfo.image!
          : null,
    ),
    invoiceHeaderPDFModel: InvoiceHeaderPDFModel(
      customerName: dueInvoice?.firstOrNull?.party?.name ??
          dueInvoice?.firstOrNull?.party?.name,
      customerMobile: dueInvoice?.firstOrNull?.party?.phone ??
          dueInvoice?.firstOrNull?.party?.phone,
      customerAddress: dueInvoice?.firstOrNull?.party?.address ??
          dueInvoice?.firstOrNull?.party?.address,
      invoiceNo: _getReceiptInvoice(),
      date: dueInvoice?.firstOrNull?.collectDate,
      billType: dueInvoice?.firstOrNull?.paymentTypeId == null
          ? null
          : dueInvoice!.firstOrNull?.paymentTypeId!,
      receivedBy: dueInvoice?.firstOrNull?.user?.name,
    ),
    collectionAmount: dueInvoice?.map((e) => e?.amount ?? 0).toList() ?? [],
    description: getCollectedFrom(dueInvoice),
    // note: dueInvoice?.note,
  );
}

List<String> getCollectedFrom(List<DueInvoice?>? dueInvoice) {
  if (dueInvoice == null || dueInvoice.isEmpty) return ['N/A'];
  List<String> _invoices = [];
  dueInvoice.forEach((element) {
    if (element?.sale == null &&
        element?.purchase == null &&
        element?.invoiceID == null) {
      _invoices.add("Party Due Balance");
    } else if (element?.sale?.prefix != null &&
        element?.sale?.invoice != null) {
      _invoices.add(
          "Collected From #${element?.sale?.prefix}${element?.sale?.invoice}");
    } else if (element?.purchase?.prefix != null &&
        element?.purchase?.invoice != null) {
      _invoices.add(
        "Collected From #${element?.purchase?.prefix}${element?.purchase?.invoice}",
      );
    }
  });

  return _invoices;
}

bool _checkIfPercentDiscount(String? discountType) {
  return switch (discountType?.trim().toLowerCase()) {
    'fixed' => false,
    _ => true,
  };
}
