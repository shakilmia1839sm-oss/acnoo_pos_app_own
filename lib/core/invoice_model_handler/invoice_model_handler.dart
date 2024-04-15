import 'package:invoice_generator/invoice_generator.dart';

import '../../app/data/business/due_list/due_invoice_model.dart';
import '../../app/data/user_info/user_info_model.dart';
import '../../app/data/business/sales/sale/sales_list_model.dart';
import '../../app/data/products/purchase/purchase_list_model.dart';
import '../../services/api_services/api_const.dart';

SalePurcahsePDFModel? convertToInvoiceModel(
  UserInfo userInfo, {
  SaleData? saleData,
  PurchaseData? purchaseData,
}) {
  assert(
    saleData == null || purchaseData == null,
    'Sale Data or Purchase Data both cannot be null together',
  );

  return SalePurcahsePDFModel(
    companyInfoPDFModel: CompanyInfoPDFModel(
      companyName: userInfo.business?.name,
      companyMobile: userInfo.phone,
      companyAddress: userInfo.business?.businessAddress,
      companyEmail: userInfo.email,
      companyLogoUrl: (userInfo.image != null || userInfo.image!.isNotEmpty)
          ? AcnooAppApi().imageBaseUrl + userInfo.image!
          : null,
    ),
    invoiceHeaderPDFModel: InvoiceHeaderPDFModel(
      customerName: saleData?.party?.name ?? purchaseData?.party?.name,
      customerMobile: saleData?.party?.phone ?? purchaseData?.party?.name,
      customerAddress: saleData?.party?.address ?? purchaseData?.party?.address,
      invoiceNo: saleData?.invoice ?? purchaseData?.invoice,
      date: saleData?.saleDate ?? purchaseData?.purchaseDate,
      billType: saleData?.paymentTypeId ?? purchaseData?.paymentTypeId,
      soldBy: userInfo.name,
      saleBy: userInfo.name,
    ),
    invoiceOverViewPDFModel: InvoiceOverViewPDFModel(
      items: saleData?.saleDetails
              ?.map((item) => InvoiceItemPDFModel(
                    itemName: item.productStock?.product?.name,
                    quantity: item.quantity,
                    unitPrice: item.salePrice,
                    subtotalAmount: item.totalPrice,
                    discount: item.discount,
                    serialNo: item.serialNo,
                    warranty: item.warranty,
                  ))
              .toList() ??
          purchaseData?.purchaseDetails
              ?.map((item) => InvoiceItemPDFModel(
                    itemName: item.product?.name,
                    quantity: item.quantity,
                    unitPrice: item.purchasePrice,
                    subtotalAmount: item.totalPrice,
                    // discount: item.discount,
                    serialNo: item.serialNo,
                    // warranty: item.warranty,
                  ))
              .toList(),
      invoiceSubtotal: saleData?.totalAmount ?? purchaseData?.totalAmount,
      invoiceDiscount: saleData?.discount ?? purchaseData?.discount,
      invoiceDiscountPercentage:
          saleData?.discountPercent ?? purchaseData?.discountPercent,
      invoiceVat: saleData?.vatAmount ?? purchaseData?.vat,
      invoiceVatPercentage: saleData?.vatPercent ?? purchaseData?.vatPercent,
      invoiceServiceCharge:
          saleData?.serviceCharge ?? purchaseData?.serviceCharge,
      invoiceGrandTotal: saleData?.grandTotal ?? purchaseData?.grandTotal,
      paidAmount: saleData?.paidAmount ?? purchaseData?.paidAmount,
      currentDueAmount:
          saleData?.payableDueAmount ?? purchaseData?.payableDueAmount,
    ),
  );
}

DueCollectionReceiptPDFModel? convertToReceiptModel(
  UserInfo userInfo, {
  DueInvoice? dueInvoice,
}) {
  assert(
    dueInvoice != null,
    'Due receipt data cannot be null or empty',
  );

  print(dueInvoice?.sale?.party?.address);
  return DueCollectionReceiptPDFModel(
    companyInfoPDFModel: CompanyInfoPDFModel(
      companyName: userInfo.business?.name,
      companyMobile: userInfo.phone,
      companyAddress: userInfo.business?.businessAddress,
      companyEmail: userInfo.email,
      companyLogoUrl: (userInfo.image != null || userInfo.image!.isNotEmpty)
          ? AcnooAppApi().imageBaseUrl + userInfo.image!
          : null,
    ),
    invoiceHeaderPDFModel: InvoiceHeaderPDFModel(
      customerName:
          dueInvoice?.sale?.party?.name ?? dueInvoice?.purchase?.party?.name,
      customerMobile:
          dueInvoice?.sale?.party?.phone ?? dueInvoice?.purchase?.party?.phone,
      customerAddress: dueInvoice?.sale?.party?.address ??
          dueInvoice?.purchase?.party?.address,
      invoiceNo: dueInvoice?.invoice,
      date: dueInvoice?.collectDate,
      billType: dueInvoice?.paymentTypeId == null
          ? null
          : int.parse(dueInvoice!.paymentTypeId!),
      soldBy: userInfo.name,
      saleBy: userInfo.name,
    ),
    collectionAmount: num.tryParse(dueInvoice?.amount ?? '0'),

    // TODO: Fix Description later
    // description: ,
    note: dueInvoice?.note,
  );
}
