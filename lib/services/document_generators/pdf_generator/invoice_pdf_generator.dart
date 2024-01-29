// import 'dart:ui';

// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// import './save_mobile.dart' if (dart.library.html) './save_web.dart';
// import 'invoice_pdf_model.dart';

// class __PDFColors {
//   static final PdfColor kTextColor = PdfColor.fromHex('212121');
//   static final PdfColor kParagraphColor = PdfColor.fromHex('656565');
//   static final PdfColor kLineColor = PdfColor.fromHex('BEBEC1');
//   static final PdfColor kDividerColor = PdfColor.fromHex('D9D9D9');
// }

// class SalePurchaseInvoiceGenerator {
//   Future<void> generateSalesInvoice(SalePurcahsePDFModel? invoiceModel) async {
//     final pw.Document _document = pw.Document();
//     const PdfPageFormat _pageFormat = PdfPageFormat.a4;
//     final Size _pageSize = Size(
//       _pageFormat.availableWidth,
//       _pageFormat.availableHeight,
//     );

//     final pw.MultiPage _page = pw.MultiPage(
//       pageTheme: await _pageTheme(_pageFormat),
//       header: (context) => __CompanyHeader(
//         _pageSize,
//         companyName: invoiceModel?.companyInfoPDFModel?.companyName,
//         companyMobile: invoiceModel?.companyInfoPDFModel?.companyMobile,
//         companyEmail: invoiceModel?.companyInfoPDFModel?.companyEmail,
//         companyAddress: invoiceModel?.companyInfoPDFModel?.companyAddress,
//       ),
//       build: (context) => <pw.Widget>[
//         // Customer & Invoice Info
//         pw.Padding(
//           padding: pw.EdgeInsets.fromLTRB(
//             0,
//             _pageSize.height * 0.024,
//             0,
//             _pageSize.height * 0.016,
//           ),
//           child: __InvoiceHeader(
//             _pageSize,
//             customerName: invoiceModel?.invoiceHeaderPDFModel?.customerName,
//             customerMobile: invoiceModel?.invoiceHeaderPDFModel?.customerMobile,
//             customerAddress:
//                 invoiceModel?.invoiceHeaderPDFModel?.customerAddress,
//             customerRemarks:
//                 invoiceModel?.invoiceHeaderPDFModel?.customerRemarks,
//             invoiceNo: invoiceModel?.invoiceHeaderPDFModel?.invoiceNo,
//             date: invoiceModel?.invoiceHeaderPDFModel?.date,
//             billType: invoiceModel?.invoiceHeaderPDFModel?.billType,
//             saleBy: invoiceModel?.invoiceHeaderPDFModel?.saleBy,
//             soldBy: invoiceModel?.invoiceHeaderPDFModel?.soldBy,
//           ),
//         ),
//         // Items With Calculation
//         __InvoiceItems(
//           _pageSize,
//           overViewPDFModel: invoiceModel?.invoiceOverViewPDFModel,
//         ),

//         pw.Spacer(),

//         // Invoice Signature
//         __InvoiceSignature()
//       ],
//       footer: (context) => __InvoiceFooter(),
//     );

//     //------------------Save PDF------------------//
//     _document.addPage(_page);
//     final _bytes = await _document.save();
//     await saveAndLaunchFile(_bytes, 'Invoice.pdf');
//     //------------------Save PDF------------------//
//   }

//   Future<pw.PageTheme> _pageTheme(PdfPageFormat format) async {
//     final _newFormat = format.copyWith(
//       marginLeft: 24,
//       marginTop: 30,
//       marginRight: 24,
//       marginBottom: 30,
//     );

//     return pw.PageTheme(
//       pageFormat: _newFormat,
//       theme: pw.ThemeData.withFont(
//         base: await PdfGoogleFonts.interRegular(),
//         bold: await PdfGoogleFonts.interBold(),
//         boldItalic: await PdfGoogleFonts.interTightBoldItalic(),
//         italic: await PdfGoogleFonts.interTightItalic(),
//         icons: await PdfGoogleFonts.materialIcons(),
//       ),
//     );
//   }
// }

// class __CompanyHeader extends pw.StatelessWidget {
//   __CompanyHeader(
//     this.pageSize, {
//     // Header Props
//     this.companyLogo,
//     this.companyName,
//     this.companyMobile,
//     this.companyEmail,
//     this.companyAddress,

//     // Visibility Props
//     this.showCompanyLogo = true,
//     this.showCompanyName = true,
//     this.showCompanyMobile = true,
//     this.showCompanyEmail = true,
//     this.showCompanyAddress = true,
//   });

//   final Size pageSize;

//   // Header Props
//   final pw.ImageProvider? companyLogo;
//   final String? companyName;
//   final String? companyMobile;
//   final String? companyEmail;
//   final String? companyAddress;

//   // Visibility Props
//   final bool showCompanyLogo;
//   final bool showCompanyName;
//   final bool showCompanyMobile;
//   final bool showCompanyEmail;
//   final bool showCompanyAddress;

//   @override
//   pw.Widget build(pw.Context context) {
//     return pw.Column(
//       mainAxisSize: pw.MainAxisSize.min,
//       children: [
//         // Header Info
//         pw.Row(
//           mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: pw.CrossAxisAlignment.start,
//           children: [
//             // Company Logo
//             showCompanyLogo
//                 ? pw.Flexible(
//                     flex: 4,
//                     child: pw.Container(
//                       height: pageSize.width * 0.080,
//                       width: pageSize.width * 0.080,
//                       decoration: pw.BoxDecoration(
//                         color: PdfColors.red,
//                         image: companyLogo != null
//                             ? pw.DecorationImage(image: companyLogo!)
//                             : null,
//                       ),
//                     ),
//                   )
//                 : pw.SizedBox.shrink(),

//             pw.Spacer(flex: 4),

//             // Company Info
//             pw.Expanded(
//               flex: 12,
//               child: pw.Column(
//                 crossAxisAlignment: pw.CrossAxisAlignment.start,
//                 children: [
//                   // Company Name
//                   showCompanyName
//                       ? pw.Text(
//                           companyName ?? 'N/A',
//                           style: pw.Theme.of(context).header1.copyWith(
//                                 fontWeight: pw.FontWeight.bold,
//                                 color: __PDFColors.kTextColor,
//                               ),
//                         )
//                       : pw.SizedBox.shrink(),
//                   pw.SizedBox(height: pageSize.height * 0.004),

//                   // Company Mobile & Email Address
//                   pw.RichText(
//                     text: pw.TextSpan(
//                       children: [
//                         if (showCompanyMobile) ...[
//                           pw.TextSpan(
//                               text: 'Mobile : ${companyMobile ?? 'N/A'}'),
//                         ],
//                         if (showCompanyMobile && showCompanyEmail) ...[
//                           const pw.TextSpan(text: ', ')
//                         ],
//                         if (showCompanyEmail) ...[
//                           pw.TextSpan(text: 'Email : ${companyEmail ?? 'N/A'}'),
//                         ]
//                       ],
//                       style: pw.Theme.of(context).paragraphStyle.copyWith(
//                             color: __PDFColors.kParagraphColor,
//                           ),
//                     ),
//                     textAlign: pw.TextAlign.end,
//                   ),

//                   // Company Address
//                   showCompanyAddress
//                       ? pw.Text(
//                           companyAddress ?? 'N/A',
//                           style: pw.Theme.of(context).paragraphStyle.copyWith(
//                                 color: __PDFColors.kParagraphColor,
//                               ),
//                         )
//                       : pw.SizedBox.shrink(),
//                 ],
//               ),
//             )
//           ],
//         ),
//         pw.SizedBox(height: pageSize.height * 0.036),

//         // Invoice Flag,
//         pw.Align(
//           child: pw.Container(
//             padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: pw.BoxDecoration(
//               border: pw.Border.all(color: PdfColors.black, width: 1),
//               borderRadius: pw.BorderRadius.circular(13),
//             ),
//             child: pw.Text(
//               'Invoice/Bill',
//               style: pw.Theme.of(context).header3.copyWith(
//                     fontWeight: pw.FontWeight.bold,
//                   ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class __InvoiceHeader extends pw.StatelessWidget {
//   __InvoiceHeader(
//     this.pageSize, {
//     // Customer Props
//     this.customerName,
//     this.customerMobile,
//     this.customerAddress,
//     this.customerRemarks,

//     // Invoice Props
//     this.invoiceNo,
//     this.date,
//     this.billType,
//     this.soldBy,
//     this.saleBy,
//   });
//   final Size pageSize;

//   // Customer Info
//   final String? customerName;
//   final String? customerMobile;
//   final String? customerAddress;
//   final String? customerRemarks;

//   // Invoice Info
//   final String? invoiceNo;
//   final String? date;
//   final String? billType;
//   final String? soldBy;
//   final String? saleBy;

//   @override
//   pw.Widget build(pw.Context context) {
//     final Map<String, String?> _customerInfo = {
//       "Customer": customerName,
//       "Mobile": customerMobile,
//       "Address": customerAddress,
//       "Remarks": customerRemarks,
//     };

//     final Map<String, String?> _invoiceInfo = {
//       "Invoice No": invoiceNo,
//       "Date": date,
//       "Bill Type": billType,
//       "Sold By": soldBy,
//       "Sale By ": saleBy,
//     };
//     return pw.Row(
//       children: [
//         // Customer Info
//         pw.Flexible(
//           flex: 6,
//           child: pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.end,
//             children: _customerInfo.entries
//                 .map((customerInfo) => __InfoRow(
//                       context,
//                       pageSize,
//                       key: customerInfo.key,
//                       value: customerInfo.value,
//                       titleWidth: 18,
//                     ))
//                 .toList(),
//           ),
//         ),

//         // Invoice Info
//         pw.Flexible(
//           flex: 4,
//           child: pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.end,
//             children: _invoiceInfo.entries
//                 .map((invoiceInfo) => __InfoRow(
//                       context,
//                       pageSize,
//                       key: invoiceInfo.key,
//                       value: invoiceInfo.value,
//                       mainAxisAlignment: pw.MainAxisAlignment.end,
//                       titleAlignment: pw.TextAlign.end,
//                       valueAlignment: pw.TextAlign.end,
//                     ))
//                 .toList(),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class __InvoiceItems extends pw.StatelessWidget {
//   __InvoiceItems(this.pageSize, {this.overViewPDFModel});
//   final Size pageSize;
//   final InvoiceOverViewPDFModel? overViewPDFModel;

//   @override
//   pw.Widget build(pw.Context context) {
//     return pw.Column(
//       children: [
//         // Table Data
//         pw.Container(
//           decoration: pw.BoxDecoration(
//             border: pw.Border.all(
//               color: __PDFColors.kLineColor,
//               width: 1.0,
//               style: pw.BorderStyle.solid,
//             ),
//             borderRadius: pw.BorderRadius.circular(2),
//           ),
//           child: pw.TableHelper.fromTextArray(
//             border: pw.TableBorder.all(color: __PDFColors.kLineColor),
//             headerAlignments: <int, pw.Alignment>{
//               0: pw.Alignment.center,
//               1: pw.Alignment.centerLeft,
//               2: pw.Alignment.center,
//               3: pw.Alignment.center,
//               4: pw.Alignment.centerRight,
//               5: pw.Alignment.centerRight,
//             },
//             cellAlignments: <int, pw.Alignment>{
//               0: pw.Alignment.center,
//               1: pw.Alignment.centerLeft,
//               2: pw.Alignment.center,
//               3: pw.Alignment.center,
//               4: pw.Alignment.centerRight,
//               5: pw.Alignment.centerRight,
//             },
//             data: <List<String>>[
//               // Table Header
//               <String>[
//                 "S.L",
//                 "Product Description",
//                 "Warranty",
//                 "QTY",
//                 "Unit Price",
//                 "Amount",
//               ],

//               // Table Data
//               ...List.generate(overViewPDFModel?.items?.length ?? 0, (index) {
//                 final _item = overViewPDFModel?.items?[index];
//                 return [
//                   ('${index + 1}').toString(),
//                   (_item?.itemName ?? 'N/A'),
//                   (_item?.warranty ?? 'N/A'),
//                   (_item?.quantity.toString() ?? 'N/A'),
//                   (_item?.unitPrice.toString() ?? 'N/A'),
//                   (_item?.subtotalAmount.toString() ?? 'N/A'),
//                 ];
//               })
//             ],
//           ),
//         ),

//         pw.Padding(
//           padding: const pw.EdgeInsets.all(12),
//           child: pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Expanded(
//                 child: pw.Center(
//                   child: pw.Text(
//                     "Amounts in words ${_numberToWords(overViewPDFModel?.invoiceGrandTotal ?? 0)}",
//                   ),
//                 ),
//               ),
//               pw.SizedBox(width: pageSize.width * 0.10),
//               pw.Expanded(
//                 child: pw.Column(
//                   crossAxisAlignment: pw.CrossAxisAlignment.end,
//                   children: [
//                     // Sub-Total
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text('Sub-Total'),
//                         pw.Text(
//                           overViewPDFModel?.invoiceSubtotal?.toString() ?? '0',
//                           textAlign: pw.TextAlign.end,
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.006 * 2)),

//                     // Discount Amount
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text('Discount'),
//                         pw.Text(
//                           overViewPDFModel?.invoiceDiscount?.toString() ?? '0',
//                           textAlign: pw.TextAlign.end,
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.006 * 2)),

//                     // Add VAT
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text('Added VAT'),
//                         pw.Text(
//                           overViewPDFModel?.invoiceVat?.toString() ?? '0',
//                           textAlign: pw.TextAlign.end,
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.006 * 2)),

//                     // Add Service Charges
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text('Add Service Charges'),
//                         pw.Text(
//                           overViewPDFModel?.invoiceServiceCharge?.toString() ??
//                               '0',
//                           textAlign: pw.TextAlign.end,
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.008)),

//                     pw.Divider(color: __PDFColors.kDividerColor, thickness: 2),

//                     // Total Amount
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text(
//                           'Total Amount',
//                           style: pw.Theme.of(context).header5.copyWith(
//                                 fontWeight: pw.FontWeight.bold,
//                               ),
//                         ),
//                         pw.Text(
//                           overViewPDFModel?.invoiceGrandTotal?.toString() ??
//                               '0',
//                           textAlign: pw.TextAlign.end,
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.006 * 2)),

//                     // Receive Amount
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text('Receive Amount'),
//                         pw.Text(
//                           overViewPDFModel?.paidAmount?.toString() ?? '0',
//                           textAlign: pw.TextAlign.end,
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.006 * 2)),

//                     // Previous Due
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text('Previous Due'),
//                         pw.Text(
//                           overViewPDFModel?.previousDueAmount?.toString() ??
//                               '0',
//                           textAlign: pw.TextAlign.end,
//                           style: pw.Theme.of(context).header5.copyWith(
//                                 fontWeight: pw.FontWeight.bold,
//                               ),
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.006 * 2)),

//                     pw.Divider(color: __PDFColors.kDividerColor, thickness: 2),

//                     // Current Due Amount
//                     pw.Row(
//                       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                       children: [
//                         pw.Text(
//                           'Current Due Amount',
//                           style: pw.Theme.of(context).header5.copyWith(
//                                 fontWeight: pw.FontWeight.bold,
//                               ),
//                         ),
//                         pw.Text(
//                           overViewPDFModel?.previousDueAmount?.toString() ??
//                               '0',
//                           textAlign: pw.TextAlign.end,
//                           style: pw.Theme.of(context).header5.copyWith(
//                                 fontWeight: pw.FontWeight.bold,
//                               ),
//                         )
//                       ],
//                     ),
//                     pw.SizedBox(height: pageSize.width * (0.006 * 2)),
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class __InvoiceSignature extends pw.StatelessWidget {
//   @override
//   pw.Widget build(pw.Context context) {
//     return pw.Row(
//       children: [
//         pw.Expanded(
//           flex: 3,
//           child: pw.Column(
//             children: [
//               pw.Divider(color: __PDFColors.kDividerColor, thickness: 2),
//               pw.Text('Signaure of Customer'),
//             ],
//           ),
//         ),
//         pw.Spacer(flex: 6),
//         pw.Expanded(
//           flex: 3,
//           child: pw.Column(
//             children: [
//               pw.Divider(color: __PDFColors.kDividerColor, thickness: 2),
//               pw.Text('Signature of Authorized'),
//             ],
//           ),
//         )
//       ],
//     );
//   }
// }

// class __InvoiceFooter extends pw.StatelessWidget {
//   @override
//   pw.Widget build(pw.Context context) {
//     return pw.Padding(
//       padding: const pw.EdgeInsets.only(top: 16, bottom: 0),
//       child: pw.Align(
//         alignment: pw.Alignment.bottomCenter,
//         child: pw.Text(
//           'Developed by acnoo.com',
//           style: pw.Theme.of(context).paragraphStyle.copyWith(
//                 color: __PDFColors.kParagraphColor,
//               ),
//         ),
//       ),
//     );
//   }
// }

// class __InfoRow extends pw.StatelessWidget {
//   __InfoRow(
//     this.context,
//     this.pageSize, {
//     required this.key,
//     this.value,
//     this.titleWidth = 25,
//     this.titleAlignment = pw.TextAlign.start,
//     this.valueAlignment = pw.TextAlign.start,
//     this.mainAxisAlignment = pw.MainAxisAlignment.start,
//   });

//   final pw.Context context;
//   final Size pageSize;

//   final String key;
//   final String? value;
//   final double titleWidth;
//   final pw.TextAlign titleAlignment;
//   final pw.TextAlign valueAlignment;
//   final pw.MainAxisAlignment mainAxisAlignment;
//   @override
//   pw.Widget build(pw.Context context) {
//     return pw.Row(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       mainAxisAlignment: mainAxisAlignment,
//       children: [
//         pw.SizedBox(
//           width: pageSize.width * (titleWidth / 100),
//           child: pw.Text(
//             '$key${titleAlignment == pw.TextAlign.end ? ' : ' : ''}',
//             textAlign: titleAlignment,
//             style: pw.Theme.of(context).paragraphStyle.copyWith(
//                   color: __PDFColors.kTextColor,
//                 ),
//           ),
//         ),
//         pw.Expanded(
//           child: pw.Text(
//             '${titleAlignment == pw.TextAlign.end ? '' : ' : '} ${value ?? 'N/A'}',
//             textAlign: valueAlignment,
//             style: pw.Theme.of(context).paragraphStyle.copyWith(
//                   color: __PDFColors.kParagraphColor,
//                 ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// String _numberToWords(num inputNumber) {
//   if (inputNumber == 0) return 'Zero';

//   final List<String> units = [
//     '',
//     'One',
//     'Two',
//     'Three',
//     'Four',
//     'Five',
//     'Six',
//     'Seven',
//     'Eight',
//     'Nine'
//   ];

//   final List<String> teens = [
//     'Ten',
//     'Eleven',
//     'Twelve',
//     'Thirteen',
//     'Fourteen',
//     'Fifteen',
//     'Sixteen',
//     'Seventeen',
//     'Eighteen',
//     'Nineteen'
//   ];

//   final List<String> tens = [
//     '',
//     '',
//     'Twenty',
//     'Thirty',
//     'Forty',
//     'Fifty',
//     'Sixty',
//     'Seventy',
//     'Eighty',
//     'Ninety'
//   ];

//   String convertLessThanOneThousand(int number) {
//     if (number >= 100) {
//       return '${units[number ~/ 100]} Hundred ${convertLessThanOneThousand(number % 100)}';
//     } else if (number >= 10 && number <= 19) {
//       return teens[number - 10];
//     } else {
//       return '${tens[number ~/ 10]} ${units[number % 10]}';
//     }
//   }

//   String convert(num number) {
//     if (number == 0) {
//       return '';
//     } else if (number < 1000) {
//       return convertLessThanOneThousand(number.toInt()); // Convert to int here
//     } else {
//       String result = '';
//       for (int i = 0; number > 0; i++) {
//         if (number % 1000 != 0) {
//           result = '${convertLessThanOneThousand(number.toInt() % 1000)} ${[
//             '',
//             'Thousand',
//             'Million',
//             'Billion'
//           ][i]} $result';
//         }
//         number ~/= 1000;
//       }
//       return result.trim();
//     }
//   }

//   return convert(inputNumber);
// }
