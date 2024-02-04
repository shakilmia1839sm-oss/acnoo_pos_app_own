import 'package:invoice_generator/invoice_generator.dart';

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
    customMessagePDFModel: CustomMessagePDFModel(
      messageTitle: 'Warranty Void',
      customMessage:
          'Any warranty voided should be returned within 14 days of purchase date.',
    ),
    invoiceHeaderPDFModel: InvoiceHeaderPDFModel(
      customerName: saleData?.party?.name ?? purchaseData?.party?.name,
      customerMobile: saleData?.party?.phone ?? purchaseData?.party?.name,
      customerAddress: saleData?.party?.address ?? purchaseData?.party?.address,
      invoiceNo: saleData?.invoice ?? purchaseData?.purchaseInvoice,
      date: DateTime.tryParse(saleData?.saleDate ?? '') ??
          purchaseData?.purchaseDate,
      billType: saleData?.paymentTypeId ?? purchaseData?.paymentTypeId,
      soldBy: userInfo.name,
      saleBy: userInfo.name,
    ),
    invoiceOverViewPDFModel: InvoiceOverViewPDFModel(
      items: saleData?.saleDetails
              ?.map((item) => InvoiceItemPDFModel(
                    itemName: item.product?.name,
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
                    discount: item.discount,
                    serialNo: item.serialNo,
                    warranty: item.warranty,
                  ))
              .toList(),
      invoiceSubtotal: saleData?.totalAmount ?? purchaseData?.totalAmount,
      invoiceDiscount: saleData?.discount ?? purchaseData?.discount,
      invoiceDiscountPercentage:
          saleData?.discountPercent ?? purchaseData?.discountPercent,
      invoiceVat: saleData?.vatAmount ?? purchaseData?.vatAmount,
      invoiceVatPercentage: saleData?.vatPercent ?? purchaseData?.vatPercent,
      invoiceServiceCharge:
          saleData?.serviceCharge ?? purchaseData?.serviceCharge,
      invoiceGrandTotal: saleData?.grandTotal ?? purchaseData?.grandTotal,
      paidAmount: saleData?.paidAmount ?? purchaseData?.paidAmount,
      currentDueAmount: saleData?.payableDueAmount ?? purchaseData?.dueAmount,
    ),
  );
}
