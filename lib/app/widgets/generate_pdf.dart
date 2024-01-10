import 'dart:async';
import 'dart:io';

// import 'dart:typed_data';
import 'package:electronics_pos/app/data/invoice_print_model.dart';
import 'package:electronics_pos/app/data/products/purchase/purchase_list_model.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

import 'package:pdf/pdf.dart';

import '../data/business/sales/sale/sales_list_model.dart';
import 'package:pdf/widgets.dart' as pw;

import '../data/user_info/user_info_model.dart';
import '../data/user_info/user_info_repo.dart';

///___________Sales_PDF_Formats____________________________________________________________________________________________________________________________
FutureOr<String> generateSaleDocument(
    {required SaleData saleInvoice,
    required UserInfo userInfo,
    required InvoicePrintModel settings}) async {
  final pw.Document doc = pw.Document();
  // double totalAmount({required SaleTransactionModel transactions}) {
  //   double amount = 0;
  //
  //   for (var element in transactions.productList!) {
  //     amount = amount + double.parse(element.subTotal) * double.parse(element.quantity.toString());
  //   }
  //
  //   return double.parse(amount.toStringAsFixed(2));
  // }

  doc.addPage(
    pw.MultiPage(
      // pageFormat: PdfPageFormat.letter.copyWith(marginBottom: 1.5 * PdfPageFormat.cm),
      margin: pw.EdgeInsets.zero,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      header: (pw.Context context) {
        return pw.Padding(
          padding: const pw.EdgeInsets.only(
              left: 20.0, right: 20, bottom: 20, top: 5),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              ///________Company_Name_________________________________________________________
              !(settings.printCompanyInfo?.companyName ?? false)
                  ? pw.SizedBox()
                  : pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.all(10.0),
                      child: pw.Center(
                        child: pw.Text(
                          userInfo.business?.name ?? 'Business Name',
                          style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              color: PdfColors.black,
                              fontSize: 22.0,
                              fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                    ),

              ///________Bill/Invoice_________________________________________________________
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10.0),
                child: pw.Center(
                    child: pw.Container(
                        decoration: pw.BoxDecoration(
                          border:
                              pw.Border.all(color: PdfColors.black, width: 0.5),
                          borderRadius:
                              const pw.BorderRadius.all(pw.Radius.circular(10)),
                        ),
                        child: pw.Padding(
                          padding: const pw.EdgeInsets.only(
                              top: 2.0, bottom: 2, left: 5, right: 5),
                          child: pw.Text(
                            'Bill/Invoice',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(
                                    color: PdfColors.black,
                                    fontSize: 16.0,
                                    fontWeight: pw.FontWeight.bold),
                          ),
                        ))),
              ),

              ///___________price_section_____________________________________________________
              pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    ///_________Left_Side__________________________________________________________
                    pw.Column(children: [
                      ///_____Name_______________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Customer',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            saleInvoice.party?.name ?? 'John Doe',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),

                      ///_____Phone_______________________________________
                      pw.SizedBox(height: 2),
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Phone',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            saleInvoice.party?.phone ?? '0123456789',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),

                      ///_____Address_______________________________________
                      pw.SizedBox(height: 2),
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Address',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            saleInvoice.party?.address ?? '',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),

                      ///_____Remarks_______________________________________
                      pw.SizedBox(height: 2),
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Remarks',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            saleInvoice.note ?? '',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                    ]),

                    ///_________Right_Side___________________________________________________________
                    pw.Column(children: [
                      ///______invoice_number_____________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Invoice',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 125.0,
                          child: pw.Text(
                            '#${saleInvoice.invoice ?? '000000'}',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                      pw.SizedBox(height: 2),

                      ///_________Sells By________________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Sells By',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 125.0,
                          child: pw.Text(
                            saleInvoice.note ?? 'Not Found',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                      pw.SizedBox(height: 2),

                      ///______Date__________________________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Date',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.Container(
                          width: 125.0,
                          child: pw.Text(
                            DateFormat('dd MMM yyyy').format(DateTime.tryParse(
                                saleInvoice.saleDate ?? '20230110 242000')!),
                            // DateTimeFormat.format(DateTime.parse(transactions.purchaseDate), format: AmericanDateTimeFormats.),
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                      pw.SizedBox(height: 2),

                      ///______Status____________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Status',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 125.0,
                          child: pw.Text(
                            saleInvoice.paidStatus ?? 'Due',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold),
                          ),
                        ),
                      ]),
                    ]),
                  ]),
            ],
          ),
        );
      },
      footer: (pw.Context context) {
        return pw.Column(children: [
          pw.Padding(
            padding: const pw.EdgeInsets.all(10.0),
            child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Container(
                    alignment: pw.Alignment.centerRight,
                    margin: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    padding: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    child: pw.Column(children: [
                      pw.Container(
                        width: 120.0,
                        height: 1.0,
                        color: PdfColors.black,
                      ),
                      pw.SizedBox(height: 4.0),
                      pw.Text(
                        'Signature of Customer',
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              color: PdfColors.black,
                              fontSize: 11,
                            ),
                      )
                    ]),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.centerRight,
                    margin: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    padding: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    child: pw.Column(children: [
                      pw.Container(
                        width: 120.0,
                        height: 1.0,
                        color: PdfColors.black,
                      ),
                      pw.SizedBox(height: 4.0),
                      pw.Text(
                        'Authorized Signature',
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              color: PdfColors.black,
                              fontSize: 11,
                            ),
                      )
                    ]),
                  ),
                ]),
          ),
          !(settings.printCompanyInfo?.address ?? false)
              ? pw.SizedBox()
              : pw.Container(
                  width: double.infinity,
                  decoration: pw.BoxDecoration(
                      border: pw.Border.all(width: 1, color: PdfColors.black)),
                  padding: const pw.EdgeInsets.all(5.0),
                  child: pw.Column(children: [
                    pw.Text('Shop Address: ${userInfo.address ?? 'Not Found'}',
                        maxLines: 3,
                        style: const pw.TextStyle(
                          color: PdfColors.black,
                          fontSize: 11,
                        )),
                  ]),
                  // child: pw.Center(child: ),
                ),
          pw.SizedBox(height: 5),
          pw.Text('Powered By Acnoo.com',
              style: const pw.TextStyle(fontSize: 10, color: PdfColors.black)),
        ]);
      },
      build: (pw.Context context) => <pw.Widget>[
        pw.Padding(
          padding:
              const pw.EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
          child: pw.Column(
            children: [
              ///___________Table__________________________________________________________
              pw.Table.fromTextArray(
                context: context,
                border: const pw.TableBorder(
                  left: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  right: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  bottom: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  top: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  verticalInside: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  horizontalInside: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                ),
                // headerDecoration: pw.BoxDecoration(color: PdfColor.fromHex('#D5D8DC')),
                columnWidths: <int, pw.TableColumnWidth>{
                  0: const pw.FlexColumnWidth(1),
                  1: const pw.FlexColumnWidth(6),
                  2: const pw.FlexColumnWidth(1.5),
                  3: const pw.FlexColumnWidth(1.5),
                  4: const pw.FlexColumnWidth(1.7),
                  5: const pw.FlexColumnWidth(1.5),
                },
                headerStyle: pw.TextStyle(
                    color: PdfColors.black,
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold),
                rowDecoration: const pw.BoxDecoration(color: PdfColors.white),
                // oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey100),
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
                data: <List<String>>[
                  <String>[
                    'SL',
                    'Product Description',
                    'Warranty',
                    'Quantity',
                    'Unit Price',
                    'Price'
                  ],
                  for (int i = 0; i < saleInvoice.saleDetails!.length; i++)
                    <String>[
                      ('${i + 1}'),
                      (saleInvoice.saleDetails!.elementAt(i).product?.name ??
                          'Not Found'),
                      ('Not Found'),
                      (saleInvoice.saleDetails!
                          .elementAt(i)
                          .quantity
                          .toString()),
                      (saleInvoice.saleDetails!
                          .elementAt(i)
                          .salePrice
                          .toString()),
                      (saleInvoice.saleDetails!
                          .elementAt(i)
                          .totalPrice
                          .toString()),
                    ],
                ],
              ),
              // pw.SizedBox(width: 5),
              pw.Paragraph(text: ""),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Payment Method: ${switch (saleInvoice.paymentTypeId) {
                            1 => "Cash",
                            2 => "Bank",
                            3 => "Cheque",
                            4 => "Mobile Banking",
                            5 => "Loan",
                            _ => "Cash"
                          }}",
                          style: const pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 10.0),
                        pw.Container(
                          width: 300,
                          child: pw.Text(
                            "In Word: ${amountToWords(saleInvoice.totalAmount?.toInt() ?? 0)}",
                            maxLines: 3,
                            style: pw.TextStyle(
                                color: PdfColors.black,
                                fontSize: 11,
                                fontWeight: pw.FontWeight.bold),
                          ),
                        )
                      ]),
                  pw.SizedBox(
                    width: 250.0,
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      mainAxisAlignment: pw.MainAxisAlignment.end,
                      children: [
                        pw.Column(children: [
                          ///________Total_Amount_____________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Total Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                '${saleInvoice.totalAmount?.toInt() ?? 0}',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///________vat_______________________________________________
                          !(settings.printTaxes?.vatgst ?? false)
                              ? pw.SizedBox()
                              : pw.Row(children: [
                                  pw.SizedBox(
                                    width: 100.0,
                                    child: pw.Text(
                                      'Vat',
                                      style: pw.Theme.of(context)
                                          .defaultTextStyle
                                          .copyWith(
                                            color: PdfColors.black,
                                            fontSize: 11,
                                          ),
                                    ),
                                  ),
                                  pw.Container(
                                    alignment: pw.Alignment.centerRight,
                                    width: 150.0,
                                    child: pw.Text(
                                      saleInvoice.vatAmount?.toString() ?? '0',
                                      style: pw.Theme.of(context)
                                          .defaultTextStyle
                                          .copyWith(
                                            color: PdfColors.black,
                                            fontSize: 11,
                                          ),
                                    ),
                                  ),
                                ]),
                          pw.SizedBox(height: 2),

                          ///________Service/Shipping__________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                "Service/Shipping",
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                'Not Found',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///_________divider__________________________________________
                          pw.Divider(
                              thickness: .5,
                              height: 0.5,
                              color: PdfColors.black),
                          pw.SizedBox(height: 2),

                          ///________Sub Total Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Sub-Total',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                saleInvoice.totalAmount?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///________Discount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Discount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                '- ${saleInvoice.discount?.toString() ?? '0'}',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///_________divider__________________________________________
                          pw.Divider(
                              thickness: .5,
                              height: 0.5,
                              color: PdfColors.black),
                          pw.SizedBox(height: 2),

                          ///________payable_Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 150.0,
                              child: pw.Text(
                                'Net Payable Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                        color: PdfColors.black,
                                        fontSize: 11,
                                        fontWeight: pw.FontWeight.bold),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 100.0,
                              child: pw.Text(
                                saleInvoice.grandTotal?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                        color: PdfColors.black,
                                        fontSize: 11,
                                        fontWeight: pw.FontWeight.bold),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///________Received_Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Received Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                saleInvoice.paidAmount?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///_________divider__________________________________________
                          pw.Divider(
                              thickness: .5,
                              height: 0.5,
                              color: PdfColors.black),
                          pw.SizedBox(height: 2),

                          ///________Received_Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Due Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            // pw.SizedBox(
                            //   width: 10.0,
                            //   child: pw.Text(
                            //     ':',
                            //     style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
                            //   ),
                            // ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                saleInvoice.dueAmount?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
              pw.Padding(padding: const pw.EdgeInsets.all(10)),
            ],
          ),
        ),
      ],
    ),
  );
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/${saleInvoice.invoice}.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generatePurchaseDocument(
    {required PurchaseData saleInvoice,
    required UserInfo userInfo,
    required InvoicePrintModel settings}) async {
  final pw.Document doc = pw.Document();
  // double totalAmount({required SaleTransactionModel transactions}) {
  //   double amount = 0;
  //
  //   for (var element in transactions.productList!) {
  //     amount = amount + double.parse(element.subTotal) * double.parse(element.quantity.toString());
  //   }
  //
  //   return double.parse(amount.toStringAsFixed(2));
  // }

  doc.addPage(
    pw.MultiPage(
      // pageFormat: PdfPageFormat.letter.copyWith(marginBottom: 1.5 * PdfPageFormat.cm),
      margin: pw.EdgeInsets.zero,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      header: (pw.Context context) {
        return pw.Padding(
          padding: const pw.EdgeInsets.only(
              left: 20.0, right: 20, bottom: 20, top: 5),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              ///________Company_Name_________________________________________________________
              !(settings.printCompanyInfo?.companyName ?? false)
                  ? pw.SizedBox()
                  : pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.all(10.0),
                      child: pw.Center(
                        child: pw.Text(
                          userInfo.business?.name ?? 'Business Name',
                          style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              color: PdfColors.black,
                              fontSize: 22.0,
                              fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                    ),

              ///________Bill/Invoice_________________________________________________________
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10.0),
                child: pw.Center(
                    child: pw.Container(
                        decoration: pw.BoxDecoration(
                          border:
                              pw.Border.all(color: PdfColors.black, width: 0.5),
                          borderRadius:
                              const pw.BorderRadius.all(pw.Radius.circular(10)),
                        ),
                        child: pw.Padding(
                          padding: const pw.EdgeInsets.only(
                              top: 2.0, bottom: 2, left: 5, right: 5),
                          child: pw.Text(
                            'Bill/Invoice',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(
                                    color: PdfColors.black,
                                    fontSize: 16.0,
                                    fontWeight: pw.FontWeight.bold),
                          ),
                        ))),
              ),

              ///___________price_section_____________________________________________________
              pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    ///_________Left_Side__________________________________________________________
                    pw.Column(children: [
                      ///_____Name_______________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Customer',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            saleInvoice.party?.name ?? 'John Doe',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),

                      ///_____Phone_______________________________________
                      pw.SizedBox(height: 2),
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Phone',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            saleInvoice.party?.phone ?? '0123456789',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),

                      ///_____Address_______________________________________
                      pw.SizedBox(height: 2),
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Address',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            '',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),

                      ///_____Remarks_______________________________________
                      pw.SizedBox(height: 2),
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 60.0,
                          child: pw.Text(
                            'Remarks',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 140.0,
                          child: pw.Text(
                            '',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                    ]),

                    ///_________Right_Side___________________________________________________________
                    pw.Column(children: [
                      ///______invoice_number_____________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Invoice',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 125.0,
                          child: pw.Text(
                            '#${saleInvoice.invoice ?? '000000'}',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                      pw.SizedBox(height: 2),

                      ///_________Sells By________________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Sells By',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 125.0,
                          child: pw.Text(
                            saleInvoice.note ?? 'Not Found',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                      pw.SizedBox(height: 2),

                      ///______Date__________________________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Date',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.Container(
                          width: 125.0,
                          child: pw.Text(
                            DateFormat('dd MMM yyyy').format(
                              saleInvoice.purchaseDate ??
                                  DateTime.tryParse('20230110 242000')!,
                            ),
                            // DateTimeFormat.format(DateTime.parse(transactions.purchaseDate), format: AmericanDateTimeFormats.),
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                      ]),
                      pw.SizedBox(height: 2),

                      ///______Status____________________________________________
                      pw.Row(children: [
                        pw.SizedBox(
                          width: 50.0,
                          child: pw.Text(
                            'Status',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 10.0,
                          child: pw.Text(
                            ':',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(color: PdfColors.black),
                          ),
                        ),
                        pw.SizedBox(
                          width: 125.0,
                          child: pw.Text(
                            saleInvoice.paidStatus ?? 'Due',
                            style: pw.Theme.of(context)
                                .defaultTextStyle
                                .copyWith(
                                    color: PdfColors.black,
                                    fontWeight: pw.FontWeight.bold),
                          ),
                        ),
                      ]),
                    ]),
                  ]),
            ],
          ),
        );
      },
      footer: (pw.Context context) {
        return pw.Column(children: [
          pw.Padding(
            padding: const pw.EdgeInsets.all(10.0),
            child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Container(
                    alignment: pw.Alignment.centerRight,
                    margin: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    padding: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    child: pw.Column(children: [
                      pw.Container(
                        width: 120.0,
                        height: 1.0,
                        color: PdfColors.black,
                      ),
                      pw.SizedBox(height: 4.0),
                      pw.Text(
                        'Signature of Customer',
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              color: PdfColors.black,
                              fontSize: 11,
                            ),
                      )
                    ]),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.centerRight,
                    margin: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    padding: const pw.EdgeInsets.only(
                        bottom: 3.0 * PdfPageFormat.mm),
                    child: pw.Column(children: [
                      pw.Container(
                        width: 120.0,
                        height: 1.0,
                        color: PdfColors.black,
                      ),
                      pw.SizedBox(height: 4.0),
                      pw.Text(
                        'Authorized Signature',
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              color: PdfColors.black,
                              fontSize: 11,
                            ),
                      )
                    ]),
                  ),
                ]),
          ),
          !(settings.printCompanyInfo?.address ?? false)
              ? pw.SizedBox()
              : pw.Container(
                  width: double.infinity,
                  decoration: pw.BoxDecoration(
                      border: pw.Border.all(width: 1, color: PdfColors.black)),
                  padding: const pw.EdgeInsets.all(5.0),
                  child: pw.Column(children: [
                    pw.Text('Shop Address: ${userInfo.address ?? 'Not Found'}',
                        maxLines: 3,
                        style: const pw.TextStyle(
                          color: PdfColors.black,
                          fontSize: 11,
                        )),
                  ]),
                  // child: pw.Center(child: ),
                ),
          pw.SizedBox(height: 5),
          pw.Text('Powered By Acnoo.com',
              style: const pw.TextStyle(fontSize: 10, color: PdfColors.black)),
        ]);
      },
      build: (pw.Context context) => <pw.Widget>[
        pw.Padding(
          padding:
              const pw.EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
          child: pw.Column(
            children: [
              ///___________Table__________________________________________________________
              pw.Table.fromTextArray(
                context: context,
                border: const pw.TableBorder(
                  left: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  right: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  bottom: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  top: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  verticalInside: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                  horizontalInside: pw.BorderSide(
                    color: PdfColors.grey600,
                  ),
                ),
                // headerDecoration: pw.BoxDecoration(color: PdfColor.fromHex('#D5D8DC')),
                columnWidths: <int, pw.TableColumnWidth>{
                  0: const pw.FlexColumnWidth(1),
                  1: const pw.FlexColumnWidth(6),
                  2: const pw.FlexColumnWidth(1.5),
                  3: const pw.FlexColumnWidth(1.5),
                  4: const pw.FlexColumnWidth(1.7),
                  5: const pw.FlexColumnWidth(1.5),
                },
                headerStyle: pw.TextStyle(
                    color: PdfColors.black,
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold),
                rowDecoration: const pw.BoxDecoration(color: PdfColors.white),
                // oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey100),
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
                data: <List<String>>[
                  <String>[
                    'SL',
                    'Product Description',
                    'Warranty',
                    'Quantity',
                    'Unit Price',
                    'Price'
                  ],
                  for (int i = 0; i < saleInvoice.purchaseDetails!.length; i++)
                    <String>[
                      ('${i + 1}'),
                      (saleInvoice.purchaseDetails!
                              .elementAt(i)
                              .product
                              ?.name ??
                          'Not Found'),
                      ('Not Found'),
                      (saleInvoice.purchaseDetails!
                          .elementAt(i)
                          .quantity
                          .toString()),
                      (saleInvoice.purchaseDetails!
                          .elementAt(i)
                          .salePrice
                          .toString()),
                      (saleInvoice.purchaseDetails!
                          .elementAt(i)
                          .totalPrice
                          .toString()),
                    ],
                ],
              ),
              // pw.SizedBox(width: 5),
              pw.Paragraph(text: ""),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Payment Method: ${switch (saleInvoice.paymentTypeId) {
                            1 => "Cash",
                            2 => "Bank",
                            3 => "Cheque",
                            4 => "Mobile Banking",
                            5 => "Loan",
                            _ => "Cash"
                          }}",
                          style: const pw.TextStyle(
                            color: PdfColors.black,
                            fontSize: 11,
                          ),
                        ),
                        pw.SizedBox(height: 10.0),
                        pw.Container(
                          width: 300,
                          child: pw.Text(
                            "In Word: ${amountToWords(saleInvoice.totalAmount?.toInt() ?? 0)}",
                            maxLines: 3,
                            style: pw.TextStyle(
                                color: PdfColors.black,
                                fontSize: 11,
                                fontWeight: pw.FontWeight.bold),
                          ),
                        )
                      ]),
                  pw.SizedBox(
                    width: 250.0,
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      mainAxisAlignment: pw.MainAxisAlignment.end,
                      children: [
                        pw.Column(children: [
                          ///________Total_Amount_____________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Total Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                '${saleInvoice.totalAmount?.toInt() ?? 0}',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///________vat_______________________________________________
                          !(settings.printTaxes?.vatgst ?? false)
                              ? pw.SizedBox()
                              : pw.Row(children: [
                                  pw.SizedBox(
                                    width: 100.0,
                                    child: pw.Text(
                                      'Vat',
                                      style: pw.Theme.of(context)
                                          .defaultTextStyle
                                          .copyWith(
                                            color: PdfColors.black,
                                            fontSize: 11,
                                          ),
                                    ),
                                  ),
                                  pw.Container(
                                    alignment: pw.Alignment.centerRight,
                                    width: 150.0,
                                    child: pw.Text(
                                      saleInvoice.vatAmount?.toString() ?? '0',
                                      style: pw.Theme.of(context)
                                          .defaultTextStyle
                                          .copyWith(
                                            color: PdfColors.black,
                                            fontSize: 11,
                                          ),
                                    ),
                                  ),
                                ]),
                          pw.SizedBox(height: 2),

                          ///________Service/Shipping__________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                "Service/Shipping",
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                'Not Found',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///_________divider__________________________________________
                          pw.Divider(
                              thickness: .5,
                              height: 0.5,
                              color: PdfColors.black),
                          pw.SizedBox(height: 2),

                          ///________Sub Total Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Sub-Total',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                saleInvoice.totalAmount?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///________Discount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Discount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                '- ${saleInvoice.discount?.toString() ?? '0'}',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///_________divider__________________________________________
                          pw.Divider(
                              thickness: .5,
                              height: 0.5,
                              color: PdfColors.black),
                          pw.SizedBox(height: 2),

                          ///________payable_Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 150.0,
                              child: pw.Text(
                                'Net Payable Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                        color: PdfColors.black,
                                        fontSize: 11,
                                        fontWeight: pw.FontWeight.bold),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 100.0,
                              child: pw.Text(
                                saleInvoice.grandTotal?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                        color: PdfColors.black,
                                        fontSize: 11,
                                        fontWeight: pw.FontWeight.bold),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///________Received_Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Received Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                saleInvoice.paidAmount?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),

                          ///_________divider__________________________________________
                          pw.Divider(
                              thickness: .5,
                              height: 0.5,
                              color: PdfColors.black),
                          pw.SizedBox(height: 2),

                          ///________Received_Amount_______________________________________________
                          pw.Row(children: [
                            pw.SizedBox(
                              width: 100.0,
                              child: pw.Text(
                                'Due Amount',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                            // pw.SizedBox(
                            //   width: 10.0,
                            //   child: pw.Text(
                            //     ':',
                            //     style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
                            //   ),
                            // ),
                            pw.Container(
                              alignment: pw.Alignment.centerRight,
                              width: 150.0,
                              child: pw.Text(
                                saleInvoice.dueAmount?.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .defaultTextStyle
                                    .copyWith(
                                      color: PdfColors.black,
                                      fontSize: 11,
                                    ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 2),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
              pw.Padding(padding: const pw.EdgeInsets.all(10)),
            ],
          ),
        ),
      ],
    ),
  );
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/${saleInvoice.invoice}.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateSalesReportPdf(
    {required List<List<String>> salesReport,
    required String fromDate,
    required String toDate}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  doc.addPage(
    pw.MultiPage(
        // pageFormat: PdfPageFormat.letter.copyWith(marginBottom: 1.5 * PdfPageFormat.cm),

        margin: pw.EdgeInsets.all(20),
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        mainAxisAlignment: pw.MainAxisAlignment.start,
        header: (pw.Context context) {
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(children: [
                  pw.Text('aPOS',
                      style: pw.TextStyle(
                          fontSize: 20, fontWeight: pw.FontWeight.bold)),
                  pw.Text('Total In Solution',
                      style: pw.TextStyle(fontSize: 14)),
                ]),
                pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(userInfo?.business?.name ?? "N/A",
                          style: pw.TextStyle(
                              fontSize: 20, fontWeight: pw.FontWeight.bold)),
                      pw.Text(userInfo?.business?.businessAddress ?? "N/A",
                          style: pw.TextStyle(fontSize: 14)),
                      pw.Text('Phone: ${userInfo?.phone ?? "N/A"}',
                          style: pw.TextStyle(fontSize: 14)),
                    ])
              ]);
        },
        build: (pw.Context context) => <pw.Widget>[
              pw.SizedBox(height: 10),
              pw.Divider(),
              pw.SizedBox(height: 10),
              pw.Text('Sales Report',
                  style: pw.TextStyle(
                      fontSize: 20, fontWeight: pw.FontWeight.bold)),
              pw.Text('Date Range: $fromDate - $toDate',
                  style: pw.TextStyle(fontSize: 14)),
              pw.SizedBox(height: 10),
              pw.TableHelper.fromTextArray(data: salesReport),
            ],
        footer: (pw.Context context) {
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Developed by: Acnoo.com',
                    style: pw.TextStyle(fontSize: 10)),
                pw.Text('Page ${context.pageNumber}',
                    style: pw.TextStyle(fontSize: 10)),
              ]);
        }),
  );
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/salesreport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generatePurchaseReportPdf(
    {required List<List<String>> purchaseReport,
    required String fromDate,
    required String toDate}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  doc.addPage(
    pw.MultiPage(
        // pageFormat: PdfPageFormat.letter.copyWith(marginBottom: 1.5 * PdfPageFormat.cm),
        margin: pw.EdgeInsets.all(30),
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        mainAxisAlignment: pw.MainAxisAlignment.start,
        header: (pw.Context context) {
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(children: [
                  pw.Text('aPOS',
                      style: pw.TextStyle(
                          fontSize: 20, fontWeight: pw.FontWeight.bold)),
                  pw.Text('Total In Solution',
                      style: pw.TextStyle(fontSize: 14)),
                ]),
                pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(userInfo?.business?.name ?? "N/A",
                          style: pw.TextStyle(
                              fontSize: 20, fontWeight: pw.FontWeight.bold)),
                      pw.Text(userInfo?.business?.businessAddress ?? "N/A",
                          style: pw.TextStyle(fontSize: 14)),
                      pw.Text('Phone: ${userInfo?.phone ?? "N/A"}',
                          style: pw.TextStyle(fontSize: 14)),
                    ])
              ]);
        },
        build: (pw.Context context) => <pw.Widget>[
              pw.SizedBox(height: 10),
              pw.Divider(),
              pw.SizedBox(height: 10),
              pw.Text('Purchase Report',
                  style: pw.TextStyle(
                      fontSize: 20, fontWeight: pw.FontWeight.bold)),
              pw.Text('Date Range: $fromDate - $toDate',
                  style: pw.TextStyle(fontSize: 14)),
              pw.SizedBox(height: 10),
              pw.TableHelper.fromTextArray(data: purchaseReport),
            ],
        footer: (pw.Context context) {
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Developed by: Acnoo.com',
                    style: pw.TextStyle(fontSize: 10)),
                pw.Text('Page ${context.pageNumber}',
                    style: pw.TextStyle(fontSize: 10)),
              ]);
        }),
  );
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/purchasereport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateStockReportPdf(
    {required List<List<String>> stockReport}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  doc.addPage(
    pw.MultiPage(
        // pageFormat: PdfPageFormat.letter.copyWith(marginBottom: 1.5 * PdfPageFormat.cm),
        margin: pw.EdgeInsets.all(30),
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        mainAxisAlignment: pw.MainAxisAlignment.start,
        header: (pw.Context context) {
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(children: [
                  pw.Text('aPOS',
                      style: pw.TextStyle(
                          fontSize: 20, fontWeight: pw.FontWeight.bold)),
                  pw.Text('Total In Solution',
                      style: pw.TextStyle(fontSize: 14)),
                ]),
                pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(userInfo?.business?.name ?? "N/A",
                          style: pw.TextStyle(
                              fontSize: 20, fontWeight: pw.FontWeight.bold)),
                      pw.Text(userInfo?.business?.businessAddress ?? "N/A",
                          style: pw.TextStyle(fontSize: 14)),
                      pw.Text('Phone: ${userInfo?.phone ?? "N/A"}',
                          style: pw.TextStyle(fontSize: 14)),
                    ])
              ]);
        },
        build: (pw.Context context) => <pw.Widget>[
          pw.SizedBox(height: 10),
          pw.Divider(),
          pw.SizedBox(height: 10),
          pw.Text('Stock Report',

              style: pw.TextStyle(
                  fontSize: 20, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 10),
              pw.TableHelper.fromTextArray(data: stockReport),
            ],
        footer: (pw.Context context) {
          return pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text('Developed by: Acnoo.com',
                    style: pw.TextStyle(fontSize: 10)),
                pw.Text('Page ${context.pageNumber}',
                    style: pw.TextStyle(fontSize: 10)),
              ]);
        }),
  );
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/stockreport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

String amountToWords(int amount) {
  final List<String> units = [
    '',
    'one',
    'two',
    'three',
    'four',
    'five',
    'six',
    'seven',
    'eight',
    'nine'
  ];
  final List<String> tens = [
    '',
    '',
    'twenty',
    'thirty',
    'forty',
    'fifty',
    'sixty',
    'seventy',
    'eighty',
    'ninety'
  ];
  final List<String> teens = [
    'ten',
    'eleven',
    'twelve',
    'thirteen',
    'fourteen',
    'fifteen',
    'sixteen',
    'seventeen',
    'eighteen',
    'nineteen'
  ];

  if (amount == 0) {
    return 'zero';
  }

  String words = '';
  if ((amount ~/ 1000) > 0) {
    words += '${amountToWords(amount ~/ 1000)} thousand ';
    amount %= 1000;
  }
  if ((amount ~/ 100) > 0) {
    words += '${units[amount ~/ 100]} hundred ';
    amount %= 100;
  }
  if (amount > 0) {
    if (words.isNotEmpty) {
      words += 'and ';
    }
    if (amount < 10) {
      words += units[amount];
    } else if (amount < 20) {
      words += teens[amount - 10];
    } else {
      words += '${tens[amount ~/ 10]} ${units[amount % 10]}';
    }
  }

  return words.trim();
}

// FutureOr<Uint8List> generateSaleDocumentStyle2({required SaleTransactionModel transactions, required PersonalInformationModel personalInformation}) async {
//   final pw.Document doc = pw.Document();
//   final netImage = await networkImage(
//     'https://www.nfet.net/nfet.jpg',
//   );
//   doc.addPage(
//     pw.MultiPage(
//       pageFormat: PdfPageFormat.letter.copyWith(marginBottom: 1.5 * PdfPageFormat.cm),
//       margin: pw.EdgeInsets.zero,
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       header: (pw.Context context) {
//         return pw.Padding(
//           padding: const pw.EdgeInsets.all(20.0),
//           child: pw.Column(
//             children: [
//               pw.Row(children: [
//                 pw.Container(
//                   height: 50.0,
//                   width: 50.0,
//                   alignment: pw.Alignment.centerRight,
//                   margin: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
//                   padding: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
//                   decoration: pw.BoxDecoration(image: pw.DecorationImage(image: netImage), shape: pw.BoxShape.circle),
//                 ),
//                 pw.SizedBox(width: 10.0),
//                 pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
//                   pw.Text(
//                     personalInformation.companyName,
//                     style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black, fontSize: 25.0, fontWeight: pw.FontWeight.bold),
//                   ),
//                   pw.Text(
//                     'Address: ${personalInformation.countryName}',
//                     style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.red),
//                   ),
//                   pw.Text(
//                     'Tel: ${personalInformation.phoneNumber!}',
//                     style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.red),
//                   ),
//                 ]),
//               ]),
//               pw.SizedBox(height: 30.0),
//               pw.Row(children: [
//                 pw.Expanded(
//                   child: pw.Container(
//                     height: 40.0,
//                     color: PdfColor.fromHex('#007AD0'),
//                   ),
//                 ),
//                 pw.Padding(
//                   padding: const pw.EdgeInsets.only(left: 10.0, right: 10.0),
//                   child: pw.Text(
//                     'INVOICE',
//                     style: pw.TextStyle(
//                       color: PdfColors.black,
//                       fontWeight: pw.FontWeight.bold,
//                       fontSize: 25.0,
//                     ),
//                   ),
//                 ),
//                 pw.Container(
//                   height: 40.0,
//                   color: PdfColor.fromHex('#007AD0'),
//                   width: 100,
//                 ),
//               ]),
//               pw.SizedBox(height: 30.0),
//               pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//                 pw.Column(children: [
//                   pw.Row(children: [
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         'Bill To',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 10.0,
//                       child: pw.Text(
//                         ':',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         transactions.customerName,
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                   ]),
//                   pw.Row(children: [
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         'Phone',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 10.0,
//                       child: pw.Text(
//                         ':',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         transactions.customerPhone,
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                   ]),
//                 ]),
//                 pw.Column(children: [
//                   pw.Row(children: [
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         'Sells By',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 10.0,
//                       child: pw.Text(
//                         ':',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         'Admin',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                   ]),
//                   pw.Row(children: [
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         'Invoice Number',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 10.0,
//                       child: pw.Text(
//                         ':',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         '#${transactions.invoiceNumber}',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                   ]),
//                   pw.Row(children: [
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         'Date',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 10.0,
//                       child: pw.Text(
//                         ':',
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                     pw.SizedBox(
//                       width: 100.0,
//                       child: pw.Text(
//                         DateTimeFormat.format(DateTime.parse(transactions.purchaseDate), format: 'D, M j'),
//                         style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                       ),
//                     ),
//                   ]),
//                 ]),
//               ]),
//             ],
//           ),
//         );
//       },
//       footer: (pw.Context context) {
//         return pw.Column(children: [
//           pw.Padding(
//             padding: const pw.EdgeInsets.all(10.0),
//             child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//               pw.Container(
//                 alignment: pw.Alignment.centerRight,
//                 margin: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
//                 padding: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
//                 child: pw.Column(children: [
//                   pw.Container(
//                     width: 120.0,
//                     height: 2.0,
//                     color: PdfColors.black,
//                   ),
//                   pw.SizedBox(height: 4.0),
//                   pw.Text(
//                     'Customer Signature',
//                     style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                   )
//                 ]),
//               ),
//               pw.Container(
//                 alignment: pw.Alignment.centerRight,
//                 margin: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
//                 padding: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
//                 child: pw.Column(children: [
//                   pw.Container(
//                     width: 120.0,
//                     height: 2.0,
//                     color: PdfColors.black,
//                   ),
//                   pw.SizedBox(height: 4.0),
//                   pw.Text(
//                     'Authorized Signature',
//                     style: pw.Theme.of(context).defaultTextStyle.copyWith(color: PdfColors.black),
//                   )
//                 ]),
//               ),
//             ]),
//           ),
//           pw.Container(
//             width: double.infinity,
//             color: PdfColors.black,
//             padding: const pw.EdgeInsets.all(10.0),
//             child: pw.Center(child: pw.Text('Powered By Maan Technology', style: pw.TextStyle(color: PdfColors.white, fontWeight: pw.FontWeight.bold))),
//           ),
//         ]);
//       },
//       build: (pw.Context context) => <pw.Widget>[
//         pw.Padding(
//           padding: const pw.EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
//           child: pw.Column(
//             children: [
//               pw.Table.fromTextArray(
//                   context: context,
//                   border: const pw.TableBorder(
//                       left: pw.BorderSide(
//                         color: PdfColors.black,
//                       ),
//                       right: pw.BorderSide(
//                         color: PdfColors.black,
//                       ),
//                       bottom: pw.BorderSide(
//                         color: PdfColors.black,
//                       )),
//                   headerDecoration: pw.BoxDecoration(color: PdfColor.fromHex('#007AD0')),
//                   columnWidths: <int, pw.TableColumnWidth>{
//                     0: const pw.FlexColumnWidth(1),
//                     1: const pw.FlexColumnWidth(6),
//                     2: const pw.FlexColumnWidth(2),
//                     3: const pw.FlexColumnWidth(2),
//                     4: const pw.FlexColumnWidth(2),
//                   },
//                   headerStyle: pw.TextStyle(color: PdfColors.white, fontWeight: pw.FontWeight.bold),
//                   rowDecoration: const pw.BoxDecoration(color: PdfColors.white),
//                   oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey100),
//                   headerAlignments: <int, pw.Alignment>{
//                     0: pw.Alignment.center,
//                     1: pw.Alignment.centerLeft,
//                     2: pw.Alignment.center,
//                     3: pw.Alignment.centerRight,
//                     4: pw.Alignment.centerRight,
//                   },
//                   cellAlignments: <int, pw.Alignment>{
//                     0: pw.Alignment.center,
//                     1: pw.Alignment.centerLeft,
//                     2: pw.Alignment.center,
//                     3: pw.Alignment.centerRight,
//                     4: pw.Alignment.centerRight,
//                   },
//                   data: <List<String>>[
//                     <String>['SL', 'Item', 'Quantity', 'Unit Price', 'Total Price'],
//                     for (int i = 0; i < transactions.productList!.length; i++)
//                       <String>[
//                         ('${i + 1}'),
//                         (transactions.productList!.elementAt(i).productName.toString()),
//                         (transactions.productList!.elementAt(i).quantity.toString()),
//                         (transactions.productList!.elementAt(i).subTotal),
//                         ((int.parse(transactions.productList!.elementAt(i).subTotal) * transactions.productList!.elementAt(i).quantity.toInt()).toString())
//                       ],
//                   ]),
//               pw.Paragraph(text: ""),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
//                     pw.Text(
//                       "Payment Method: ${transactions.paymentType}",
//                       style: const pw.TextStyle(
//                         color: PdfColors.black,
//                       ),
//                     ),
//                     pw.SizedBox(height: 10.0),
//                     pw.Text(
//                       "Amount in Word",
//                       style: pw.TextStyle(color: PdfColors.black, fontWeight: pw.FontWeight.bold),
//                     ),
//                     // pw.SizedBox(height: 10.0),
//                     // pw.Text(
//                     //   NumberToCharacterConverter('en').convertDouble(transactions.totalAmount).toUpperCase(),
//                     //   style: pw.TextStyle(
//                     //       color: PdfColors.black,
//                     //       fontWeight: pw.FontWeight.bold
//                     //   ),
//                     // ),
//                   ]),
//                   pw.SizedBox(
//                     width: 150.0,
//                     child: pw.Column(
//                       crossAxisAlignment: pw.CrossAxisAlignment.end,
//                       mainAxisAlignment: pw.MainAxisAlignment.end,
//                       children: [
//                         pw.SizedBox(height: 10.0),
//                         pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//                           pw.SizedBox(
//                             width: 100.0,
//                             child: pw.Text(
//                               "Service/Shipping:",
//                               style: const pw.TextStyle(
//                                 color: PdfColors.black,
//                               ),
//                             ),
//                           ),
//                           pw.Text(
//                             transactions.serviceCharge.toString(),
//                             style: const pw.TextStyle(
//                               color: PdfColors.black,
//                             ),
//                           ),
//                         ]),
//                         pw.SizedBox(height: 10.0),
//                         pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//                           pw.SizedBox(
//                             width: 100.0,
//                             child: pw.Text(
//                               "VAT/GST:",
//                               style: const pw.TextStyle(
//                                 color: PdfColors.black,
//                               ),
//                             ),
//                           ),
//                           pw.Text(
//                             transactions.vat.toString(),
//                             style: const pw.TextStyle(
//                               color: PdfColors.black,
//                             ),
//                           ),
//                         ]),
//                         pw.SizedBox(height: 10.0),
//                         pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//                           pw.SizedBox(
//                             width: 100.0,
//                             child: pw.Text(
//                               "Discount:",
//                               style: const pw.TextStyle(
//                                 color: PdfColors.black,
//                               ),
//                             ),
//                           ),
//                           pw.Text(
//                             transactions.discountAmount.toString(),
//                             style: const pw.TextStyle(
//                               color: PdfColors.black,
//                             ),
//                           ),
//                         ]),
//                         pw.SizedBox(height: 10.0),
//                         pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//                           pw.SizedBox(
//                             width: 100.0,
//                             child: pw.Text(
//                               "Subtotal:",
//                               style: const pw.TextStyle(
//                                 color: PdfColors.black,
//                               ),
//                             ),
//                           ),
//                           pw.Text(
//                             "${transactions.totalAmount}",
//                             style: const pw.TextStyle(
//                               color: PdfColors.black,
//                             ),
//                           ),
//                         ]),
//                         pw.SizedBox(height: 10.0),
//                         pw.Container(
//                           color: PdfColor.fromHex('#007AD0'),
//                           width: 150.0,
//                           padding: const pw.EdgeInsets.all(10.0),
//                           child: pw.Text("Total Amount: ${transactions.totalAmount}", style: pw.TextStyle(color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
//                         ),
//                         pw.SizedBox(height: 10.0),
//                         pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//                           pw.SizedBox(
//                             width: 100.0,
//                             child: pw.Text(
//                               "Paid:",
//                               style: const pw.TextStyle(
//                                 color: PdfColors.black,
//                               ),
//                             ),
//                           ),
//                           pw.Text(
//                             "${transactions.totalAmount! - transactions.dueAmount!}",
//                             style: const pw.TextStyle(
//                               color: PdfColors.black,
//                             ),
//                           ),
//                         ]),
//                         pw.SizedBox(height: 10.0),
//                         pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
//                           pw.SizedBox(
//                             width: 100.0,
//                             child: pw.Text(
//                               "Due:",
//                               style: const pw.TextStyle(
//                                 color: PdfColors.black,
//                               ),
//                             ),
//                           ),
//                           pw.Text(
//                             transactions.dueAmount.toString(),
//                             style: const pw.TextStyle(
//                               color: PdfColors.black,
//                             ),
//                           ),
//                         ]),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               pw.Padding(padding: const pw.EdgeInsets.all(10)),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
//
//   return doc.save();
// }
