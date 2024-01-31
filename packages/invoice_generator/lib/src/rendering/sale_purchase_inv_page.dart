import 'dart:ui';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../model/invoice_sale_purchase.dart';
import '../model/invoice_settings_model.dart';
import '../utils/number_formatter_util.dart' as nfu;
import '../utils/colors.dart';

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

  Future<pw.MultiPage> getPage() async => pw.MultiPage(
        pageTheme: pageTheme,
        header: (context) => __CompanyHeader(
          _pageSize(),
          companyName: invoiceModel.companyInfoPDFModel?.companyName,
          companyMobile: invoiceModel.companyInfoPDFModel?.companyMobile,
          companyEmail: invoiceModel.companyInfoPDFModel?.companyEmail,
          companyAddress: invoiceModel.companyInfoPDFModel?.companyAddress,
          // showCompanyLogo: false,
        ),
        build: (context) => <pw.Widget>[
          // Customer & Invoice Info
          pw.Padding(
            padding: pw.EdgeInsets.fromLTRB(
              0,
              _pageSize().height * 0.016,
              0,
              _pageSize().height * 0.016,
            ),
            child: __InvoiceHeader(
              _pageSize(),
              settingsModel.pdfTextSize,
              customerName: invoiceModel.invoiceHeaderPDFModel?.customerName,
              customerMobile:
                  invoiceModel.invoiceHeaderPDFModel?.customerMobile,
              customerAddress:
                  invoiceModel.invoiceHeaderPDFModel?.customerAddress,
              customerRemarks:
                  invoiceModel.invoiceHeaderPDFModel?.customerRemarks,
              invoiceNo: invoiceModel.invoiceHeaderPDFModel?.invoiceNo,
              date: invoiceModel.invoiceHeaderPDFModel?.date,
              billType: invoiceModel.invoiceHeaderPDFModel?.billType,
              saleBy: invoiceModel.invoiceHeaderPDFModel?.saleBy,
              soldBy: invoiceModel.invoiceHeaderPDFModel?.soldBy,
            ),
          ),
          // Items With Calculation
          __InvoiceItems(
            _pageSize(),
            overViewPDFModel: invoiceModel.invoiceOverViewPDFModel,
          ),

          pw.Spacer(),

          // Invoice Signature
          __InvoiceSignature(
            _pageSize(),
            messageTitle: invoiceModel.customMessagePDFModel?.messageTitle,
            customMessage: invoiceModel.customMessagePDFModel?.customMessage,
            showMessageTitle: true,
            showCustomMessage: true,
          )
        ],
        footer: (context) => __InvoiceFooter(),
      );
}

class __CompanyHeader extends pw.StatelessWidget {
  __CompanyHeader(
    this.pageSize, {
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
            ? pw.Flexible(
                flex: 4,
                child: pw.Container(
                  height: pageSize.width * 0.080,
                  width: pageSize.width * 0.080,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.red,
                    image: companyLogo != null
                        ? pw.DecorationImage(image: companyLogo!)
                        : null,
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
  });
  final Size pageSize;
  final PDFTextSizes pdfTextSize;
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
      "Invoice No": invoiceNo,
      "Date": date == null ? null : DateFormat('dd/MM/yyyy').format(date!),
      // "Bill Type": billType,
      "Sold By": soldBy,
      "Sale By ": saleBy,
    };
    return pw.Column(
      children: [
        pw.Column(
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            pw.Text(
              "Invoice/Bill",
              style: pw.Theme.of(context).header5.copyWith(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 14,
                  ),
            ),
            pw.Container(
              padding: const pw.EdgeInsets.only(top: 1.5),
              margin: const pw.EdgeInsets.only(top: 1.5),
              decoration: pw.BoxDecoration(
                border: pw.Border(
                  top: pw.BorderSide(color: AcnooPDFColors.kTextColor),
                ),
              ),
              child: pw.Text(
                "Terms of Payment",
                style: pw.Theme.of(context).paragraphStyle.copyWith(
                      fontSize: 8,
                    ),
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
                  _ => 'Cash'
                })
                    .toUpperCase(),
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
                            customerInfo.value ?? 'N/A',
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

class __InvoiceItems extends pw.StatelessWidget {
  __InvoiceItems(this.pageSize, {this.overViewPDFModel});
  final Size pageSize;
  final InvoiceOverViewPDFModel? overViewPDFModel;

  @override
  pw.Widget build(pw.Context context) {
    return pw.Column(
      children: [
        // Table Data
        pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: AcnooPDFColors.kLineColor,
              width: 1.0,
              style: pw.BorderStyle.solid,
            ),
            borderRadius: pw.BorderRadius.circular(2),
          ),
          child: pw.TableHelper.fromTextArray(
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
            },
            cellAlignments: <int, pw.Alignment>{
              0: pw.Alignment.center,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.center,
              3: pw.Alignment.center,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
            },
            headerPadding: const pw.EdgeInsets.symmetric(
              horizontal: 4,
              vertical: 4,
            ),
            columnWidths: const <int, pw.TableColumnWidth>{
              0: pw.FlexColumnWidth(0.25),
              1: pw.FlexColumnWidth(2),
              // 2: pw.FlexColumnWidth(0.45),
              3: pw.FlexColumnWidth(0.35),
              // 4: pw.FlexColumnWidth(0.435),
              5: pw.FlexColumnWidth(0.5),
            },
            data: <List<String>>[
              // Table Header
              <String>[
                "S.L",
                "Product Description",
                "Warranty",
                "QTY",
                "Unit Price",
                "Amount",
              ],

              // Table Data
              ...List.generate(overViewPDFModel?.items?.length ?? 0, (index) {
                final _item = overViewPDFModel?.items?[index];
                return [
                  ('${index + 100}').toString(),
                  (_item?.itemName ?? 'N/A'),
                  (_item?.warranty ?? 'N/A'),
                  (nfu.addCommaSeparator((_item?.quantity ?? 0) * 10)),
                  (nfu.addCommaSeparator((_item?.unitPrice ?? 0) * 100)),
                  (nfu.addCommaSeparator((_item?.subtotalAmount ?? 0) * 100)),
                ];
              })
            ],
          ),
        ),

        pw.Padding(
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
                          nfu.addCommaSeparator(
                              overViewPDFModel?.invoiceSubtotal),
                          textAlign: pw.TextAlign.end,
                          style: pw.Theme.of(context).paragraphStyle,
                        )
                      ],
                    ),
                    pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),

                    // Discount Amount
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          'Discount ${overViewPDFModel?.invoiceDiscountPercentage ?? 0}%',
                          style: pw.Theme.of(context).paragraphStyle,
                        ),
                        pw.Text(
                          nfu.addCommaSeparator(
                              overViewPDFModel?.invoiceDiscount),
                          textAlign: pw.TextAlign.end,
                          style: pw.Theme.of(context).paragraphStyle,
                        )
                      ],
                    ),
                    pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),

                    // Add VAT
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          'Added VAT ${overViewPDFModel?.invoiceVatPercentage ?? 0}%',
                          style: pw.Theme.of(context).paragraphStyle,
                        ),
                        pw.Text(
                          nfu.addCommaSeparator(overViewPDFModel?.invoiceVat),
                          textAlign: pw.TextAlign.end,
                          style: pw.Theme.of(context).paragraphStyle,
                        )
                      ],
                    ),
                    pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),

                    // Add Service Charges
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          'Add Service Charges',
                          style: pw.Theme.of(context).paragraphStyle,
                        ),
                        pw.Text(
                          nfu.addCommaSeparator(
                              overViewPDFModel?.invoiceServiceCharge),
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
                          nfu.addCommaSeparator(
                              overViewPDFModel?.invoiceGrandTotal),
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
                          nfu.addCommaSeparator(overViewPDFModel?.paidAmount),
                          textAlign: pw.TextAlign.end,
                          style: pw.Theme.of(context).paragraphStyle,
                        )
                      ],
                    ),
                    pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),

                    // Previous Due
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          'Previous Due',
                          style: pw.Theme.of(context).paragraphStyle,
                        ),
                        pw.Text(
                          nfu.addCommaSeparator(
                              overViewPDFModel?.previousDueAmount),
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

                    // Current Due Amount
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
                          nfu.addCommaSeparator(
                              overViewPDFModel?.previousDueAmount),
                          textAlign: pw.TextAlign.end,
                          style: pw.Theme.of(context).header5.copyWith(
                                fontWeight: pw.FontWeight.bold,
                              ),
                        )
                      ],
                    ),
                    pw.SizedBox(height: pageSize.width * (0.006 * 0.65)),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}

class __InvoiceSignature extends pw.StatelessWidget {
  __InvoiceSignature(
    this.pageSize, {
    this.showCustomMessage = true,
    this.showMessageTitle = true,
    this.messageTitle,
    this.customMessage,
  });
  final Size pageSize;
  final bool showMessageTitle;
  final bool showCustomMessage;
  final String? messageTitle;
  final String? customMessage;
  @override
  pw.Widget build(pw.Context context) {
    return pw.Column(
      children: [
        pw.Row(
          children: [
            pw.Container(
              decoration: pw.BoxDecoration(
                border: pw.Border(
                  top: pw.BorderSide(color: AcnooPDFColors.kTextColor),
                ),
              ),
              child: pw.Text(
                'Customer Signaure',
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
                'Authorized Signature',
                style: pw.Theme.of(context).paragraphStyle.copyWith(
                      fontSize: 8,
                      fontWeight: pw.FontWeight.bold,
                    ),
              ),
            )
          ],
        ),

        // Custom Message
        (showMessageTitle || showCustomMessage)
            ? pw.SizedBox(height: pageSize.height * 0.02)
            : pw.SizedBox.shrink(),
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
                                text: customMessage ??
                                    'Non voluptas sit. Numquam consequatur qui praesentium doloribus sit excepturi. Tenetur ut aut officiis ea repudiandae sed enim. Consequatur itaque autem officiis beatae.',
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
      ],
    );
  }
}

class __InvoiceFooter extends pw.StatelessWidget {
  @override
  pw.Widget build(pw.Context context) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 8),
      child: pw.Align(
        alignment: pw.Alignment.bottomCenter,
        child: pw.Text(
          'Developed by : acnoo.com',
          style: pw.Theme.of(context).paragraphStyle.copyWith(
                color: AcnooPDFColors.kParagraphColor,
              ),
        ),
      ),
    );
  }
}
