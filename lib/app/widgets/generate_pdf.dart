import 'dart:async';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../core/helpers/extensions.dart';
import '../data/business/due_list/due_collection_list_model.dart' as dclm;
import '../data/business/due_list/due_list_model.dart' as dlm;
import '../data/business/income_expense/expense_list_model.dart' as expense;
import '../data/business/income_expense/income_list_model.dart' as income;
import '../data/business/sales/sale/sales_list_model.dart';
import '../data/business/sales/sale/return_sales_model.dart' as rSm;
import '../data/business/sales/sale_loss_profit_model.dart' as slp;
import '../data/invoice_print_model.dart';
import '../data/products/products/products_model.dart' as productsModel;
import '../data/products/purchase/purchase_list_model.dart';
import '../data/products/purchase/purchase_return_list_model.dart' as prlm;
import '../data/products/warehouse/warehouse_model.dart' as wm;
import '../data/business/parties/party_ledger_list_model.dart' as ledger;

import '../data/user_info/user_info_model.dart';
import '../data/user_info/user_info_repo.dart';
import 'constants.dart';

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
                            DateFormat('dd MMM yyyy')
                                .format(saleInvoice.saleDate!),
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
                      (saleInvoice.saleDetails!
                              .elementAt(i)
                              .productStock
                              ?.product
                              ?.name ??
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
                              .productStock
                              ?.product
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
                                      saleInvoice.vat?.toString() ?? '0',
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

//----------------------Page Theme----------------------//
Future<pw.PageTheme> _pageTheme(PdfPageFormat format) async {
  final _newFormat = format.copyWith(
    marginLeft: 20,
    marginTop: 10,
    marginRight: 20,
    marginBottom: 10,
  );

  return pw.PageTheme(
    pageFormat: _newFormat,
    theme: pw.ThemeData.withFont(
      base: await PdfGoogleFonts.poppinsRegular(),
      bold: await PdfGoogleFonts.poppinsBold(),
      boldItalic: await PdfGoogleFonts.poppinsBoldItalic(),
      italic: await PdfGoogleFonts.poppinsItalic(),
      icons: await PdfGoogleFonts.materialIcons(),
      fontFallback: [
        await PdfGoogleFonts.notoSansBengaliMedium(),
        await PdfGoogleFonts.notoSansArabicMedium(),
        await PdfGoogleFonts.notoSansRegular(),
      ],
    ),
  );
}
//----------------------Page Theme----------------------//

FutureOr<String> generateSalesReportPdf({
  required List<SaleData> salesReport,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => __ReportHeader(
      companyName: userInfo?.business?.name,
      reportName: 'Sales Report',
      fromDate: fromDate,
      toDate: toDate,
    ),
    build: (context) => <pw.Widget>[
      __SaleReportItems(saleData: salesReport),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);

  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/salesreport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generatePurchaseReportPdf({
  required List<PurchaseData> purchaseReport,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => __ReportHeader(
      companyName: userInfo?.business?.name,
      reportName: 'Purchase Report',
      fromDate: fromDate,
      toDate: toDate,
    ),
    build: (context) => <pw.Widget>[
      __PurchaseReportItems(purchaseData: purchaseReport),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/purchasereport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateDueReportPdf({
  required List<dlm.DueParty> dueList,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Align(
          child: pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 20.pdfWidth(_size)),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  userInfo?.business?.name ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 7.pdfHeight(_size)),
                pw.Text(
                  'Due Report',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 4.pdfHeight(_size)),
                pw.Text(
                  "Date : ${DateFormat('dd/MM/yyyy').format(DateTime.now())}",
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        color: PdfColors.grey600,
                        fontSize: 10.pdfWidth(_size),
                      ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    build: (context) => <pw.Widget>[
      __DueListReportItems(duePartyList: dueList),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/duereport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateDueCollectionReportPdf({
  required List<dclm.TransactionInvoice> dueCollectionList,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => __ReportHeader(
      companyName: userInfo?.business?.name,
      reportName: 'Due Collection',
      fromDate: fromDate,
      toDate: toDate,
    ),
    build: (context) => <pw.Widget>[
      __DueCollectionReportItems(dueCollectionList: dueCollectionList)
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Due_Collection_Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateStockReportPdf({
  required List<productsModel.Product> products,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Align(
          child: pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 20.pdfWidth(_size)),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  userInfo?.business?.name ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 7.pdfHeight(_size)),
                pw.Text(
                  'Stock Summary Report',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 4.pdfHeight(_size)),
                pw.Text(
                  "Date : ${DateFormat('dd/MM/yyyy').format(DateTime.now())}",
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        color: PdfColors.grey600,
                        fontSize: 10.pdfWidth(_size),
                      ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    build: (context) => <pw.Widget>[__StockReportItems(productList: products)],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Stock Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateLossProfitReportPdf({
  required List<slp.LossProfit> lossProfitData,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => __ReportHeader(
      companyName: userInfo?.business?.name,
      reportName: 'Loss/Profit Report',
      fromDate: fromDate,
      toDate: toDate,
    ),
    build: (context) => <pw.Widget>[
      __LossProfitReportItems(lossProfitData: lossProfitData),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);

  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Loss Profit Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateIncomeReportPdf({
  required List<income.Datum> incomeList,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Align(
          child: pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 20.pdfWidth(_size)),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  userInfo?.business?.name ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 7.pdfHeight(_size)),
                pw.Text(
                  'Income Report',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 4.pdfHeight(_size)),
                pw.Text(
                  "Date : ${DateFormat('dd/MM/yyyy').format(DateTime.now())}",
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        color: PdfColors.grey600,
                        fontSize: 10.pdfWidth(_size),
                      ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    build: (context) => <pw.Widget>[
      __IncomeReportItems(incomeList: incomeList),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Income Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateExpenseReportPdf({
  required List<expense.Datum> expenseList,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Align(
          child: pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 20.pdfWidth(_size)),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  userInfo?.business?.name ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 7.pdfHeight(_size)),
                pw.Text(
                  'Income Report',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 4.pdfHeight(_size)),
                pw.Text(
                  "Date : ${DateFormat('dd/MM/yyyy').format(DateTime.now())}",
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        color: PdfColors.grey600,
                        fontSize: 10.pdfWidth(_size),
                      ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    build: (context) => <pw.Widget>[
      __ExpenseReportItems(expenseList: expenseList),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Expense Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateWarehouseListPdf({
  required List<wm.Warehouse> warehouseList,
  // required String fromDate,
  // required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Align(
          child: pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 20.pdfWidth(_size)),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  userInfo?.business?.name ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 7.pdfHeight(_size)),
                pw.Text(
                  'Warehouse Report',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 4.pdfHeight(_size)),
                pw.Text(
                  "Date : ${DateFormat('dd/MM/yyyy').format(DateTime.now())}",
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        color: PdfColors.grey600,
                        fontSize: 10.pdfWidth(_size),
                      ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    build: (context) => <pw.Widget>[
      __WarehouseListReportItems(warehouseList: warehouseList),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Warehouse Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateSalesReturnReportPdf({
  required List<rSm.SaleReturnData> salesReturnReport,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => __ReportHeader(
      companyName: userInfo?.business?.name,
      reportName: 'Return Sales Report',
      fromDate: fromDate,
      toDate: toDate,
    ),
    build: (context) => <pw.Widget>[
      __ReturnSaleReportItems(
        returnData: salesReturnReport,
      ),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);

  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Return Sale Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generatePurchaseReturnReportPdf({
  required List<prlm.PurchaseReturn> purchaseReturnReport,
  required String fromDate,
  required String toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => __ReportHeader(
      companyName: userInfo?.business?.name,
      reportName: 'Return Purchase Report',
      fromDate: fromDate,
      toDate: toDate,
    ),
    build: (context) => <pw.Widget>[
      __ReturnPurchaseReportItems(
        returnData: purchaseReturnReport,
      ),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);

  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Return Purchase Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String> generateLedgerReportPdf({
  required List<ledger.Datum?> ledgerList,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat),
    header: (context) => pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Align(
          child: pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 20.pdfWidth(_size)),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  userInfo?.business?.name ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 7.pdfHeight(_size)),
                pw.Text(
                  'Ledger Report',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 4.pdfHeight(_size)),
                pw.Text(
                  "Date : ${DateFormat('dd/MM/yyyy').format(DateTime.now())}",
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        color: PdfColors.grey600,
                        fontSize: 10.pdfWidth(_size),
                      ),
                ),
              ],
            ),
          ),
        );
      },
    ),
    build: (context) => <pw.Widget>[
      __LedgerListReportItems(ledgerList: ledgerList),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  final String dir = (await getApplicationDocumentsDirectory()).path;
  final String path = '$dir/Ledger Report.pdf';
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

class __ReportHeader extends pw.StatelessWidget {
  __ReportHeader({
    // Header Props

    this.companyName,
    this.reportName,
    this.fromDate,
    this.toDate,
  });

  // Header Props
  final String? companyName;
  final String? reportName;
  final String? fromDate;
  final String? toDate;

  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Align(
          child: pw.Padding(
            padding: pw.EdgeInsets.only(bottom: 20.pdfWidth(_size)),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  companyName ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 7.pdfHeight(_size)),
                pw.Text(
                  reportName ?? 'N/A',
                  style: pw.Theme.of(context).header3.copyWith(
                        fontSize: 16.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                ),
                pw.SizedBox(height: 4.pdfHeight(_size)),
                pw.Text(
                  "Duration : $fromDate to $toDate",
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        color: PdfColors.grey600,
                        fontSize: 10.pdfWidth(_size),
                      ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class __SaleReportItems extends pw.StatelessWidget {
  __SaleReportItems({required this.saleData});
  final List<SaleData> saleData;
  @override
  pw.Widget build(pw.Context context) {
    final List<double> __columnWidths = [85, 70, 125, 105, 85, 85, 150, 85];

    final List<String> __headerColumns = [
      "Date",
      "Invoice",
      "Party Name",
      "Mobile",
      "Amount",
      "Pay. Type",
      "Rec./Paid Amount",
      "Balance",
    ];

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        return pw.Container(
          child: pw.Column(
            children: <pw.Widget>[
              // Header Row
              pw.DecoratedBox(
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('212121'),
                ),
                child: pw.Row(
                  children: List.generate(
                    __headerColumns.length,
                    (index) {
                      final __columnTitle = __headerColumns[index];
                      return pw.Container(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 12.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        width: __columnWidths[index].pdfWidth(_size),
                        child: pw.Text(
                          __columnTitle,
                          textAlign: index + 1 == __headerColumns.length
                              ? pw.TextAlign.end
                              : null,
                          style: pw.Theme.of(context).paragraphStyle.copyWith(
                                fontSize: 12.pdfWidth(_size),
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Invoice Item Reports
              ...List.generate(
                saleData.length,
                (index) => __buildTableRow(
                  context,
                  index,
                  saleData: saleData,
                ),
              ),

              // Total Amount Calculation
              pw.Container(
                width: _size.x,
                padding: pw.EdgeInsets.symmetric(
                  horizontal: 10.pdfWidth(_size),
                  vertical: 5.pdfHeight(_size),
                ),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                    color: PdfColor.fromHex('97979F'),
                  ),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 2]
                          .pdfWidth(_size),
                      child: pw.Text(
                        'Total Sales : ',
                        textAlign: pw.TextAlign.start,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 1]
                          .pdfWidth(_size),
                      child: pw.Text(
                        "${AcnooUtils.businessCurrency}${saleData.fold<num>(
                              0,
                              (p, n) => p + (n.payableDueAmount ?? 0),
                            ).addCommaSeparator}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  pw.Widget __buildTableRow(
    pw.Context context,
    int index, {
    required List<SaleData> saleData,
  }) {
    final List<double> __innerColumnWidths = [70, 125, 105, 85, 85, 150];

    final List<String> __rowData = [
      saleData[index].invoice ?? 'N/A',
      saleData[index].party?.name ?? 'N/A',
      saleData[index].party?.phone ?? 'N/A',
      "${AcnooUtils.businessCurrency}${saleData[index].grandTotal?.addCommaSeparator ?? '0'}",
      switch (saleData[index].paymentTypeId) {
        1 => "Cash",
        2 => "Bank",
        3 => "Cheque",
        4 => "Mobile Banking",
        5 => "Loan",
        6 => "Due",
        _ => "N/A",
      },
      "${AcnooUtils.businessCurrency}${saleData[index].paidAmount?.toString() ?? '0'}",
    ];

    final PdfColor _borderColor = PdfColor.fromHex('97979F');

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        final __cellPadding = pw.EdgeInsets.symmetric(
          horizontal: 10.pdfWidth(_size),
          vertical: 5.pdfHeight(_size),
        );

        return pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: _borderColor,
            ),
          ),
          child: pw.Row(
            children: <pw.Widget>[
              // Invoice Date
              pw.Container(
                width: 85.pdfWidth(_size),
                alignment: pw.Alignment.center,
                child: pw.Text(
                  DateFormat('dd MMMM yyyy').format(
                    saleData[index].saleDate!,
                  ),
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                      ),
                ),
              ),

              // Invoice Details
              pw.Container(
                width: (__innerColumnWidths.fold<double>(0, (p, n) => p + n))
                    .pdfWidth(_size),
                child: pw.Table(
                  children: [
                    // Top Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: List.generate(
                        __rowData.length,
                        (index) {
                          final __cellInfo = __rowData[index];
                          final __columnWidth = __innerColumnWidths[index];
                          return pw.Container(
                            padding: __cellPadding,
                            width: __columnWidth,
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              __cellInfo,
                              textAlign: pw.TextAlign.start,
                              style:
                                  pw.Theme.of(context).paragraphStyle.copyWith(
                                        fontSize: 12.pdfWidth(_size),
                                      ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Header Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('E9E9E9'),
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: [
                        "S.L",
                        "Product  Name",
                        "Quantity",
                        "Price",
                        "Unit",
                        "Amount"
                      ]
                          .asMap()
                          .entries
                          .map(
                            (entry) => pw.Container(
                              width: __innerColumnWidths[entry.key],
                              padding: __cellPadding,
                              alignment: pw.Alignment.centerLeft,
                              child: pw.Text(
                                entry.value,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    // Invoice Items
                    ...List.generate(
                      saleData[index].saleDetails?.length ?? 0,
                      (columnIndex) {
                        final __itemInfo =
                            saleData[index].saleDetails?[columnIndex];
                        return pw.TableRow(
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(
                              color: _borderColor,
                            ),
                          ),
                          children: [
                            // SL No.
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                (columnIndex + 1).toString(),
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Name
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.productStock?.product?.name ??
                                    'N/A',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Quantity
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.quantity.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Price
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.salePrice?.addCommaSeparator ?? '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Unit
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                //TODO:[Unit Not available on sale data from api]
                                'N/A',
                                // __itemInfo.,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Amount
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.totalPrice?.addCommaSeparator ??
                                    '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            )
                          ],
                        );
                      },
                    ),

                    // Bottom Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: <String>[
                        "Total",
                        "",
                        saleData[index]
                                .saleDetails
                                ?.fold<int>(
                                  0,
                                  (previousValue, element) =>
                                      previousValue + (element.quantity ?? 0),
                                )
                                .toString() ??
                            '0',
                        "",
                        "",
                        saleData[index]
                                .saleDetails
                                ?.fold<num>(
                                    0, (p, n) => p + (n.totalPrice ?? 0))
                                .addCommaSeparator ??
                            '0'
                      ]
                          .map(
                            (titles) => pw.Padding(
                              padding: __cellPadding,
                              child: pw.Text(
                                titles,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

              // Invoice Total Amount
              pw.Container(
                alignment: pw.Alignment.centerRight,
                width: 85.pdfWidth(_size),
                padding: pw.EdgeInsets.only(right: 10.pdfWidth(_size)),
                child: pw.Text(
                  "${AcnooUtils.businessCurrency}${saleData[index].payableDueAmount?.addCommaSeparator ?? '0'}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class __PurchaseReportItems extends pw.StatelessWidget {
  __PurchaseReportItems({required this.purchaseData});
  final List<PurchaseData> purchaseData;
  @override
  pw.Widget build(pw.Context context) {
    final List<double> __columnWidths = [85, 70, 125, 105, 85, 85, 150, 85];

    final List<String> __headerColumns = [
      "Date",
      "Invoice",
      "Party Name",
      "Mobile",
      "Amount",
      "Pay. Type",
      "Rec./Paid Amount",
      "Balance",
    ];

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        return pw.Container(
          child: pw.Column(
            children: <pw.Widget>[
              // Header Row
              pw.DecoratedBox(
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('212121'),
                ),
                child: pw.Row(
                  children: List.generate(
                    __headerColumns.length,
                    (index) {
                      final __columnTitle = __headerColumns[index];
                      return pw.Container(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 12.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        width: __columnWidths[index].pdfWidth(_size),
                        child: pw.Text(
                          __columnTitle,
                          textAlign: index + 1 == __headerColumns.length
                              ? pw.TextAlign.end
                              : null,
                          style: pw.Theme.of(context).paragraphStyle.copyWith(
                                fontSize: 12.pdfWidth(_size),
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Invoice Item Reports
              ...List.generate(
                purchaseData.length,
                (index) => __buildTableRow(
                  context,
                  index,
                  purchaseData: purchaseData,
                ),
              ),

              // Total Amount Calculation
              pw.Container(
                width: _size.x,
                padding: pw.EdgeInsets.symmetric(
                  horizontal: 10.pdfWidth(_size),
                  vertical: 5.pdfHeight(_size),
                ),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                    color: PdfColor.fromHex('97979F'),
                  ),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 2]
                          .pdfWidth(_size),
                      child: pw.Text(
                        'Total Sales : ',
                        textAlign: pw.TextAlign.start,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 1]
                          .pdfWidth(_size),
                      child: pw.Text(
                        "${AcnooUtils.businessCurrency}${purchaseData.fold<num>(
                              0,
                              (p, n) => p + (n.payableDueAmount ?? 0),
                            ).addCommaSeparator}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  pw.Widget __buildTableRow(
    pw.Context context,
    int index, {
    required List<PurchaseData> purchaseData,
  }) {
    final List<double> __innerColumnWidths = [70, 125, 105, 85, 85, 150];

    final List<String> __rowData = [
      purchaseData[index].invoice ?? 'N/A',
      purchaseData[index].party?.name ?? 'N/A',
      purchaseData[index].party?.phone ?? 'N/A',
      "${AcnooUtils.businessCurrency}${purchaseData[index].grandTotal?.addCommaSeparator ?? '0'}",
      switch (purchaseData[index].paymentTypeId) {
        1 => "Cash",
        2 => "Bank",
        3 => "Cheque",
        4 => "Mobile Banking",
        5 => "Loan",
        6 => "Due",
        _ => "N/A",
      },
      "${AcnooUtils.businessCurrency}${purchaseData[index].paidAmount?.toString() ?? '0'}",
    ];

    final PdfColor _borderColor = PdfColor.fromHex('97979F');

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        final __cellPadding = pw.EdgeInsets.symmetric(
          horizontal: 10.pdfWidth(_size),
          vertical: 5.pdfHeight(_size),
        );

        return pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: _borderColor,
            ),
          ),
          child: pw.Row(
            children: <pw.Widget>[
              // Invoice Date
              pw.Container(
                width: 85.pdfWidth(_size),
                alignment: pw.Alignment.center,
                child: pw.Text(
                  DateFormat('dd MMMM yyyy')
                      .format(purchaseData[index].purchaseDate!),
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                      ),
                ),
              ),

              // Invoice Details
              pw.Container(
                width: (__innerColumnWidths.fold<double>(0, (p, n) => p + n))
                    .pdfWidth(_size),
                child: pw.Table(
                  children: [
                    // Top Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: List.generate(
                        __rowData.length,
                        (index) {
                          final __cellInfo = __rowData[index];
                          final __columnWidth = __innerColumnWidths[index];
                          return pw.Container(
                            padding: __cellPadding,
                            width: __columnWidth,
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              __cellInfo,
                              textAlign: pw.TextAlign.start,
                              style:
                                  pw.Theme.of(context).paragraphStyle.copyWith(
                                        fontSize: 12.pdfWidth(_size),
                                      ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Header Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('E9E9E9'),
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: [
                        "S.L",
                        "Product  Name",
                        "Quantity",
                        "Price",
                        "Unit",
                        "Amount"
                      ]
                          .asMap()
                          .entries
                          .map(
                            (entry) => pw.Container(
                              width: __innerColumnWidths[entry.key],
                              padding: __cellPadding,
                              alignment: pw.Alignment.centerLeft,
                              child: pw.Text(
                                entry.value,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    // Invoice Items
                    ...List.generate(
                      purchaseData[index].purchaseDetails?.length ?? 0,
                      (columnIndex) {
                        final __itemInfo =
                            purchaseData[index].purchaseDetails?[columnIndex];
                        return pw.TableRow(
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(
                              color: _borderColor,
                            ),
                          ),
                          children: [
                            // SL No.
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                (columnIndex + 1).toString(),
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Name
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.productStock?.product?.name ??
                                    'N/A',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Quantity
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.quantity.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Price
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.salePrice?.addCommaSeparator ?? '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Unit
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                //TODO:[Unit Not available on sale data from api]
                                'N/A',
                                // __itemInfo.,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Amount
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.totalPrice?.addCommaSeparator ??
                                    '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            )
                          ],
                        );
                      },
                    ),

                    // Bottom Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: <String>[
                        "Total",
                        "",
                        purchaseData[index]
                                .purchaseDetails
                                ?.fold<int>(
                                  0,
                                  (previousValue, element) =>
                                      previousValue + (element.quantity ?? 0),
                                )
                                .toString() ??
                            '0',
                        "",
                        "",
                        purchaseData[index]
                                .purchaseDetails
                                ?.fold<num>(
                                    0, (p, n) => p + (n.totalPrice ?? 0))
                                .addCommaSeparator ??
                            '0'
                      ]
                          .map(
                            (titles) => pw.Padding(
                              padding: __cellPadding,
                              child: pw.Text(
                                titles,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

              // Invoice Total Amount
              pw.Container(
                alignment: pw.Alignment.centerRight,
                width: 85.pdfWidth(_size),
                padding: pw.EdgeInsets.only(right: 10.pdfWidth(_size)),
                child: pw.Text(
                  "${AcnooUtils.businessCurrency}${purchaseData[index].payableDueAmount?.addCommaSeparator ?? '0'}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class __DueListReportItems extends pw.StatelessWidget {
  __DueListReportItems({required this.duePartyList});
  final List<dlm.DueParty> duePartyList;
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        final _tableBorder = pw.BorderSide(
          width: 0.5.pdfWidth(_size),
          color: PdfColor.fromHex('DEDEDE'),
        );

        final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
              fontSize: 10.pdfWidth(_size),
            );
        return pw.Table(
          border: pw.TableBorder(
            horizontalInside: _tableBorder,
            left: _tableBorder,
            right: _tableBorder,
            bottom: _tableBorder,
            top: _tableBorder,
          ),
          children: [
            // Header
            pw.TableRow(
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('DEDEDE'),
              ),
              children: [
                "S.L",
                "Party Name",
                "Mobile",
                "Total",
                "Pay Amount",
                "Due Amount",
                "Total Due",
              ].map((header) {
                return pw.Padding(
                  padding: pw.EdgeInsets.symmetric(
                    horizontal: 10.pdfWidth(_size),
                    vertical: 5.pdfHeight(_size),
                  ),
                  child: pw.Text(
                    header,
                    textAlign: header == "Total Due"
                        ? pw.TextAlign.end
                        : pw.TextAlign.start,
                    style: pw.Theme.of(context).defaultTextStyle.copyWith(
                          fontSize: 12.pdfWidth(_size),
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromHex('2E2E3E'),
                        ),
                  ),
                );
              }).toList(),
            ),

            // Info Row
            ...List.generate(duePartyList.length, (index) {
              final _dueParty = duePartyList[index];

              return pw.TableRow(
                children: [
                  pw.Text("${index + 1}", style: _cellStyle),
                  pw.Text("${_dueParty.name ?? 'N/A'}", style: _cellStyle),
                  pw.Text("${_dueParty.phone ?? 'N/A'}", style: _cellStyle),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${_dueParty.partyTotalTransaction?.addCommaSeparator ?? 0}",
                    style: _cellStyle,
                  ),
                  pw.Text(
                      "${AcnooUtils.businessCurrency}${_dueParty.partyTotalPaid?.addCommaSeparator ?? 0}",
                      style: _cellStyle),
                  pw.Text(
                      "${AcnooUtils.businessCurrency}${_dueParty.partyTotalDue?.addCommaSeparator ?? 0}",
                      style: _cellStyle),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${_dueParty.partyTotalDue?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.end,
                    style: _cellStyle.copyWith(
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ]
                    .map(
                      (cellWidget) => pw.Padding(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 10.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        child: cellWidget,
                      ),
                    )
                    .toList(),
              );
            }),

            // Total Calculation
            pw.TableRow(
              children: [
                ...List.generate(5, (index) => pw.SizedBox()),
                pw.Text(
                  'Total Due : ',
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${duePartyList.fold<num>(0, (p, e) => p + (e.partyTotalDue ?? 0)).addCommaSeparator}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
              ]
                  .map(
                    (widget) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: widget,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

class __DueCollectionReportItems extends pw.StatelessWidget {
  __DueCollectionReportItems({required this.dueCollectionList});
  final List<dclm.TransactionInvoice> dueCollectionList;
  @override
  pw.Widget build(pw.Context context) {
    final List<double> __columnWidths = [
      // Date
      95,
      // Invoice
      85,
      // "PartyName
      120,
      // Mobile
      110,
      // Total
      90,
      // Paid
      90,
      // Due
      110,
      // Balance
      90,
    ];

    final List<String> __headerColumns = [
      "Date",
      "Invoice",
      "Party Name",
      "Mobile",
      "Total",
      "Paid ",
      "Due",
      "Balance",
    ];

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Container(
          child: pw.Column(
            children: <pw.Widget>[
              // Header Row
              pw.DecoratedBox(
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('DEDEDE'),
                ),
                child: pw.Row(
                  children: List.generate(
                    __headerColumns.length,
                    (index) {
                      final __columnTitle = __headerColumns[index];
                      return pw.Container(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 12.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        alignment: index + 1 == __headerColumns.length
                            ? pw.Alignment.centerRight
                            : pw.Alignment.centerLeft,
                        width: __columnWidths[index].pdfWidth(_size),
                        child: pw.Text(
                          __columnTitle,
                          textAlign: index + 1 == __headerColumns.length
                              ? pw.TextAlign.end
                              : pw.TextAlign.start,
                          style: pw.Theme.of(context).paragraphStyle.copyWith(
                                fontSize: 12.pdfWidth(_size),
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.black,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Invoice Item Reports
              ...List.generate(
                dueCollectionList.length,
                (index) => __buildTableRow(
                  context,
                  index,
                  dueCollectionList: dueCollectionList,
                ),
              ),

              // Total Amount Calculation
              pw.Container(
                width: _size.x,
                padding: pw.EdgeInsets.symmetric(
                  horizontal: 10.pdfWidth(_size),
                  vertical: 5.pdfHeight(_size),
                ),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                    color: PdfColor.fromHex('DEDEDE'),
                  ),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 2]
                          .pdfWidth(_size),
                      child: pw.Text(
                        'Total Due : ',
                        textAlign: pw.TextAlign.start,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 1]
                          .pdfWidth(_size),
                      child: pw.Text(
                        "${AcnooUtils.businessCurrency}${dueCollectionList.fold<num>(
                              0,
                              (p, n) => p + (n.payableDueAmount ?? 0),
                            ).addCommaSeparator}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  pw.Widget __buildTableRow(
    pw.Context context,
    int index, {
    required List<dclm.TransactionInvoice> dueCollectionList,
  }) {
    final List<double> __innerColumnWidths = [85, 120, 110, 90, 90, 110];
    final List<double> __innerBottomColumnWidths = [
      85,
      125,
      200,
      200,
    ];
    final List<String> __rowData = [
      dueCollectionList[index].invoice ?? 'N/A',
      dueCollectionList[index].party?.name ?? 'N/A',
      dueCollectionList[index].party?.phone ?? 'N/A',
      "${AcnooUtils.businessCurrency}${dueCollectionList[index].grandTotal?.addCommaSeparator ?? '0'}",
      "${AcnooUtils.businessCurrency}${dueCollectionList[index].paidAmount?.addCommaSeparator}",
      "${AcnooUtils.businessCurrency}${dueCollectionList[index].dueAmount?.addCommaSeparator ?? '0'}",
    ];

    final PdfColor _borderColor = PdfColor.fromHex('DEDEDE');

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        final __cellPadding = pw.EdgeInsets.symmetric(
          horizontal: 10.pdfWidth(_size),
          vertical: 5.pdfHeight(_size),
        );

        return pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: _borderColor,
            ),
          ),
          child: pw.Row(
            children: <pw.Widget>[
              // Invoice Date
              pw.Container(
                width: 95.pdfWidth(_size),
                padding: __cellPadding,
                alignment: pw.Alignment.center,
                child: pw.Text(
                  (dueCollectionList[index].saleDate == null &&
                          dueCollectionList[index].purchaseDate == null)
                      ? "N/A"
                      : (dueCollectionList[index].saleDate != null)
                          ? DateFormat('dd MMMM yyyy')
                              .format(dueCollectionList[index].saleDate!)
                          : DateFormat('dd MMMM yyyy')
                              .format(dueCollectionList[index].purchaseDate!),
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                      ),
                ),
              ),

              // Invoice Details
              pw.Container(
                width: (__innerColumnWidths.fold<double>(0, (p, n) => p + n))
                    .pdfWidth(_size),
                child: pw.Column(
                  children: [
                    // Top Row
                    pw.DecoratedBox(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.symmetric(
                          vertical: pw.BorderSide(color: _borderColor),
                        ),
                      ),
                      child: pw.Row(
                        children: List.generate(
                          __rowData.length,
                          (index) {
                            final __cellInfo = __rowData[index];
                            final __columnWidth = __innerColumnWidths[index];
                            return pw.Container(
                              padding: __cellPadding,
                              width: __columnWidth.pdfWidth(_size),
                              alignment: pw.Alignment.centerLeft,
                              child: pw.Text(
                                __cellInfo,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    // Collection Data
                    pw.Table(
                      children: [
                        // Header Row
                        pw.TableRow(
                          decoration: pw.BoxDecoration(
                            color: PdfColor.fromHex('E9E9E9'),
                            border: pw.Border.all(
                              color: _borderColor,
                            ),
                          ),
                          children: [
                            "S.L",
                            "Date",
                            "Payment Slip",
                            "Amount",
                          ]
                              .asMap()
                              .entries
                              .map(
                                (entry) => pw.Container(
                                  width: __innerBottomColumnWidths[entry.key],
                                  padding: __cellPadding,
                                  alignment: pw.Alignment.centerLeft,
                                  child: pw.Text(
                                    entry.value,
                                    textAlign: pw.TextAlign.start,
                                    style: pw.Theme.of(context)
                                        .paragraphStyle
                                        .copyWith(
                                          fontSize: 12.pdfWidth(_size),
                                          fontWeight: pw.FontWeight.bold,
                                        ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),

                        // Collections
                        ...[
                          ...?dueCollectionList[index].dueCollects,
                          ...?dueCollectionList[index].duePayments
                        ].asMap().entries.map(
                              (collection) => pw.TableRow(
                                decoration: pw.BoxDecoration(
                                  border: pw.Border.all(color: _borderColor),
                                ),
                                children: [
                                  // SL No.
                                  pw.Text(
                                    (collection.key + 1).toString(),
                                    style: pw.Theme.of(context)
                                        .paragraphStyle
                                        .copyWith(
                                          fontSize: 12.pdfWidth(_size),
                                        ),
                                  ),

                                  // Collection Date
                                  pw.Text(
                                    collection.value.collectDate == null
                                        ? "N/A"
                                        : DateFormat("dd MMM yyyy").format(
                                            collection.value.collectDate!),
                                    style: pw.Theme.of(context)
                                        .paragraphStyle
                                        .copyWith(
                                          fontSize: 12.pdfWidth(_size),
                                        ),
                                  ),

                                  // Payment Slip
                                  pw.Text(
                                    collection.value.invoice ?? 'N/A',
                                    style: pw.Theme.of(context)
                                        .paragraphStyle
                                        .copyWith(
                                          fontSize: 12.pdfWidth(_size),
                                        ),
                                  ),

                                  // Payment Amounts
                                  pw.Text(
                                    "${AcnooUtils.businessCurrency}${collection.value.amount?.addCommaSeparator ?? '0'}",
                                    style: pw.Theme.of(context)
                                        .paragraphStyle
                                        .copyWith(
                                          fontSize: 12.pdfWidth(_size),
                                        ),
                                  ),
                                ]
                                    .map(
                                      (rowWidget) => pw.Padding(
                                        padding: __cellPadding,
                                        child: rowWidget,
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                      ],
                    ),

                    // Top Row
                    pw.DecoratedBox(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.symmetric(
                          vertical: pw.BorderSide(color: _borderColor),
                        ),
                      ),
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          "Total Amount",
                          "",
                          "",
                          "${AcnooUtils.businessCurrency}${<dclm.DueCollection>[
                            ...?dueCollectionList[index].dueCollects,
                            ...?dueCollectionList[index].duePayments
                          ].fold<num>(0, (pV, eV) => pV + (eV.amount ?? 0))}"
                        ]
                            .asMap()
                            .entries
                            .map(
                              (rowWidgets) => pw.Container(
                                padding: __cellPadding,
                                width: switch (rowWidgets.key) {
                                  0 => __innerBottomColumnWidths[0] +
                                      __innerBottomColumnWidths[1] +
                                      __innerBottomColumnWidths[2],
                                  3 =>
                                    __innerBottomColumnWidths[rowWidgets.key],
                                  _ => 0,
                                }
                                    .pdfWidth(_size),
                                child: pw.Text(
                                  rowWidgets.value,
                                  textAlign: pw.TextAlign.start,
                                  style: pw.Theme.of(context)
                                      .paragraphStyle
                                      .copyWith(
                                        fontSize: 12.pdfWidth(_size),
                                        fontWeight: pw.FontWeight.bold,
                                      ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),

              // Invoice Total Amount
              pw.Container(
                alignment: pw.Alignment.centerRight,
                width: 90.pdfWidth(_size),
                padding: pw.EdgeInsets.only(right: 10.pdfWidth(_size)),
                child: pw.Text(
                  "${AcnooUtils.businessCurrency}${dueCollectionList[index].payableDueAmount?.addCommaSeparator ?? '0'}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class __StockReportItems extends pw.StatelessWidget {
  __StockReportItems({required this.productList});
  final List<productsModel.Product> productList;

  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        final _tableBorder = pw.BorderSide(
          width: 0.5.pdfWidth(_size),
          color: PdfColor.fromHex('DEDEDE'),
        );

        final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
              fontSize: 10.pdfWidth(_size),
            );
        return pw.Table(
          border: pw.TableBorder(
            horizontalInside: _tableBorder,
            left: _tableBorder,
            right: _tableBorder,
            bottom: _tableBorder,
            top: _tableBorder,
          ),
          children: [
            // Header
            pw.TableRow(
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('DEDEDE'),
              ),
              children: [
                "S.L",
                "Item Name",
                "Item Category",
                "Purchase Price",
                "Sale Price",
                "Stock Quantity",
                "Stock Value",
              ].map((header) {
                return pw.Padding(
                  padding: pw.EdgeInsets.symmetric(
                    horizontal: 10.pdfWidth(_size),
                    vertical: 5.pdfHeight(_size),
                  ),
                  child: pw.Text(
                    header,
                    textAlign: switch (header) {
                      "Stock Value" => pw.TextAlign.end,
                      _ => pw.TextAlign.start,
                    },
                    style: pw.Theme.of(context).defaultTextStyle.copyWith(
                          fontSize: 12.pdfWidth(_size),
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromHex('2E2E3E'),
                        ),
                  ),
                );
              }).toList(),
            ),

            // Info Row
            ...List.generate(_generateStockList(productList).length, (index) {
              final _stockItem = _generateStockList(productList)[index];

              return pw.TableRow(
                children: [
                  pw.Text("${index + 1}", style: _cellStyle),
                  pw.Text(
                    "${_stockItem['item_name'] ?? 'N/A'}",
                    style: _cellStyle,
                  ),
                  pw.Text("${_stockItem["item_category"] ?? 'N/A'}",
                      style: _cellStyle),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_stockItem["purchase_price"] as num?)?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_stockItem["sale_price"] as num?)?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${(_stockItem["stock_quantity"] as num?)?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(((_stockItem["stock_quantity"] as num?) ?? 0) * ((_stockItem["purchase_price"] as num?) ?? 0)).addCommaSeparator}",
                    textAlign: pw.TextAlign.end,
                    style: _cellStyle.copyWith(
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ]
                    .map(
                      (cellWidget) => pw.Padding(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 10.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        child: cellWidget,
                      ),
                    )
                    .toList(),
              );
            }),

            // Total Calculation
            pw.TableRow(
              children: [
                ...List.generate(5, (index) => pw.SizedBox()),
                pw.Text(
                  'Total : ',
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${_generateStockList(productList).fold<num>(0, (p, e) => p + (((e["stock_quantity"] as num?) ?? 0) * ((e["purchase_price"] as num?) ?? 0))).addCommaSeparator}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
              ]
                  .map(
                    (widget) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: widget,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }

  List<Map<String, dynamic>> _generateStockList(
    List<productsModel.Product> productList,
  ) {
    if (productList.isEmpty) return [];
    List<Map<String, dynamic>> _stockList = [];

    for (final _product in productList) {
      if (_product.productType != productsModel.ProductType.Standard ||
          _product.productStocks == null ||
          _product.productStocks!.isEmpty) {
        continue;
      }
      for (final _stock in _product.productStocks!) {
        final _newStock = {
          "item_name": _product.name,
          "item_category": _product.productCategory?.name,
          "purchase_price": _stock.purchasePrice,
          "sale_price": _stock.unitPrice,
          "stock_quantity": _stock.quantity,
        };
        _stockList.add(_newStock);
      }
    }

    return _stockList;
  }
}

class __LossProfitReportItems extends pw.StatelessWidget {
  __LossProfitReportItems({required this.lossProfitData});
  final List<slp.LossProfit> lossProfitData;
  @override
  pw.Widget build(pw.Context context) {
    num totalProfit = 0;
    num totalLoss = 0;

    lossProfitData.forEach((element) {
      if ((element.saleDetailsSumProfit ?? 0) > 0) {
        totalProfit += (element.saleDetailsSumProfit ?? 0);
      } else if ((element.saleDetailsSumLoss ?? 0) < 0) {
        totalLoss += (element.saleDetailsSumLoss ?? 0);
      }
    });

    final List<double> __columnWidths = [85, 70, 125, 105, 125, 85, 110, 85];

    final List<String> __headerColumns = [
      "Date",
      "Invoice",
      "Party Name",
      "Mobile",
      "Cost price",
      "Sale price",
      "Loss/Profit",
      "Total",
    ];

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        return pw.Container(
          child: pw.Column(
            children: <pw.Widget>[
              // Header Row
              pw.DecoratedBox(
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('212121'),
                ),
                child: pw.Row(
                  children: List.generate(
                    __headerColumns.length,
                    (index) {
                      final __columnTitle = __headerColumns[index];
                      return pw.Container(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 12.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        width: __columnWidths[index].pdfWidth(_size),
                        child: pw.Text(
                          __columnTitle,
                          textAlign: index + 1 == __headerColumns.length
                              ? pw.TextAlign.end
                              : null,
                          style: pw.Theme.of(context).paragraphStyle.copyWith(
                                fontSize: 12.pdfWidth(_size),
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Invoice Item Reports
              ...List.generate(
                lossProfitData.length,
                (index) => __buildTableRow(
                  context,
                  index,
                  lossProfitData: lossProfitData,
                ),
              ),

              // Total Amount Calculation
              pw.Container(
                width: _size.x,
                padding: pw.EdgeInsets.symmetric(
                  horizontal: 10.pdfWidth(_size),
                  vertical: 5.pdfHeight(_size),
                ),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                    color: PdfColor.fromHex('97979F'),
                  ),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 2]
                          .pdfWidth(_size),
                      child: pw.Text(
                        'Total : ',
                        textAlign: pw.TextAlign.start,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 1]
                          .pdfWidth(_size),
                      child: pw.Text(
                        '${AcnooUtils.businessCurrency}${(totalProfit > 0 ? (totalProfit - totalLoss) : totalLoss).addCommaSeparator}',
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  pw.Widget __buildTableRow(
    pw.Context context,
    int index, {
    required List<slp.LossProfit> lossProfitData,
  }) {
    final List<double> __innerColumnWidths = [70, 125, 105, 125, 85, 110];

    num __totalCost = lossProfitData[index].saleDetails?.fold<num>(
              0,
              (p, eV) => p + ((eV.purchasePrice ?? 0) * ((eV.quantity ?? 0))),
            ) ??
        0;
    num __totalSalePrice = lossProfitData[index].saleDetails?.fold<num>(
              0,
              (p, eV) => p + ((eV.salePrice ?? 0) * ((eV.quantity ?? 0))),
            ) ??
        0;

    final List<String> __rowData = [
      lossProfitData[index].invoice ?? 'N/A',
      lossProfitData[index].party?.name ?? 'N/A',
      lossProfitData[index].party?.phone ?? 'N/A',
      "${AcnooUtils.businessCurrency}${__totalCost.addCommaSeparator}",
      "${AcnooUtils.businessCurrency}${__totalSalePrice.addCommaSeparator}",
      "${AcnooUtils.businessCurrency}${(__totalSalePrice - __totalCost).addCommaSeparator}",
    ];

    final PdfColor _borderColor = PdfColor.fromHex('97979F');

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        final __cellPadding = pw.EdgeInsets.symmetric(
          horizontal: 10.pdfWidth(_size),
          vertical: 5.pdfHeight(_size),
        );

        return pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: _borderColor,
            ),
          ),
          child: pw.Row(
            children: <pw.Widget>[
              // Invoice Date
              pw.Container(
                width: 85.pdfWidth(_size),
                alignment: pw.Alignment.center,
                child: pw.Text(
                  DateFormat('dd MMMM yyyy').format(
                    lossProfitData[index].saleDate!,
                  ),
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                      ),
                ),
              ),

              // Invoice Details
              pw.Container(
                width: (__innerColumnWidths.fold<double>(0, (p, n) => p + n))
                    .pdfWidth(_size),
                child: pw.Table(
                  children: [
                    // Top Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: List.generate(
                        __rowData.length,
                        (index) {
                          final __cellInfo = __rowData[index];
                          final __columnWidth = __innerColumnWidths[index];
                          return pw.Container(
                            padding: __cellPadding,
                            width: __columnWidth,
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              __cellInfo,
                              textAlign: pw.TextAlign.start,
                              style:
                                  pw.Theme.of(context).paragraphStyle.copyWith(
                                        fontSize: 12.pdfWidth(_size),
                                      ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Header Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('E9E9E9'),
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: [
                        "S.L",
                        "Product  Name",
                        "Quantity",
                        "Total Cost",
                        "Total Sale ",
                        "Loss/Profit",
                      ]
                          .asMap()
                          .entries
                          .map(
                            (entry) => pw.Container(
                              width: __innerColumnWidths[entry.key],
                              padding: __cellPadding,
                              alignment: pw.Alignment.centerLeft,
                              child: pw.Text(
                                entry.value,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    // Invoice Items
                    ...List.generate(
                      lossProfitData[index].saleDetails?.length ?? 0,
                      (columnIndex) {
                        final __itemInfo =
                            lossProfitData[index].saleDetails?[columnIndex];
                        return pw.TableRow(
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(
                              color: _borderColor,
                            ),
                          ),
                          children: [
                            // SL No.
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                (columnIndex + 1).toString(),
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Name
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.product?.name ?? 'N/A',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Quantity
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                __itemInfo?.quantity.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Total Cost
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                "${AcnooUtils.businessCurrency}${((__itemInfo?.purchasePrice ?? 0) * (__itemInfo?.quantity ?? 0)).addCommaSeparator}",
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Total Sale
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                "${AcnooUtils.businessCurrency}${__itemInfo?.totalPrice?.addCommaSeparator ?? '0'}",
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Loss / Profit
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                "${AcnooUtils.businessCurrency}${__itemInfo?.lossProfit?.addCommaSeparator ?? '0'}",
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            )
                          ],
                        );
                      },
                    ),

                    // Bottom Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: <String>[
                        "Total ",
                        "",
                        lossProfitData[index]
                                .saleDetails
                                ?.fold<num>(
                                  0,
                                  (previousValue, element) =>
                                      previousValue + (element.quantity ?? 0),
                                )
                                .toString() ??
                            '0',
                        "",
                        "",
                        "${AcnooUtils.businessCurrency}${lossProfitData[index].saleDetails?.fold<num>(0, (p, n) => p + (n.lossProfit ?? 0)).addCommaSeparator ?? '0'}"
                      ]
                          .map(
                            (titles) => pw.Padding(
                              padding: __cellPadding,
                              child: pw.Text(
                                titles,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

              // Invoice Total Amount
              pw.Container(
                alignment: pw.Alignment.centerRight,
                width: 85.pdfWidth(_size),
                padding: pw.EdgeInsets.only(right: 10.pdfWidth(_size)),
                child: pw.Text(
                  "${AcnooUtils.businessCurrency}${(__totalSalePrice - __totalCost).addCommaSeparator}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class __IncomeReportItems extends pw.StatelessWidget {
  __IncomeReportItems({required this.incomeList});
  final List<income.Datum> incomeList;
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        final _tableBorder = pw.BorderSide(
          width: 0.5.pdfWidth(_size),
          color: PdfColor.fromHex('DEDEDE'),
        );

        final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
              fontSize: 10.pdfWidth(_size),
            );
        return pw.Table(
          border: pw.TableBorder(
            horizontalInside: _tableBorder,
            left: _tableBorder,
            right: _tableBorder,
            bottom: _tableBorder,
            top: _tableBorder,
          ),
          children: [
            // Header Row
            pw.TableRow(
              decoration: pw.BoxDecoration(color: PdfColor.fromHex('DEDEDE')),
              children: ["S.L", "Date", "Name", "Category", "Amount"]
                  .map(
                    (header) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: pw.Text(
                        header,
                        textAlign: header == "Amount"
                            ? pw.TextAlign.end
                            : pw.TextAlign.start,
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColor.fromHex('2E2E3E'),
                            ),
                      ),
                    ),
                  )
                  .toList(),
            ),

            // Income List
            ...incomeList.asMap().entries.map(
                  (eV) => pw.TableRow(
                    children: [
                      pw.Text((eV.key + 1).toString(), style: _cellStyle),
                      pw.Text(
                        DateFormat('dd MMM yyyy').format(eV.value.incomeDate!),
                        style: _cellStyle,
                      ),
                      pw.Text(eV.value.sector ?? 'N/A', style: _cellStyle),
                      pw.Text(
                        eV.value.incomeExpenseCategory?.name ?? 'N/A',
                        style: _cellStyle,
                      ),
                      pw.Text(
                        "${AcnooUtils.businessCurrency}${eV.value.amount?.addCommaSeparator ?? 0}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColor.fromHex('2E2E3E'),
                            ),
                      ),
                    ]
                        .map(
                          (rowWidget) => pw.Padding(
                            padding: pw.EdgeInsets.symmetric(
                              horizontal: 10.pdfWidth(_size),
                              vertical: 5.pdfHeight(_size),
                            ),
                            child: rowWidget,
                          ),
                        )
                        .toList(),
                  ),
                ),

            // Total Calculation
            pw.TableRow(
              children: [
                ...List.generate(3, (index) => pw.SizedBox()),
                pw.Text(
                  'Total Income : ',
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${incomeList.fold<num>(0, (p, e) => p + (e.amount ?? 0)).addCommaSeparator}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
              ]
                  .map(
                    (widget) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: widget,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

class __ExpenseReportItems extends pw.StatelessWidget {
  __ExpenseReportItems({required this.expenseList});
  final List<expense.Datum> expenseList;
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        final _tableBorder = pw.BorderSide(
          width: 0.5.pdfWidth(_size),
          color: PdfColor.fromHex('DEDEDE'),
        );

        final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
              fontSize: 10.pdfWidth(_size),
            );
        return pw.Table(
          border: pw.TableBorder(
            horizontalInside: _tableBorder,
            left: _tableBorder,
            right: _tableBorder,
            bottom: _tableBorder,
            top: _tableBorder,
          ),
          children: [
            // Header Row
            pw.TableRow(
              decoration: pw.BoxDecoration(color: PdfColor.fromHex('DEDEDE')),
              children: ["S.L", "Date", "Name", "Category", "Amount"]
                  .map(
                    (header) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: pw.Text(
                        header,
                        textAlign: header == "Amount"
                            ? pw.TextAlign.end
                            : pw.TextAlign.start,
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColor.fromHex('2E2E3E'),
                            ),
                      ),
                    ),
                  )
                  .toList(),
            ),

            // Income List
            ...expenseList.asMap().entries.map(
                  (eV) => pw.TableRow(
                    children: [
                      pw.Text((eV.key + 1).toString(), style: _cellStyle),
                      pw.Text(
                        DateFormat('dd MMM yyyy').format(eV.value.expenseDate!),
                        style: _cellStyle,
                      ),
                      pw.Text(eV.value.sector ?? 'N/A', style: _cellStyle),
                      pw.Text(
                        eV.value.incomeExpenseCategory?.name ?? 'N/A',
                        style: _cellStyle,
                      ),
                      pw.Text(
                        "${AcnooUtils.businessCurrency}${eV.value.amount?.addCommaSeparator ?? 0}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).defaultTextStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColor.fromHex('2E2E3E'),
                            ),
                      ),
                    ]
                        .map(
                          (rowWidget) => pw.Padding(
                            padding: pw.EdgeInsets.symmetric(
                              horizontal: 10.pdfWidth(_size),
                              vertical: 5.pdfHeight(_size),
                            ),
                            child: rowWidget,
                          ),
                        )
                        .toList(),
                  ),
                ),

            // Total Calculation
            pw.TableRow(
              children: [
                ...List.generate(3, (index) => pw.SizedBox()),
                pw.Text(
                  'Total Expense : ',
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${expenseList.fold<num>(0, (p, e) => p + (e.amount ?? 0)).addCommaSeparator}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
              ]
                  .map(
                    (widget) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: widget,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

class __WarehouseListReportItems extends pw.StatelessWidget {
  __WarehouseListReportItems({required this.warehouseList});
  final List<wm.Warehouse> warehouseList;
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        final _tableBorder = pw.BorderSide(
          width: 0.5.pdfWidth(_size),
          color: PdfColor.fromHex('DEDEDE'),
        );

        final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
              fontSize: 10.pdfWidth(_size),
            );

        final _columnAlignment = pw.TextAlign.center;

        return pw.Table(
          border: pw.TableBorder(
            horizontalInside: _tableBorder,
            left: _tableBorder,
            right: _tableBorder,
            bottom: _tableBorder,
            top: _tableBorder,
          ),
          children: [
            // Header
            pw.TableRow(
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('DEDEDE'),
              ),
              children: [
                "S.L",
                "Warehouse Name",
                "Total Items",
                "Stock Value",
              ].map((header) {
                return pw.Padding(
                  padding: pw.EdgeInsets.symmetric(
                    horizontal: 10.pdfWidth(_size),
                    vertical: 5.pdfHeight(_size),
                  ),
                  child: pw.Text(
                    header,
                    textAlign: pw.TextAlign.center,
                    style: pw.Theme.of(context).defaultTextStyle.copyWith(
                          fontSize: 12.pdfWidth(_size),
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromHex('2E2E3E'),
                        ),
                  ),
                );
              }).toList(),
            ),

            // Info Row
            ...List.generate(warehouseList.length, (index) {
              final _warehouse = warehouseList[index];

              return pw.TableRow(
                children: [
                  pw.Text("${index + 1}",
                      textAlign: _columnAlignment, style: _cellStyle),
                  pw.Text("${_warehouse.name ?? 'N/A'}",
                      textAlign: _columnAlignment, style: _cellStyle),
                  pw.Text(
                    "${(_warehouse.totalProduct ?? 0).addCommaSeparator}",
                    textAlign: _columnAlignment,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_warehouse.purchaseProductValue ?? 0).addCommaSeparator}",
                    textAlign: _columnAlignment,
                    style: _cellStyle.copyWith(fontWeight: pw.FontWeight.bold),
                  ),
                ]
                    .map(
                      (cellWidget) => pw.Padding(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 10.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        child: cellWidget,
                      ),
                    )
                    .toList(),
              );
            }),

            // Total Calculation
            pw.TableRow(
              children: [
                ...List.generate(2, (index) => pw.SizedBox()),
                pw.Text(
                  'Total Value : ',
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${warehouseList.fold<num>(0, (p, e) => p + (e.purchaseProductValue ?? 0)).addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
              ]
                  .map(
                    (widget) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: widget,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

class __ReturnSaleReportItems extends pw.StatelessWidget {
  __ReturnSaleReportItems({required this.returnData});
  final List<rSm.SaleReturnData> returnData;
  @override
  pw.Widget build(pw.Context context) {
    final List<double> __columnWidths = [85, 70, 125, 105, 85, 85, 150, 85];

    final List<String> __headerColumns = [
      "Date",
      "Invoice",
      "Party Name",
      "Mobile",
      "Amount",
      "Pay. Type",
      "Return Amount",
      "Balance",
    ];

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        return pw.Container(
          child: pw.Column(
            children: <pw.Widget>[
              // Header Row
              pw.DecoratedBox(
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('212121'),
                ),
                child: pw.Row(
                  children: List.generate(
                    __headerColumns.length,
                    (index) {
                      final __columnTitle = __headerColumns[index];
                      return pw.Container(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 12.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        width: __columnWidths[index].pdfWidth(_size),
                        child: pw.Text(
                          __columnTitle,
                          textAlign: index + 1 == __headerColumns.length
                              ? pw.TextAlign.end
                              : null,
                          style: pw.Theme.of(context).paragraphStyle.copyWith(
                                fontSize: 12.pdfWidth(_size),
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Invoice Item Reports
              ...List.generate(
                returnData.length,
                (index) => __buildTableRow(
                  context,
                  index,
                  returnData: returnData,
                ),
              ),

              // Total Amount Calculation
              pw.Container(
                width: _size.x,
                padding: pw.EdgeInsets.symmetric(
                  horizontal: 10.pdfWidth(_size),
                  vertical: 5.pdfHeight(_size),
                ),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                    color: PdfColor.fromHex('97979F'),
                  ),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 2]
                          .pdfWidth(_size),
                      child: pw.Text(
                        'Total Return Sale : ',
                        textAlign: pw.TextAlign.start,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 1]
                          .pdfWidth(_size),
                      child: pw.Text(
                        "${AcnooUtils.businessCurrency}${returnData.fold<num>(
                              0,
                              (p, n) => p + (n.sale?.payableDueAmount ?? 0),
                            ).addCommaSeparator}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  pw.Widget __buildTableRow(
    pw.Context context,
    int index, {
    required List<rSm.SaleReturnData> returnData,
  }) {
    final List<double> __innerColumnWidths = [70, 125, 105, 85, 85, 150];

    final List<String> __rowData = [
      returnData[index].invoice ?? 'N/A',
      returnData[index].party?.name ?? 'N/A',
      returnData[index].party?.phone ?? 'N/A',
      "${AcnooUtils.businessCurrency}${returnData[index].grandTotal?.addCommaSeparator ?? '0'}",
      switch (returnData[index].sale?.paymentTypeId) {
        1 => "Cash",
        2 => "Bank",
        3 => "Cheque",
        4 => "Mobile Banking",
        5 => "Loan",
        6 => "Due",
        _ => "N/A",
      },
      "${AcnooUtils.businessCurrency}${returnData[index].paidAmount?.toString() ?? '0'}",
    ];

    final PdfColor _borderColor = PdfColor.fromHex('97979F');

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        final __cellPadding = pw.EdgeInsets.symmetric(
          horizontal: 10.pdfWidth(_size),
          vertical: 5.pdfHeight(_size),
        );

        return pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: _borderColor,
            ),
          ),
          child: pw.Row(
            children: <pw.Widget>[
              // Invoice Date
              pw.Container(
                width: 85.pdfWidth(_size),
                alignment: pw.Alignment.center,
                child: pw.Text(
                  DateFormat('dd MMMM yyyy').format(
                    returnData[index].returnDate!,
                  ),
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                      ),
                ),
              ),

              // Invoice Details
              pw.Container(
                width: (__innerColumnWidths.fold<double>(0, (p, n) => p + n))
                    .pdfWidth(_size),
                child: pw.Table(
                  children: [
                    // Top Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: List.generate(
                        __rowData.length,
                        (index) {
                          final __cellInfo = __rowData[index];
                          final __columnWidth = __innerColumnWidths[index];

                          return pw.Container(
                            padding: __cellPadding,
                            width: __columnWidth,
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              __cellInfo,
                              textAlign: pw.TextAlign.start,
                              style:
                                  pw.Theme.of(context).paragraphStyle.copyWith(
                                        fontSize: 12.pdfWidth(_size),
                                      ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Header Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('E9E9E9'),
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: [
                        "S.L",
                        "Product  Name",
                        "Quantity",
                        "Price",
                        "Unit",
                        "Amount",
                      ]
                          .asMap()
                          .entries
                          .map(
                            (entry) => pw.Container(
                              width: __innerColumnWidths[entry.key],
                              padding: __cellPadding,
                              alignment: pw.Alignment.centerLeft,
                              child: pw.Text(
                                entry.value,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    // Invoice Items
                    ...List.generate(
                      returnData[index].saleReturnDetails?.length ?? 0,
                      (columnIndex) {
                        final _soldItem =
                            returnData[index].sale?.saleDetails?[columnIndex];

                        final _returnedItem =
                            returnData[index].saleReturnDetails?.firstWhere(
                                  (rItem) =>
                                      rItem.productId == _soldItem?.productId,
                                );

                        return pw.TableRow(
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(
                              color: _borderColor,
                            ),
                          ),
                          children: [
                            // SL No.
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                (columnIndex + 1).toString(),
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Name
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                _soldItem?.productStock?.product?.name ?? 'N/A',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Quantity
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                _returnedItem?.quantity.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Price
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                "${AcnooUtils.businessCurrency}${(_returnedItem?.salePrice ?? 0).addCommaSeparator}",
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Unit
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                //TODO:[Unit Not available on sale data from api]
                                'N/A',
                                // __itemInfo.,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Amount
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                "${AcnooUtils.businessCurrency}${(_returnedItem?.totalPrice ?? 0).addCommaSeparator}",
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            )
                          ],
                        );
                      },
                    ),

                    // Bottom Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: <String>[
                        "Total",
                        "",
                        "${returnData[index].saleReturnDetails?.fold<int>(0, (p, eV) => p + (eV.quantity ?? 0)).addCommaSeparator}",
                        "",
                        "",
                        "${AcnooUtils.businessCurrency}${returnData[index].saleReturnDetails?.fold<num>(0, (p, n) => p + (n.totalPrice ?? 0)).addCommaSeparator}"
                      ]
                          .map(
                            (titles) => pw.Padding(
                              padding: __cellPadding,
                              child: pw.Text(
                                titles,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

              // Invoice Total Amount
              pw.Container(
                alignment: pw.Alignment.centerRight,
                width: 85.pdfWidth(_size),
                padding: pw.EdgeInsets.only(right: 10.pdfWidth(_size)),
                child: pw.Text(
                  "${AcnooUtils.businessCurrency}${returnData[index].grandTotal?.addCommaSeparator ?? '0'}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class __ReturnPurchaseReportItems extends pw.StatelessWidget {
  __ReturnPurchaseReportItems({required this.returnData});
  final List<prlm.PurchaseReturn> returnData;
  @override
  pw.Widget build(pw.Context context) {
    final List<double> __columnWidths = [85, 70, 125, 105, 85, 85, 150, 85];

    final List<String> __headerColumns = [
      "Date",
      "Invoice",
      "Party Name",
      "Mobile",
      "Amount",
      "Pay. Type",
      "Return Amount",
      "Balance",
    ];

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        return pw.Container(
          child: pw.Column(
            children: <pw.Widget>[
              // Header Row
              pw.DecoratedBox(
                decoration: pw.BoxDecoration(
                  color: PdfColor.fromHex('212121'),
                ),
                child: pw.Row(
                  children: List.generate(
                    __headerColumns.length,
                    (index) {
                      final __columnTitle = __headerColumns[index];
                      return pw.Container(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 12.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        width: __columnWidths[index].pdfWidth(_size),
                        child: pw.Text(
                          __columnTitle,
                          textAlign: index + 1 == __headerColumns.length
                              ? pw.TextAlign.end
                              : null,
                          style: pw.Theme.of(context).paragraphStyle.copyWith(
                                fontSize: 12.pdfWidth(_size),
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.white,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Invoice Item Reports
              ...List.generate(
                returnData.length,
                (index) => __buildTableRow(
                  context,
                  index,
                  returnData: returnData,
                ),
              ),

              // Total Amount Calculation
              pw.Container(
                width: _size.x,
                padding: pw.EdgeInsets.symmetric(
                  horizontal: 10.pdfWidth(_size),
                  vertical: 5.pdfHeight(_size),
                ),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                    color: PdfColor.fromHex('97979F'),
                  ),
                ),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 2]
                          .pdfWidth(_size),
                      child: pw.Text(
                        'Total Return Purchase : ',
                        textAlign: pw.TextAlign.start,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                    pw.SizedBox(
                      width: __columnWidths[__columnWidths.length - 1]
                          .pdfWidth(_size),
                      child: pw.Text(
                        "${AcnooUtils.businessCurrency}${returnData.fold<num>(
                              0,
                              (p, n) => p + (n.purchase?.payableDueAmount ?? 0),
                            ).addCommaSeparator}",
                        textAlign: pw.TextAlign.end,
                        style: pw.Theme.of(context).paragraphStyle.copyWith(
                              fontSize: 12.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  pw.Widget __buildTableRow(
    pw.Context context,
    int index, {
    required List<prlm.PurchaseReturn> returnData,
  }) {
    final List<double> __innerColumnWidths = [70, 125, 105, 85, 85, 150];

    final List<String> __rowData = [
      returnData[index].invoice ?? 'N/A',
      returnData[index].party?.name ?? 'N/A',
      returnData[index].party?.phone ?? 'N/A',
      "${AcnooUtils.businessCurrency}${returnData[index].grandTotal?.addCommaSeparator ?? '0'}",
      switch (returnData[index].purchase?.paymentTypeId) {
        1 => "Cash",
        2 => "Bank",
        3 => "Cheque",
        4 => "Mobile Banking",
        5 => "Loan",
        6 => "Due",
        _ => "N/A",
      },
      "${AcnooUtils.businessCurrency}${returnData[index].paidAmount?.toString() ?? '0'}",
    ];

    final PdfColor _borderColor = PdfColor.fromHex('97979F');

    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        final __cellPadding = pw.EdgeInsets.symmetric(
          horizontal: 10.pdfWidth(_size),
          vertical: 5.pdfHeight(_size),
        );

        return pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: _borderColor,
            ),
          ),
          child: pw.Row(
            children: <pw.Widget>[
              // Invoice Date
              pw.Container(
                width: 85.pdfWidth(_size),
                alignment: pw.Alignment.center,
                child: pw.Text(
                  DateFormat('dd MMMM yyyy').format(
                    returnData[index].returnDate!,
                  ),
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                      ),
                ),
              ),

              // Invoice Details
              pw.Container(
                width: (__innerColumnWidths.fold<double>(0, (p, n) => p + n))
                    .pdfWidth(_size),
                child: pw.Table(
                  children: [
                    // Top Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: List.generate(
                        __rowData.length,
                        (index) {
                          final __cellInfo = __rowData[index];
                          final __columnWidth = __innerColumnWidths[index];

                          return pw.Container(
                            padding: __cellPadding,
                            width: __columnWidth,
                            alignment: pw.Alignment.centerLeft,
                            child: pw.Text(
                              __cellInfo,
                              textAlign: pw.TextAlign.start,
                              style:
                                  pw.Theme.of(context).paragraphStyle.copyWith(
                                        fontSize: 12.pdfWidth(_size),
                                      ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Header Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: PdfColor.fromHex('E9E9E9'),
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: [
                        "S.L",
                        "Product  Name",
                        "Quantity",
                        "Price",
                        "Unit",
                        "Amount",
                      ]
                          .asMap()
                          .entries
                          .map(
                            (entry) => pw.Container(
                              width: __innerColumnWidths[entry.key],
                              padding: __cellPadding,
                              alignment: pw.Alignment.centerLeft,
                              child: pw.Text(
                                entry.value,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),

                    // Invoice Items
                    ...List.generate(
                      returnData[index].purchaseReturnDetails?.length ?? 0,
                      (columnIndex) {
                        final _soldItem = returnData[index]
                            .purchase
                            ?.purchaseDetails?[columnIndex];

                        final _returnedItem =
                            returnData[index].purchaseReturnDetails?.firstWhere(
                                  (rItem) =>
                                      rItem.productId == _soldItem?.productId,
                                );

                        return pw.TableRow(
                          decoration: pw.BoxDecoration(
                            border: pw.Border.all(
                              color: _borderColor,
                            ),
                          ),
                          children: [
                            // SL No.
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                (columnIndex + 1).toString(),
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Name
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                _soldItem?.productStock?.product?.name ?? 'N/A',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Quantity
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                _returnedItem?.quantity.toString() ?? '0',
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Product Price
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                "${AcnooUtils.businessCurrency}${(_returnedItem?.salePrice ?? 0).addCommaSeparator}",
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Unit
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                //TODO:[Unit Not available on sale data from api]
                                'N/A',
                                // __itemInfo.,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            ),

                            // Amount
                            pw.Container(
                              padding: __cellPadding,
                              width: (__innerColumnWidths[columnIndex] - 20)
                                  .pdfWidth(_size),
                              child: pw.Text(
                                "${AcnooUtils.businessCurrency}${(_returnedItem?.totalPrice ?? 0).addCommaSeparator}",
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                    ),
                              ),
                            )
                          ],
                        );
                      },
                    ),

                    // Bottom Row
                    pw.TableRow(
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(
                          color: _borderColor,
                        ),
                      ),
                      children: <String>[
                        "Total",
                        "",
                        "${returnData[index].purchaseReturnDetails?.fold<int>(0, (p, eV) => p + (eV.quantity ?? 0)).addCommaSeparator}",
                        "",
                        "",
                        "${AcnooUtils.businessCurrency}${returnData[index].purchaseReturnDetails?.fold<num>(0, (p, n) => p + (n.totalPrice ?? 0)).addCommaSeparator}"
                      ]
                          .map(
                            (titles) => pw.Padding(
                              padding: __cellPadding,
                              child: pw.Text(
                                titles,
                                textAlign: pw.TextAlign.start,
                                style: pw.Theme.of(context)
                                    .paragraphStyle
                                    .copyWith(
                                      fontSize: 12.pdfWidth(_size),
                                      fontWeight: pw.FontWeight.bold,
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

              // Invoice Total Amount
              pw.Container(
                alignment: pw.Alignment.centerRight,
                width: 85.pdfWidth(_size),
                padding: pw.EdgeInsets.only(right: 10.pdfWidth(_size)),
                child: pw.Text(
                  "${AcnooUtils.businessCurrency}${returnData[index].grandTotal?.addCommaSeparator ?? '0'}",
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).paragraphStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class __LedgerListReportItems extends pw.StatelessWidget {
  __LedgerListReportItems({required this.ledgerList});
  final List<ledger.Datum?> ledgerList;
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        final _tableBorder = pw.BorderSide(
          width: 0.5.pdfWidth(_size),
          color: PdfColor.fromHex('DEDEDE'),
        );

        final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
              fontSize: 10.pdfWidth(_size),
            );
        return pw.Table(
          border: pw.TableBorder(
            horizontalInside: _tableBorder,
            left: _tableBorder,
            right: _tableBorder,
            bottom: _tableBorder,
            top: _tableBorder,
          ),
          children: [
            // Header
            pw.TableRow(
              decoration: pw.BoxDecoration(
                color: PdfColor.fromHex('DEDEDE'),
              ),
              children: [
                "S.L",
                "Party Name",
                "Mobile",
                "Total Bill",
                "Total Paid",
                "Total Due",
              ].map((header) {
                return pw.Padding(
                  padding: pw.EdgeInsets.symmetric(
                    horizontal: 10.pdfWidth(_size),
                    vertical: 5.pdfHeight(_size),
                  ),
                  child: pw.Text(
                    header,
                    textAlign: switch (header) {
                      "Total Bill" ||
                      "Total Paid" ||
                      "Total Due" =>
                        pw.TextAlign.center,
                      _ => pw.TextAlign.start,
                    },
                    style: pw.Theme.of(context).defaultTextStyle.copyWith(
                          fontSize: 12.pdfWidth(_size),
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromHex('2E2E3E'),
                        ),
                  ),
                );
              }).toList(),
            ),

            // Info Row
            ...List.generate(ledgerList.length, (index) {
              final _party = ledgerList[index];

              return pw.TableRow(
                children: [
                  pw.Text("${index + 1}", style: _cellStyle),
                  pw.Text("${_party?.name ?? 'N/A'}", style: _cellStyle),
                  pw.Text("${_party?.phone ?? 'N/A'}", style: _cellStyle),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${_party?.partyTotalTransaction?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${_party?.partyTotalPaid?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_party?.partyTotalDue ?? 0).addCommaSeparator}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle.copyWith(
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ]
                    .map(
                      (cellWidget) => pw.Padding(
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 10.pdfWidth(_size),
                          vertical: 5.pdfHeight(_size),
                        ),
                        child: cellWidget,
                      ),
                    )
                    .toList(),
              );
            }),

            // Total Calculation
            pw.TableRow(
              children: [
                ...List.generate(4, (index) => pw.SizedBox()),
                pw.Text(
                  'Total Due : ',
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${ledgerList.fold<num>(0, (p, e) => p + (e?.partyTotalDue ?? 0)).addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
              ]
                  .map(
                    (widget) => pw.Padding(
                      padding: pw.EdgeInsets.symmetric(
                        horizontal: 10.pdfWidth(_size),
                        vertical: 5.pdfHeight(_size),
                      ),
                      child: widget,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

class __ReportFooter extends pw.StatelessWidget {
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              'Development By:acnoo.com',
              style: pw.Theme.of(context).paragraphStyle.copyWith(
                    fontSize: 12.pdfWidth(_size),
                    color: PdfColor.fromHex('716B6B'),
                  ),
            ),
            pw.Text(
              'Page-${context.pageNumber}',
              style: pw.Theme.of(context).paragraphStyle.copyWith(
                    fontSize: 12.pdfWidth(_size),
                    color: PdfColor.fromHex('716B6B'),
                  ),
            ),
          ],
        );
      },
    );
  }
}

extension __ResponsivePDFValues on num {
  double pdfWidth(PdfPoint pageSize) {
    final _widthFactor = pageSize.x / 793.57;

    return this * _widthFactor;
  }

  double pdfHeight(PdfPoint pageSize) {
    var _sizeDiff = 1123 / 793.57;

    return (this * _sizeDiff).pdfWidth(pageSize);
  }
}
