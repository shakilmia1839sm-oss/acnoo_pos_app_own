import 'dart:typed_data' show Uint8List;
import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../model/invoice_sale_purchase.dart';
import '../model/invoice_settings_model.dart';
import '../utils/colors.dart';
import '../utils/number_formatter_util.dart' as nfu;
part 'due_receipt_page.dart';
part 'item_transfer_page.dart';

class SalePurchaseInvoicePage {
  final pw.PageTheme pageTheme;
  final SalePurcahsePDFModel invoiceModel;
  final InvoicePrintSettingsModel settingsModel;
  SalePurchaseInvoicePage({
    required this.pageTheme,
    required this.invoiceModel,
    required this.settingsModel,
  });

  Size _pageSize() => Size(pageTheme.pageFormat.availableWidth,
      pageTheme.pageFormat.availableHeight);

  Future<Uint8List?> _getNetworkImage(String? imageURL) async {
    if (imageURL == null) return null;

    try {
      final List<int> responseBytes = await http.readBytes(Uri.parse(imageURL));
      return Uint8List.fromList(responseBytes);
    } catch (e) {
      return null;
    }
  }

  Future<pw.MultiPage> getPage() async {
    final _companyLogo = await _getNetworkImage(
      invoiceModel.companyInfoPDFModel?.companyLogoUrl,
    );
    return pw.MultiPage(
      pageTheme: pageTheme,
      build: (context) => <pw.Widget>[
        // Company Header
        pw.Padding(
          padding: pw.EdgeInsets.only(bottom: _pageSize().height * 0.016),
          child: __CompanyHeader(
            _pageSize(),
            settingsModel.printerSettings.normalPrinter.textSize,
            companyLogo:
                _companyLogo == null ? null : pw.MemoryImage(_companyLogo),
            companyName: invoiceModel.companyInfoPDFModel?.companyName,
            companyMobile: invoiceModel.companyInfoPDFModel?.companyMobile,
            companyEmail: invoiceModel.companyInfoPDFModel?.companyEmail,
            companyAddress: invoiceModel.companyInfoPDFModel?.companyAddress,
            showCompanyLogo: settingsModel.companyInfo.showLogo,
            showCompanyEmail: settingsModel.companyInfo.showEmail,
            showCompanyMobile: settingsModel.companyInfo.showMobile,
            showCompanyAddress: settingsModel.companyInfo.showAddress,
          ),
        ),

        // Customer & Invoice Info
        __InvoiceHeader(
          _pageSize(),
          settingsModel.printerSettings.normalPrinter.textSize,
          customerName: invoiceModel.invoiceHeaderPDFModel?.customerName,
          customerMobile: invoiceModel.invoiceHeaderPDFModel?.customerMobile,
          customerAddress: invoiceModel.invoiceHeaderPDFModel?.customerAddress,
          customerRemarks: invoiceModel.invoiceHeaderPDFModel?.customerRemarks,
          invoiceNo: invoiceModel.invoiceHeaderPDFModel?.invoiceNo,
          date: invoiceModel.invoiceHeaderPDFModel?.date,
          billType: invoiceModel.invoiceHeaderPDFModel?.billType,
          saleBy: invoiceModel.invoiceHeaderPDFModel?.saleBy,
          soldBy: invoiceModel.invoiceHeaderPDFModel?.soldBy,
          flagTitle: invoiceModel.invoiceHeaderPDFModel?.invoiceFlag,
        ),

        pw.SizedBox(height: _pageSize().height * 0.016),

        // Items Table
        __InvoiceItemsTable(
          _pageSize(),
          overViewPDFModel: invoiceModel.invoiceOverViewPDFModel,
          showItemDiscount: settingsModel.invoiceItem.showItemDiscount,
          showItemWarranty: settingsModel.invoiceItem.showItemWarranty,
          currency: settingsModel.companyInfo.currency,
        ),

        // Items Calculation
        __InvoiceItemsCalculations(
          _pageSize(),
          overViewPDFModel: invoiceModel.invoiceOverViewPDFModel,
          currency: settingsModel.companyInfo.currency,
          showInvoiceCurrentDue:
              settingsModel.invoiceItem.showInvoiceCurrentDue,
          showInvoiceDiscount: settingsModel.invoiceItem.showInvoiceDiscount,
          showInvoicePreviousDue:
              settingsModel.invoiceItem.showInvoicePreviousDue,
          showInvoiceServiceCharge:
              settingsModel.invoiceItem.showInvoiceServiceCharge,
          showInvoiceVat: settingsModel.invoiceItem.showInvoiceVat,
        ),
      ],
      footer: (context) => __InvoiceFooter(
        _pageSize(),
        showMessageTitle: settingsModel
            .printerSettings.normalPrinter.printFooterSettings.showMessageTitle,
        showCustomMessage: settingsModel.printerSettings.normalPrinter
            .printFooterSettings.showCustomMessage,
        messageTitle: settingsModel.printerSettings.normalPrinter
            .printFooterSettings.customMessagePDFModel?.messageTitle,
        customMessage: settingsModel.printerSettings.normalPrinter
            .printFooterSettings.customMessagePDFModel?.customMessage,
      ),
    );
  }
}

class __CompanyHeader extends pw.StatelessWidget {
  __CompanyHeader(
    this.pageSize,
    this.pdfTextSize, {
    // Header Props
    this.companyLogo,
    this.companyName,
    this.companyMobile,
    this.companyEmail,
    this.companyAddress,

    // Visibility Props
    this.showCompanyLogo = true,
    this.showCompanyName = true,
    this.showCompanyMobile = true,
    this.showCompanyEmail = true,
    this.showCompanyAddress = true,
  });

  final Size pageSize;
  final PDFTextSizes pdfTextSize;

  // Header Props
  final pw.ImageProvider? companyLogo;
  final String? companyName;
  final String? companyMobile;
  final String? companyEmail;
  final String? companyAddress;

  // Visibility Props
  final bool showCompanyLogo;
  final bool showCompanyName;
  final bool showCompanyMobile;
  final bool showCompanyEmail;
  final bool showCompanyAddress;

  @override
  pw.Widget build(pw.Context context) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // Company Logo
        showCompanyLogo
            ? pw.Expanded(
                flex: switch (pdfTextSize) {
                  PDFTextSizes.SMALL => 5,
                  PDFTextSizes.MEDIUM => 6,
                  PDFTextSizes.LARGE => 7,
                },
                child: pw.Align(
                  alignment: pw.Alignment.center,
                  child: pw.Container(
                    height: pageSize.height * 0.085,
                    alignment: pw.Alignment.center,
                    decoration: pw.BoxDecoration(
                      image: companyLogo != null
                          ? pw.DecorationImage(
                              image: companyLogo!,
                              fit: pw.BoxFit.fitHeight,
                              alignment: pw.Alignment.center,
                            )
                          : null,
                    ),
                  ),
                ),
              )
            : pw.SizedBox.shrink(),

        showCompanyLogo ? pw.Spacer(flex: 4) : pw.SizedBox.shrink(),

        // Company Info
        pw.Expanded(
          flex: showCompanyLogo ? 12 : 1,
          child: pw.Column(
            crossAxisAlignment: showCompanyLogo
                ? pw.CrossAxisAlignment.end
                : pw.CrossAxisAlignment.center,
            children: [
              // Company Name
              showCompanyName
                  ? pw.Text(
                      companyName ?? 'N/A',
                      style: pw.Theme.of(context).header1.copyWith(
                            fontWeight: pw.FontWeight.bold,
                            color: AcnooPDFColors.kTextColor,
                          ),
                    )
                  : pw.SizedBox.shrink(),
              pw.SizedBox(height: pageSize.height * 0.004),

              // Company Mobile
              showCompanyMobile
                  ? pw.Text(
                      "Mobile : ${companyMobile ?? 'N/A'}",
                      style: pw.Theme.of(context).paragraphStyle.copyWith(
                            color: AcnooPDFColors.kTextColor,
                          ),
                    )
                  : pw.SizedBox.shrink(),

              // Company Address
              showCompanyAddress
                  ? pw.Text(
                      "Shop : ${companyAddress ?? 'N/A'}",
                      style: pw.Theme.of(context).paragraphStyle.copyWith(
                            color: AcnooPDFColors.kTextColor,
                          ),
                    )
                  : pw.SizedBox.shrink(),

              // Email Address
              showCompanyEmail
                  ? pw.Text(
                      "Email : ${companyEmail ?? 'N/A'}",
                      style: pw.Theme.of(context).paragraphStyle.copyWith(
                            color: AcnooPDFColors.kTextColor,
                          ),
                    )
                  : pw.SizedBox.shrink(),
            ],
          ),
        )
      ],
    );
  }
}

class __InvoiceHeader extends pw.StatelessWidget {
  __InvoiceHeader(
    this.pageSize,
    this.pdfTextSize, {
    this.flagTitle,
    // Customer Props
    this.customerName,
    this.customerMobile,
    this.customerAddress,
    this.customerRemarks,

    // Invoice Props
    this.invoiceNo,
    this.date,
    this.billType,
    this.soldBy,
    this.saleBy,
    this.receivedBy,
  });
  final Size pageSize;
  final PDFTextSizes pdfTextSize;
  final String? flagTitle;
  // Customer Info
  final String? customerName;
  final String? customerMobile;
  final String? customerAddress;
  final String? customerRemarks;

  // Invoice Info
  final String? invoiceNo;
  final DateTime? date;
  final int? billType;
  final String? soldBy;
  final String? saleBy;
  final String? receivedBy;

  pw.TextStyle _labelStyle(pw.Context context) =>
      pw.Theme.of(context).paragraphStyle.copyWith(
            fontWeight: pw.FontWeight.bold,
          );
  pw.TextStyle _valueStyle(pw.Context context) =>
      pw.Theme.of(context).paragraphStyle.copyWith(
            lineSpacing: 0.25,
          );

  @override
  pw.Widget build(pw.Context context) {
    final Map<String, String?> _customerInfo = {
      "Customer": customerName,
      "Mobile": customerMobile,
      "Address": customerAddress,
      "Remarks": customerRemarks,
    };

    final Map<String, String?> _invoiceInfo = {
      (receivedBy != null ? "Receipt No" : "Invoice No"): invoiceNo,
      "Date":
          date == null ? null : DateFormat('dd/MM/yyyy hh:mm a').format(date!),
      // "Bill Type": billType,
      if (soldBy != null) "Sold By": soldBy,
      if (saleBy != null) "Sale By": saleBy,
      if (receivedBy != null) "Received By": receivedBy,
    };
    return pw.Column(
      children: [
        pw.Column(
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            pw.Container(
              padding: const pw.EdgeInsets.only(top: 1.5),
              margin: const pw.EdgeInsets.only(bottom: 1.5),
              decoration: pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: AcnooPDFColors.kTextColor),
                ),
              ),
              child: pw.Text(
                flagTitle ?? "Invoice/Bill",
                style: pw.Theme.of(context).header5.copyWith(
                      fontWeight: pw.FontWeight.bold,
                      fontSize: 14,
                    ),
              ),
            ),
            pw.Text(
              "Terms of Payment",
              style: pw.Theme.of(context).paragraphStyle.copyWith(
                    fontSize: 8,
                  ),
            ),
            pw.SizedBox(height: pageSize.height * 0.005),
            pw.Align(
              child: pw.Text(
                (switch (billType) {
                  1 => 'Cash',
                  2 => 'Bank',
                  3 => 'Cheque',
                  4 => 'Mobile Banking',
                  5 => 'Loan',
                  6 => 'Due',
                  7 => 'Wallet',
                  99 => 'Due Cash',
                  100 => 'Due Wallet',
                  _ => 'Cash'
                }),
                style: pw.Theme.of(context).header5,
              ),
            ),
          ],
        ),
        pw.SizedBox(height: pageSize.height * 0.01),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            // Customer Info
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: _customerInfo.entries
                  .map(
                    (customerInfo) => pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.SizedBox(
                          width: pageSize.width *
                              (0.070 *
                                  switch (pdfTextSize) {
                                    PDFTextSizes.SMALL => 1.35,
                                    PDFTextSizes.MEDIUM => 1.65,
                                    PDFTextSizes.LARGE => 1.85,
                                  }),
                          child: pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                customerInfo.key,
                                style: _labelStyle(context),
                              ),
                              pw.Text(": ", style: _labelStyle(context)),
                            ],
                          ),
                        ),
                        pw.ConstrainedBox(
                          constraints: const pw.BoxConstraints(
                            minWidth: 20,
                            maxWidth: 200,
                          ),
                          child: pw.Text(
                            customerInfo.value ?? '',
                            style: _valueStyle(context),
                          ),
                        )
                      ],
                    ),
                  )
                  .toList(),
            ),

            // Invoice Info
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: _invoiceInfo.entries
                  .map(
                    (invoiceInfo) => pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.SizedBox(
                          width: pageSize.width *
                              (0.070 *
                                  switch (pdfTextSize) {
                                    PDFTextSizes.SMALL => 1.35,
                                    PDFTextSizes.MEDIUM => 1.65,
                                    PDFTextSizes.LARGE => 1.85,
                                  }),
                          child: pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                invoiceInfo.key,
                                style: _labelStyle(context),
                              ),
                              pw.Text(": ", style: _labelStyle(context)),
                            ],
                          ),
                        ),
                        pw.ConstrainedBox(
                          constraints: pw.BoxConstraints(
                            minWidth: 20,
                            maxWidth: switch (pdfTextSize) {
                              PDFTextSizes.SMALL => 200,
                              PDFTextSizes.MEDIUM => 180,
                              PDFTextSizes.LARGE => 170,
                            },
                          ),
                          child: pw.Text(
                            invoiceInfo.value ?? 'N/A',
                            style: _valueStyle(context),
                          ),
                        )
                      ],
                    ),
                  )
                  .toList(),
            )
          ],
        ),
      ],
    );
  }
}

class __InvoiceItemsTable extends pw.StatelessWidget {
  final Size pageSize;
  final InvoiceOverViewPDFModel? overViewPDFModel;
  final String currency;

  final bool showItemDiscount;
  final bool showItemWarranty;
  __InvoiceItemsTable(
    this.pageSize, {
    this.overViewPDFModel,
    this.showItemDiscount = true,
    this.showItemWarranty = true,
    this.currency = "\$",
  });
  @override
  pw.Widget build(pw.Context context) {
    return pw.TableHelper.fromTextArray(
      headerStyle: pw.Theme.of(context).paragraphStyle.copyWith(
            fontWeight: pw.FontWeight.bold,
          ),
      cellStyle: pw.Theme.of(context).paragraphStyle,
      border: pw.TableBorder.all(color: AcnooPDFColors.kTextColor),
      headerAlignments: <int, pw.Alignment>{
        0: pw.Alignment.center,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
        4: pw.Alignment.centerRight,
        5: pw.Alignment.centerRight,
        6: pw.Alignment.centerRight,
        7: pw.Alignment.centerRight,
      },
      cellAlignments: <int, pw.Alignment>{
        0: pw.Alignment.center,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
        4: pw.Alignment.center,
        5: pw.Alignment.center,
        6: pw.Alignment.center,
        7: pw.Alignment.center,
      },
      headerPadding: const pw.EdgeInsets.symmetric(
        horizontal: 4,
        vertical: 4,
      ),
      columnWidths: const <int, pw.TableColumnWidth>{
        // 0: pw.FlexColumnWidth(0.25),
        1: pw.FlexColumnWidth(2),
        // 2: pw.FlexColumnWidth(0.45),
        // 3: pw.FlexColumnWidth(0.35),
        // 4: pw.FlexColumnWidth(0.435),
        // 5: pw.FlexColumnWidth(0.5),
      },
      data: <List<String>>[
        // Table Header
        <String>[
          "S.L",
          "Product Description",
          if (showItemWarranty) "Warranty",
          "QTY",
          "Unit Price",
          if (showItemDiscount) "Discount",
          "Amount",
        ],

        // Table Data
        ...List.generate(overViewPDFModel?.items?.length ?? 0, (index) {
          final _item = overViewPDFModel?.items?[index];
          return [
            (index + 1).toString(),
            ("${(_item?.itemName ?? 'N/A')}${((_item?.serialNo == null || (_item?.serialNo?.isEmpty ?? true)) ? '' : '\nS/N: ${_item?.serialNo?.join(', ')}')}"),
            if (showItemWarranty) (_item?.warranty ?? 'N/A'),
            (nfu.addCommaSeparator(_item?.quantity ?? 0)),
            "$currency ${(nfu.addCommaSeparator(_item?.unitPrice ?? 0))}",
            if (showItemDiscount)
              "${_item!.isPercentDiscount ? '' : "$currency "}${(nfu.addCommaSeparator(_item.discount ?? 0))}${_item.isPercentDiscount ? ' %' : ""}",
            "$currency ${(nfu.addCommaSeparator(_item?.subtotalAmount ?? 0))}",
          ];
        })
      ],
    );
  }
}

class __InvoiceItemsCalculations extends pw.StatelessWidget {
  __InvoiceItemsCalculations(
    this.pageSize, {
    this.overViewPDFModel,
    this.currency = "\$",
    this.showInvoiceDiscount = true,
    this.showInvoiceVat = true,
    this.showInvoiceServiceCharge = true,
    this.showInvoicePreviousDue = true,
    this.showInvoiceCurrentDue = true,
  });
  final Size pageSize;
  final InvoiceOverViewPDFModel? overViewPDFModel;
  final String currency;

  final bool showInvoiceDiscount;
  final bool showInvoiceVat;
  final bool showInvoiceServiceCharge;
  final bool showInvoicePreviousDue;
  final bool showInvoiceCurrentDue;

  @override
  pw.Widget build(pw.Context context) {
    return pw.Padding(
      padding: const pw.EdgeInsets.fromLTRB(12, 2, 0, 12),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Expanded(
            flex: 4,
            child: pw.Center(
              child: pw.RichText(
                text: pw.TextSpan(
                  text: 'Amounts in words : ',
                  children: [
                    pw.TextSpan(
                      text: nfu.numberToWords(
                        overViewPDFModel?.invoiceGrandTotal ?? 0,
                      ),
                      style: pw.Theme.of(context).paragraphStyle,
                    )
                  ],
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
            ),
          ),
          pw.Spacer(flex: 1),
          pw.Expanded(
            flex: 3,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                // Sub-Total
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'Sub-Total',
                      style: pw.Theme.of(context).paragraphStyle,
                    ),
                    pw.Text(
                      "$currency ${nfu.addCommaSeparator(overViewPDFModel?.invoiceSubtotal)}",
                      textAlign: pw.TextAlign.end,
                      style: pw.Theme.of(context).paragraphStyle,
                    )
                  ],
                ),
                pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),

                // Discount Amount
                if (showInvoiceDiscount)
                  pw.Column(
                    children: [
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text(
                            'Discount ${overViewPDFModel?.invoiceDiscountPercentage ?? 0}%',
                            style: pw.Theme.of(context).paragraphStyle,
                          ),
                          pw.Text(
                            "$currency ${nfu.addCommaSeparator(overViewPDFModel?.invoiceDiscount)}",
                            textAlign: pw.TextAlign.end,
                            style: pw.Theme.of(context).paragraphStyle,
                          )
                        ],
                      ),
                      pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),
                    ],
                  ),

                // Add VAT
                if (showInvoiceVat)
                  pw.Column(
                    children: [
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text(
                            'Added VAT ${overViewPDFModel?.invoiceVatPercentage ?? 0}%',
                            style: pw.Theme.of(context).paragraphStyle,
                          ),
                          pw.Text(
                            "$currency ${nfu.addCommaSeparator(overViewPDFModel?.invoiceVat)}",
                            textAlign: pw.TextAlign.end,
                            style: pw.Theme.of(context).paragraphStyle,
                          )
                        ],
                      ),
                      pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),
                    ],
                  ),

                // Add Service Charges
                if (showInvoiceServiceCharge)
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'Add Service Charges',
                        style: pw.Theme.of(context).paragraphStyle,
                      ),
                      pw.Text(
                        "$currency ${nfu.addCommaSeparator(overViewPDFModel?.invoiceServiceCharge)}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle,
                      )
                    ],
                  ),

                pw.Divider(
                  color: AcnooPDFColors.kTextColor,
                  thickness: 0.75,
                  height: pageSize.height * 0.008,
                ),

                // Total Amount
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'Total Amount',
                      style: pw.Theme.of(context).header5.copyWith(
                            fontWeight: pw.FontWeight.bold,
                          ),
                    ),
                    pw.Text(
                      "$currency ${nfu.addCommaSeparator(overViewPDFModel?.invoiceGrandTotal)}",
                      textAlign: pw.TextAlign.end,
                      style: pw.Theme.of(context).header5.copyWith(
                            fontWeight: pw.FontWeight.bold,
                          ),
                    )
                  ],
                ),
                pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),

                // Receive Amount
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      'Receive Amount',
                      style: pw.Theme.of(context).paragraphStyle,
                    ),
                    pw.Text(
                      "$currency ${nfu.addCommaSeparator(overViewPDFModel?.paidAmount)}",
                      textAlign: pw.TextAlign.end,
                      style: pw.Theme.of(context).paragraphStyle,
                    )
                  ],
                ),
                pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),

                // Previous Due
                if (showInvoicePreviousDue)
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'Previous Due',
                        style: pw.Theme.of(context).paragraphStyle,
                      ),
                      pw.Text(
                        "$currency ${nfu.addCommaSeparator(overViewPDFModel?.previousDueAmount)}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle,
                      )
                    ],
                  ),

                if (showInvoiceCurrentDue)
                  pw.Divider(
                    color: AcnooPDFColors.kTextColor,
                    thickness: 0.75,
                    height: pageSize.height * 0.008,
                  ),

                // Current Due Amount
                if (showInvoiceCurrentDue)
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'Current Due Amount',
                        style: pw.Theme.of(context).header5.copyWith(
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                      pw.Text(
                        "$currency ${nfu.addCommaSeparator(overViewPDFModel?.currentDueAmount)}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).header5.copyWith(
                              fontWeight: pw.FontWeight.bold,
                            ),
                      )
                    ],
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class __InvoiceFooter extends pw.StatelessWidget {
  __InvoiceFooter(
    this.pageSize, {
    this.leftSignatureType,
    this.rightSignatureType,
    this.showCustomMessage = true,
    this.showMessageTitle = true,
    this.messageTitle,
    this.customMessage,
  });

  final String? leftSignatureType;
  final String? rightSignatureType;
  final Size pageSize;
  final bool showMessageTitle;
  final bool showCustomMessage;
  final String? messageTitle;
  final String? customMessage;

  @override
  pw.Widget build(pw.Context context) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 8),
      child: pw.Column(
        children: [
          (context.pagesCount == context.pageNumber)
              ? pw.Row(
                  children: [
                    pw.Container(
                      decoration: pw.BoxDecoration(
                        border: pw.Border(
                          top: pw.BorderSide(color: AcnooPDFColors.kTextColor),
                        ),
                      ),
                      child: pw.Text(
                        leftSignatureType ?? 'Customer Signaure',
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 8,
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                    pw.Spacer(flex: 6),
                    pw.Container(
                      decoration: pw.BoxDecoration(
                        border: pw.Border(
                          top: pw.BorderSide(color: AcnooPDFColors.kTextColor),
                        ),
                      ),
                      child: pw.Text(
                        rightSignatureType ?? 'Authorized Signature',
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 8,
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    )
                  ],
                )
              : pw.SizedBox.shrink(),

          // Custom Message
          if (context.pageNumber == context.pagesCount)
            (showMessageTitle || showCustomMessage)
                ? pw.SizedBox(height: pageSize.height * 0.02)
                : pw.SizedBox.shrink(),
          if (context.pageNumber == context.pagesCount)
            (showMessageTitle || showCustomMessage)
                ? pw.Align(
                    alignment: pw.Alignment.centerLeft,
                    child: pw.Container(
                      width: double.maxFinite,
                      padding: const pw.EdgeInsets.all(5),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: AcnooPDFColors.kTextColor),
                      ),
                      child: pw.RichText(
                        text: pw.TextSpan(
                          text: !showMessageTitle
                              ? ""
                              : "${messageTitle ?? 'Message Title'} : ",
                          children: !showCustomMessage
                              ? null
                              : [
                                  pw.TextSpan(
                                    text: customMessage ?? '',
                                    style: pw.Theme.of(context).paragraphStyle,
                                  )
                                ],
                          style: pw.Theme.of(context).paragraphStyle.copyWith(
                                fontWeight: pw.FontWeight.bold,
                              ),
                        ),
                      ),
                    ),
                  )
                : pw.SizedBox.shrink(),

          pw.SizedBox(height: pageSize.height * 0.005),

          pw.Row(
            children: [
              pw.Text(
                "Pages: ${context.pageNumber}/${context.pagesCount}",
                style: pw.Theme.of(context).paragraphStyle.copyWith(
                      color: AcnooPDFColors.kParagraphColor,
                    ),
              ),
              pw.Expanded(
                child: pw.Align(
                  alignment: pw.Alignment.center,
                  child: pw.Text(
                    'Developed by : acnoo.com',
                    textAlign: pw.TextAlign.center,
                    style: pw.Theme.of(context).paragraphStyle.copyWith(
                          color: AcnooPDFColors.kParagraphColor,
                        ),
                  ),
                ),
              )
            ],
          ),
          pw.SizedBox(height: pageSize.height * 0.005),

          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              "Printing Date & Time: ${DateFormat('dd/MM/yyyy hh:mm a').format(DateTime.now())}",
              style: pw.Theme.of(context).paragraphStyle.copyWith(
                    fontWeight: pw.FontWeight.normal,
                    color: AcnooPDFColors.kParagraphColor,
                    fontSize: 8,
                  ),
            ),
          )
        ],
      ),
    );
  }
}
