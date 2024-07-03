import 'dart:async';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../core/helpers/extensions.dart';
import '../../core/helpers/shared_directory.dart';
import '../data/business/due_list/due_collection_list_model.dart' as dclm;
import '../data/business/due_list/due_list_model.dart' as dlm;
import '../data/business/income_expense/expense_list_model.dart' as expense;
import '../data/business/income_expense/income_list_model.dart' as income;
import '../data/business/parties/parties_model.dart' as partyModel;
import '../data/business/parties/party_ledger_details_model.dart' as pldm;
import '../data/business/parties/party_ledger_list_model.dart' as ledger;
import '../data/business/parties/party_statement_details_model.dart' as psdm;
import '../data/business/sales/sale/return_sales_model.dart' as rSm;
import '../data/business/sales/sale/sales_list_model.dart';
import '../data/business/sales/sale_loss_profit_model.dart' as slp;
import '../data/products/products/products_model.dart' as productsModel;
import '../data/products/purchase/purchase_list_model.dart';
import '../data/products/purchase/purchase_return_list_model.dart' as prlm;
import '../data/products/warehouse/warehouse_model.dart' as wm;
import '../data/user_info/user_info_repo.dart';

import 'constants.dart';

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

FutureOr<String?> generateSalesReportPdf({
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

  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;

  final String path = '$_dir/salesreport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generatePurchaseReportPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/purchasereport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateDueReportPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/duereport.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateDueCollectionReportPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Due_Collection_Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateStockReportPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Stock Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateLossProfitReportPdf({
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

  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Loss Profit Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateIncomeReportPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Income Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateExpenseReportPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Expense Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateWarehouseListPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Warehouse Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateSalesReturnReportPdf({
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

  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Return Sale Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generatePurchaseReturnReportPdf({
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

  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Return Purchase Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateAllPartiesReportPdf({
  required List<partyModel.Party> partyList,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  const PdfPageFormat _pageFormat = PdfPageFormat.a4;

  num supplierTotalDue = 0;
  num supplierTotalAdvance = 0;

  num dealerTotalDue = 0;
  num dealerTotalAdvance = 0;

  num retailerTotalDue = 0;
  num retailerTotalAdvance = 0;

  num wholesalerTotalDue = 0;
  num wholesalerTotalAdvance = 0;

  (num advance, num supplierDue, num customerDue) _handleCalculation(
    partyModel.Party party,
  ) {
    final _openingAdvance = (party.balanceInfo?.openingBalance == 'Due'
            ? 0
            : num.tryParse(party.balanceInfo?.openingBalance ?? '0') ?? 0)
        .abs();

    num _supplierDue = 0;
    num _customerDue = 0;

    if (party.partyType == '1') {
      _supplierDue = (party.closingBalance ?? 0).abs();
      supplierTotalAdvance += _openingAdvance;
      supplierTotalDue += _supplierDue.abs();
    } else {
      _customerDue = (party.closingBalance ?? 0).abs();

      if (party.partyType == '2') {
        dealerTotalDue += _customerDue;
        dealerTotalAdvance += _openingAdvance;
      } else if (party.partyType == '3') {
        retailerTotalDue += _customerDue;
        retailerTotalAdvance += _openingAdvance;
      } else if (party.partyType == '4') {
        wholesalerTotalDue += _customerDue;
        wholesalerTotalAdvance += _openingAdvance;
      }
    }
    return (_openingAdvance, _supplierDue, _customerDue);
  }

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
                  'All Parties Report',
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
      __AllPartiesItem(
        rows: partyList.map((party) {
          final _aSdCd = _handleCalculation(party);
          return (
            party.name,
            party.partyType,
            party.phone,
            _aSdCd.$1,
            _aSdCd.$2,
            _aSdCd.$3
          );
        }).toList(),
        totalAdvance: (supplierTotalAdvance +
            dealerTotalAdvance +
            retailerTotalAdvance +
            wholesalerTotalAdvance),
        totalSupplierDue: supplierTotalDue,
        totalCustomerDue:
            (dealerTotalDue + retailerTotalDue + wholesalerTotalDue),
      ),
      __AllPartiesCalculation(
        retailerTotalAdvance: retailerTotalAdvance,
        wholesalerTotalAdvance: wholesalerTotalAdvance,
        dealerTotalAdvance: dealerTotalAdvance,
        supplierTotalAdvance: supplierTotalAdvance,
        retailerTotalDue: retailerTotalDue,
        wholesalerTotalDue: wholesalerTotalDue,
        dealerTotalDue: dealerTotalDue,
        supplierTotalDue: supplierTotalDue,
      )
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/All Parties Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateLedgerReportPdf({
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
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path = '$_dir/Ledger Report.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generateLedgerDetailsPdf({
  required pldm.Data ledgerDetails,
  String? fromDate,
  String? toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  final _pageFormat = PdfPageFormat.a4.landscape;

  //----------------------------Ledger Calculation Part----------------------------//
  //----------Opening Balance----------//
  final _party = ledgerDetails.party;
  final _isDue = _party?.balanceInfo?.openingBalanceType == "Due";
  num _openingBalance =
      num.tryParse(_party?.balanceInfo?.openingBalance ?? '0') ?? 0;
  //----------Opening Balance----------//

  String _getPaymentBy(int? id) {
    return switch (id) {
      1 => "Cash",
      2 => "Bank",
      3 => "Cheque",
      4 => "Mobile Banking",
      5 => "Loan",
      6 => "Due",
      7 => "Wallet",
      _ => "N/A",
    };
  }

  List<DateTime?> transactionDates = [];
  List<String> transactionModes = [];
  List<String?> accountNumbers = [];
  List<String?> narrations = [];
  List<String?> checkNumbers = [];
  List<String?> vouchers = [];
  List<num> _debits = [];
  List<num> _credits = [];
  List<num> _currentDue = [];
  void _checkDebitCredit({required pldm.Transaction transaction}) {
    final _transactionType =
        transaction.transactionableType?.trim().toLowerCase();
    if (_transactionType == 'sale') {
      final _debit = (transaction.transactionable?.grandTotal ?? 0);
      final _credit = 0;
      final _balance = (_currentDue.lastOrNull ?? 0) + _debit;

      _debits.add(_debit);
      _credits.add(_credit);
      _currentDue.add(_balance);
      return;
    } else if (switch (_transactionType) {
      'paid sale' || 'due collect' => true,
      _ => false,
    }) {
      final _debit = 0;
      final _credit = transaction.transactionable?.amount ?? 0;
      final _balance = (_currentDue.lastOrNull ?? 0) - _credit;

      _debits.add(_debit);
      _credits.add(_credit);
      _currentDue.add(_balance);
      return;
    }
    _debits.add(0);
    _credits.add(0);
    _currentDue.add(0);
    return;
  }

  void _addOpeningBalance() {
    num _debitBalance = _isDue ? _openingBalance : 0;
    num _creditBalance = _isDue ? 0 : _openingBalance;

    transactionDates.add(_party?.createdAt);
    transactionModes.add('Opening Balance');
    accountNumbers.add(null);
    narrations.add(null);
    checkNumbers.add(null);
    vouchers.add(null);
    _credits.add(_creditBalance);
    _debits.add(_debitBalance);
    _currentDue.add(_isDue ? _debitBalance : _creditBalance * (-1));
  }

  void _checkCurrentBalance() {
    if (fromDate == null || _party == null || _party.createdAt == null) return;

    final _fromDate = DateTime.parse(
      fromDate.split('/').reversed.toList().join('-'),
    );
    final _partyCretedAt = DateTime.parse(
      _party.createdAt!.toIso8601String().substring(0, 10),
    );

    final _showOpeningBalance = _fromDate.isBefore(_partyCretedAt) ||
        _fromDate.isAtSameMomentAs(_partyCretedAt);

    if (_showOpeningBalance) return _addOpeningBalance();
  }

  _checkCurrentBalance();

  ledgerDetails.transactions?.forEach((transaction) {
    final _transactionMode = switch (transaction.transactionableType) {
      'Sale' || 'Purchase' => 'Credit ${transaction.transactionableType}',
      null => 'N/A',
      _ =>
        'Received By ${_getPaymentBy(transaction.transactionable?.paymentTypeId)}'
    };
    final _invoice = transaction.transactionable?.invoice != null &&
            transaction.transactionable?.prefix != null
        ? "${transaction.transactionable?.prefix}${transaction.transactionable?.invoice}"
        : "N/A";
    final _paymentTypeId = transaction.transactionable?.paymentTypeId;

    transactionDates.add(transaction.transactionableDate);
    transactionModes.add(_transactionMode);
    accountNumbers.add(
      switch (_paymentTypeId) {
        2 || 4 => true,
        _ => false,
      }
          ? transaction.transactionable?.transactionid
          : null,
    );
    narrations.add(transaction.transactionable?.note);
    checkNumbers.add(
      _paymentTypeId != 3 ? null : transaction.transactionable?.transactionid,
    );
    vouchers.add(_invoice);
    _checkDebitCredit(transaction: transaction);
  });
  //----------------------------Ledger Calculation Part----------------------------//

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat).then(
      (theme) => theme.copyWith(
        margin: pw.EdgeInsets.fromLTRB(20, 20, 20, 10),
      ),
    ),
    header: (context) => !(context.pageNumber <= 1)
        ? pw.SizedBox()
        : pw.LayoutBuilder(
            builder: (context, constraints) {
              final _size = constraints!.biggest;

              return pw.Align(
                child: pw.Padding(
                  padding: pw.EdgeInsets.only(bottom: 16.pdfWidth(_size)),
                  child: pw.Column(
                    mainAxisSize: pw.MainAxisSize.min,
                    children: [
                      pw.Text(
                        userInfo?.business?.name ?? 'N/A',
                        style: pw.Theme.of(context).header3.copyWith(
                              fontSize: (17.5).pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey900,
                            ),
                      ),
                      pw.SizedBox(height: 2.pdfHeight(_size)),
                      pw.Text(
                        'Party Ledger',
                        style: pw.Theme.of(context).header3.copyWith(
                              fontSize: 16.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey900,
                            ),
                      ),
                      pw.SizedBox(height: 4.pdfHeight(_size)),
                      if (fromDate != null && toDate != null)
                        pw.Text(
                          "$fromDate To $toDate",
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
    build: (context) {
      return [
        // Party Info
        __PartyLedgerPartyInfo(party: _party),

        // Party Ledger Info
        __PartyLedgerDetailsTable(
          transactionDates: transactionDates,
          transactionModes: transactionModes,
          accountNumbers: accountNumbers,
          narrations: narrations,
          checkNumbers: checkNumbers,
          vouchers: vouchers,
          debits: _debits,
          credits: _credits,
          dueBalances: _currentDue,
        ),
        __PartyLedgerDetailsSum(
          totalDebit: _debits.fold<num>(0, (p, eV) => p + eV),
          totalCredit: _credits.fold<num>(0, (p, eV) => p + eV),
          totalBalance: _currentDue.lastOrNull ?? 0,
          closingBalance: ledgerDetails.currentBalance ?? 0,
        ),
      ];
    },
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path =
      '$_dir/${(ledgerDetails.party?.name) ?? ''} Ledger Details.pdf';
  final File file = File(path);
  var pdf = await doc.save();
  var data = await file.writeAsBytes(pdf);
  return data.path;
}

FutureOr<String?> generatePartyStatementDetailsPdf({
  required psdm.Data statementDetails,
  String? fromDate,
  String? toDate,
}) async {
  final pw.Document doc = pw.Document();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  final _pageFormat = PdfPageFormat.a4;

  final pw.MultiPage _page = pw.MultiPage(
    pageTheme: await _pageTheme(_pageFormat).then(
      (theme) => theme.copyWith(
        margin: pw.EdgeInsets.fromLTRB(20, 20, 20, 10),
      ),
    ),
    header: (context) => !(context.pageNumber <= 1)
        ? pw.SizedBox()
        : pw.LayoutBuilder(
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
                      pw.Text(
                        "Customer Name: ${statementDetails.party?.name}",
                        style: pw.Theme.of(context).header3.copyWith(
                              fontSize: 16.pdfWidth(_size),
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blueGrey900,
                            ),
                      ),
                      pw.SizedBox(height: 4.pdfHeight(_size)),
                      pw.Text(
                        "Party Statement Reports",
                        style: pw.Theme.of(context).header3.copyWith(
                              fontSize: 16.pdfWidth(_size),
                              fontWeight: pw.FontWeight.normal,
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
          ),
    build: (context) => [
      __PartyStatementDetails(
        transactions: statementDetails.transactions ?? [],
        totalTransaction: statementDetails.salePurchaseTotal ?? 0,
        totalReceived: statementDetails.receivedAmount ?? 0,
        totalDue: statementDetails.salePurchaseDue ?? 0,
        totalReturn: statementDetails.salePurchaseReturn ?? 0,
      ),
    ],
    footer: (context) => __ReportFooter(),
  );

  doc.addPage(_page);
  // final String dir = (await getApplicationDocumentsDirectory()).path;
  final _dir = (await getDownloadDirectory())?.path;
  if (_dir == null) return null;
  final String path =
      '$_dir/${(statementDetails.party?.name) ?? ''} Ledger Details.pdf';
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
      "${(dueCollectionList[index].invoice != null && dueCollectionList[index].prefix != null) ? "${dueCollectionList[index].prefix}${dueCollectionList[index].invoice}" : 'N/A'}",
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
                                    (collection.value.invoice != null &&
                                            collection.value.prefix != null)
                                        ? '${collection.value.prefix}${collection.value.invoice}'
                                        : 'N/A',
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
            ...List.generate(_generateStockList().length, (index) {
              final _stockItem = _generateStockList()[index];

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
                    "${AcnooUtils.businessCurrency}${(((_stockItem["stock_value"] as num?) ?? 0)).addCommaSeparator}",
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
                  "${AcnooUtils.businessCurrency}${productList.fold<num>(0, (p, eV) => p + (eV.stockValue ?? 0)).addCommaSeparator}",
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

  List<Map<String, dynamic>> _generateStockList() {
    if (productList.isEmpty) return [];
    return productList.fold<List<Map<String, dynamic>>>(
      [],
      (stockList, product) => stockList
        ..addAll(
          product.productStocks?.map(
                (stock) {
                  return {
                    "item_name": product.name,
                    "item_category": product.productCategory?.name,
                    "purchase_price": stock.purchasePrice,
                    "sale_price": stock.unitPrice,
                    "stock_quantity": stock.quantity,
                    "stock_value":
                        (stock.quantity ?? 0) * (stock.purchasePrice ?? 0),
                  };
                },
              ).toList() ??
              [],
        ),
    );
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
    final _invoice = (lossProfitData[index].invoice != null &&
            lossProfitData[index].prefix != null)
        ? "${lossProfitData[index].prefix}${lossProfitData[index].invoice}"
        : "N/A";

    final List<String> __rowData = [
      _invoice,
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

class __AllPartiesItem extends pw.StatelessWidget {
  __AllPartiesItem({
    required this.rows,
    required this.totalAdvance,
    required this.totalSupplierDue,
    required this.totalCustomerDue,
  });

  final num totalAdvance;
  final num totalSupplierDue;
  final num totalCustomerDue;
  final List<
      (
        String? partyName,
        String? partyType,
        String? phoneNumber,
        num advance,
        num supplierDue,
        num customerDue
      )> rows;

  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        final _tableBorder = pw.BorderSide(
          width: 0.5.pdfWidth(_size),
          color: PdfColor.fromHex('000000'),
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
                "Party Type",
                "Mobile",
                "Advance",
                "Supplier Due",
                "Customer Due",
              ].map((header) {
                return pw.Padding(
                  padding: pw.EdgeInsets.symmetric(
                    horizontal: 10.pdfWidth(_size),
                    vertical: 5.pdfHeight(_size),
                  ),
                  child: pw.Text(
                    header,
                    textAlign: switch (header) {
                      "Party Name" => pw.TextAlign.start,
                      _ => pw.TextAlign.center,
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

            ...rows.asMap().entries.map(
              (row) {
                return pw.TableRow(
                  children: [
                    pw.Text(
                      "${row.key + 1}",
                      style: _cellStyle,
                      textAlign: pw.TextAlign.center,
                    ),
                    pw.Text(
                      "${row.value.$1 ?? 'N/A'}",
                      style: _cellStyle,
                      textAlign: pw.TextAlign.start,
                    ),
                    pw.Text(
                      "${AcnooUtils.getPartyType(row.value.$2)}",
                      style: _cellStyle,
                      textAlign: pw.TextAlign.center,
                    ),
                    pw.Text(
                      "${row.value.$3 ?? 'N/A'}",
                      style: _cellStyle,
                      textAlign: pw.TextAlign.center,
                    ),
                    pw.Text(
                      "${AcnooUtils.businessCurrency}${row.value.$4.addCommaSeparator}",
                      textAlign: pw.TextAlign.center,
                      style: _cellStyle,
                    ),
                    pw.Text(
                      "${AcnooUtils.businessCurrency}${row.value.$5.addCommaSeparator}",
                      textAlign: pw.TextAlign.center,
                      style: _cellStyle,
                    ),
                    pw.Text(
                      "${AcnooUtils.businessCurrency}${row.value.$6.addCommaSeparator}",
                      textAlign: pw.TextAlign.center,
                      style: _cellStyle,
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
              },
            ),

            // Total Calculation
            pw.TableRow(
              children: [
                ...List.generate(2, (index) => pw.SizedBox()),
                pw.Text(
                  'Total : ',
                  textAlign: pw.TextAlign.start,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.SizedBox(),

                // Total Advance
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalAdvance.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),

                // Total Supplier's Due
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalSupplierDue.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),

                // Total Customer's Due
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalCustomerDue.addCommaSeparator}",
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

class __AllPartiesCalculation extends pw.StatelessWidget {
  __AllPartiesCalculation({
    required this.retailerTotalAdvance,
    required this.wholesalerTotalAdvance,
    required this.dealerTotalAdvance,
    required this.supplierTotalAdvance,
    required this.retailerTotalDue,
    required this.wholesalerTotalDue,
    required this.dealerTotalDue,
    required this.supplierTotalDue,
  });
  final num retailerTotalAdvance;
  final num wholesalerTotalAdvance;
  final num dealerTotalAdvance;
  final num supplierTotalAdvance;

  final num retailerTotalDue;
  final num wholesalerTotalDue;
  final num dealerTotalDue;
  final num supplierTotalDue;

  pw.TextStyle _bottomTextStyle(pw.Context context, PdfPoint size) =>
      pw.Theme.of(context).paragraphStyle.copyWith(
            fontWeight: pw.FontWeight.bold,
            fontSize: 14.pdfWidth(size),
          );

  final _keyColor = PdfColor.fromHex('585865');
  final _valueColor = PdfColor.fromHex('000000');

  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;
        return pw.Container(
          width: double.maxFinite,
          alignment: pw.Alignment.center,
          padding: pw.EdgeInsets.symmetric(vertical: 15.pdfHeight(_size)),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(
              color: PdfColor.fromHex('000000'),
              width: 0.5.pdfWidth(_size),
            ),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Spacer(flex: 2),
              pw.Expanded(
                flex: 8,
                child: pw.Column(
                  children: {
                    "Retailer Advance": retailerTotalAdvance.addCommaSeparator,
                    "Wholesaler Advance":
                        wholesalerTotalAdvance.addCommaSeparator,
                    "Dealer Advance": dealerTotalAdvance.addCommaSeparator,
                    "Supplier Advance": supplierTotalAdvance.addCommaSeparator,
                  }
                      .entries
                      .map(
                        (e) => pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Flexible(
                              flex: 6,
                              child: pw.Text(
                                e.key,
                                style:
                                    _bottomTextStyle(context, _size).copyWith(
                                  fontWeight: pw.FontWeight.normal,
                                  color: _keyColor,
                                ),
                              ),
                            ),
                            pw.SizedBox(width: 8.pdfWidth(_size)),
                            pw.Expanded(
                              flex: 5,
                              child: pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    ' :  ',
                                    style: _bottomTextStyle(context, _size),
                                  ),
                                  pw.Text(
                                    "${AcnooUtils.businessCurrency}${e.value}",
                                    style: _bottomTextStyle(context, _size)
                                        .copyWith(
                                      color: _valueColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
              pw.Spacer(flex: 3),
              pw.Expanded(
                flex: 8,
                child: pw.Column(
                  children: {
                    "Retailer Due": retailerTotalDue.addCommaSeparator,
                    "Wholesaler Due": wholesalerTotalDue.addCommaSeparator,
                    "Dealer Due": dealerTotalDue.addCommaSeparator,
                    "Supplier Due": supplierTotalDue.addCommaSeparator,
                  }
                      .entries
                      .map(
                        (e) => pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Flexible(
                              flex: 6,
                              child: pw.Text(
                                e.key,
                                style:
                                    _bottomTextStyle(context, _size).copyWith(
                                  fontWeight: pw.FontWeight.normal,
                                  color: _keyColor,
                                ),
                              ),
                            ),
                            pw.SizedBox(width: 8.pdfWidth(_size)),
                            pw.Expanded(
                              flex: 5,
                              child: pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    ' :  ',
                                    style: _bottomTextStyle(context, _size),
                                  ),
                                  pw.Text(
                                    "${AcnooUtils.businessCurrency}${e.value}",
                                    style: _bottomTextStyle(context, _size)
                                        .copyWith(
                                      color: _valueColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
              pw.Spacer(flex: 2),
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

class __PartyLedgerPartyInfo extends pw.StatelessWidget {
  __PartyLedgerPartyInfo({required this.party});
  final pldm.Party? party;
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        return pw.Column(
          children: [
            ...{
              "Name": party?.name ?? 'N/A',
              "Mobile": party?.phone ?? 'N/A',
              "Address": party?.address ?? 'N/A',
            }.entries.map(
                  (item) => pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.SizedBox(
                        width: (_size.x * 0.085).pdfWidth(_size),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              item.key,
                              style: pw.Theme.of(context).header3.copyWith(
                                    fontSize: 12.5.pdfWidth(_size),
                                    fontWeight: switch (item.key) {
                                      'Name' => pw.FontWeight.bold,
                                      _ => null,
                                    },
                                    color: PdfColors.blueGrey900,
                                  ),
                            ),
                            pw.Text(
                              " : ",
                              style: pw.Theme.of(context).header3.copyWith(
                                    fontSize: 12.5.pdfWidth(_size),
                                    fontWeight: switch (item.key) {
                                      'Name' => pw.FontWeight.bold,
                                      _ => null,
                                    },
                                    color: PdfColors.blueGrey900,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      pw.Text(
                        item.value,
                        style: pw.Theme.of(context).header3.copyWith(
                              fontSize: 13.pdfWidth(_size),
                              fontWeight: switch (item.key) {
                                'Name' => pw.FontWeight.bold,
                                _ => null,
                              },
                              color: PdfColors.blueGrey900,
                            ),
                      ),
                    ],
                  ),
                ),
            pw.SizedBox(height: 6.pdfHeight(_size)),
          ],
        );
      },
    );
  }
}

class __PartyLedgerDetailsTable extends pw.StatelessWidget {
  __PartyLedgerDetailsTable({
    required this.transactionDates,
    required this.transactionModes,
    required this.accountNumbers,
    required this.narrations,
    required this.checkNumbers,
    required this.vouchers,
    required this.debits,
    required this.credits,
    required this.dueBalances,
  });

  List<DateTime?> transactionDates;
  List<String> transactionModes;
  List<String?> accountNumbers;
  List<String?> narrations;
  List<String?> checkNumbers;
  List<String?> vouchers;
  List<num> debits;
  List<num> credits;
  List<num> dueBalances;
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints!.biggest;

        final _columnWidths = {
          0: pw.FixedColumnWidth(_size.x * 0.090),
          1: pw.FixedColumnWidth(_size.x * 0.135),
          2: pw.FlexColumnWidth(),
          3: pw.FlexColumnWidth(),
          4: pw.FlexColumnWidth(),
          5: pw.FixedColumnWidth(_size.x * 0.105),
          6: pw.FixedColumnWidth(_size.x * 0.110),
          7: pw.FixedColumnWidth(_size.x * 0.110),
          8: pw.FixedColumnWidth(_size.x * 0.115),
        };

        final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
              fontSize: 10.pdfWidth(_size),
            );

        final _isSameLength = [
          transactionDates,
          transactionModes,
          accountNumbers,
          narrations,
          checkNumbers,
          vouchers,
          debits,
          credits,
          dueBalances,
        ].every((element) => element.length == transactionDates.length);

        return !_isSameLength
            ? pw.SizedBox()
            : pw.Table(
                border: pw.TableBorder.all(color: PdfColor.fromHex('DEDEDE')),
                columnWidths: _columnWidths,
                defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
                children: <pw.TableRow>[
                  // Header Row
                  pw.TableRow(
                    children: [
                      "Date",
                      // "Type",
                      "Transaction Mode",
                      "A/C Name",
                      "Narration",
                      "Chq No.",
                      // "Received By",
                      "Voucher",
                      "Debit",
                      "Credit",
                      "Balance",
                    ]
                        .asMap()
                        .entries
                        .map(
                          (header) => pw.Padding(
                            padding: pw.EdgeInsets.symmetric(
                              horizontal: 6.pdfWidth(_size),
                              vertical: 4.pdfHeight(_size),
                            ),
                            child: pw.Text(
                              header.value,
                              textAlign: switch (header.key) {
                                0 => pw.TextAlign.left,
                                1 => pw.TextAlign.left,
                                2 => pw.TextAlign.left,
                                _ => pw.TextAlign.center,
                              },
                              style:
                                  pw.Theme.of(context).paragraphStyle.copyWith(
                                        fontSize: 10.pdfWidth(_size),
                                        fontWeight: pw.FontWeight.bold,
                                        color: PdfColors.black,
                                      ),
                            ),
                          ),
                        )
                        .toList(),
                  ),

                  // Other Transaction
                  ...transactionDates.asMap().entries.map((timeEntry) {
                    final _date = timeEntry.value == null
                        ? "N/A"
                        : DateFormat('dd/MM/yyyy').format(timeEntry.value!);
                    return pw.TableRow(
                      children: [
                        // Transaction Date
                        pw.Text(
                          _date,
                          textAlign: pw.TextAlign.left,
                          style: _cellStyle,
                        ),

                        // // Transaction Type
                        // pw.Text(
                        //   transaction.value.transactionableType ?? 'N/A',
                        //   textAlign: pw.TextAlign.center,
                        //   style: _cellStyle,
                        // ),

                        // Transaction Mode
                        pw.Text(
                          transactionModes[timeEntry.key],
                          textAlign: pw.TextAlign.left,
                          style: _cellStyle,
                        ),

                        // A/C Name
                        pw.Text(
                          accountNumbers[timeEntry.key] ?? '',
                          textAlign: pw.TextAlign.center,
                          style: _cellStyle,
                        ),

                        // Narration
                        pw.Text(
                          narrations[timeEntry.key] ?? '',
                          textAlign: pw.TextAlign.center,
                          style: _cellStyle,
                        ),

                        // Chq No.
                        pw.Text(
                          checkNumbers[timeEntry.key] ?? '',
                          textAlign: pw.TextAlign.center,
                          style: _cellStyle,
                        ),

                        // // Received By
                        // pw.Text(
                        //   transaction.value.transactionable?.user?.name ?? '',
                        //   textAlign: pw.TextAlign.center,
                        //   style: _cellStyle,
                        // ),

                        // Invoice No.
                        pw.Text(
                          vouchers[timeEntry.key] ?? '',
                          textAlign: pw.TextAlign.center,
                          style: _cellStyle,
                        ),

                        // Debit
                        pw.Text(
                          "${AcnooUtils.businessCurrency}${debits[timeEntry.key].addCommaSeparator}",
                          textAlign: pw.TextAlign.center,
                          style: _cellStyle.copyWith(
                              // fontWeight: pw.FontWeight.bold,
                              ),
                        ),

                        // Credit
                        pw.Text(
                          "${AcnooUtils.businessCurrency}${credits[timeEntry.key].addCommaSeparator}",
                          textAlign: pw.TextAlign.center,
                          style: _cellStyle.copyWith(
                              // fontWeight: pw.FontWeight.bold,
                              ),
                        ),

                        // Balance
                        pw.Text(
                          "${AcnooUtils.businessCurrency}${dueBalances[timeEntry.key].addCommaSeparator}",
                          textAlign: pw.TextAlign.center,
                          style: _cellStyle.copyWith(
                              // fontWeight: pw.FontWeight.bold,
                              ),
                        ),
                      ]
                          .map(
                            (cell) => pw.Padding(
                                padding: pw.EdgeInsets.symmetric(
                                    horizontal: 6.pdfWidth(_size),
                                    vertical: 4.pdfHeight(_size)),
                                child: cell),
                          )
                          .toList(),
                    );
                  })
                ],
              );
      },
    );
  }
}

class __PartyLedgerDetailsSum extends pw.StatelessWidget {
  final num totalDebit;
  final num totalCredit;
  final num closingBalance;
  final num totalBalance;
  __PartyLedgerDetailsSum({
    required this.totalDebit,
    required this.totalCredit,
    required this.totalBalance,
    required this.closingBalance,
  });
  @override
  pw.Widget build(pw.Context context) {
    return pw.LayoutBuilder(builder: (context, constraints) {
      final _size = constraints!.biggest;
      final _cellStyle = pw.Theme.of(context).defaultTextStyle.copyWith(
            fontSize: 10.pdfWidth(_size),
          );

      return pw.Column(
        children: [
          pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.end,
              children: [
                // Grand Total
                pw.Text(
                  "Grand Total:",
                  textAlign: pw.TextAlign.end,
                  style: _cellStyle.copyWith(
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                // Total Debit
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalDebit.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: _cellStyle.copyWith(
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                // Total Credit
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalCredit.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: _cellStyle.copyWith(
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                // Total Balance
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalBalance.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: _cellStyle.copyWith(
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ]
                  .asMap()
                  .entries
                  .map((cell) => pw.Container(
                        constraints: pw.BoxConstraints(
                          minHeight: cell.key == 0 ? 35 : 33,
                          maxHeight: cell.key == 0 ? 38 : 35,
                        ),
                        width: [
                          _size.x - ((_size.x * 0.110) * 2 + (_size.x * 0.115)),
                          _size.x * 0.110,
                          _size.x * 0.110,
                          _size.x * 0.115,
                        ][cell.key],
                        padding: pw.EdgeInsets.symmetric(
                          horizontal: 6.pdfWidth(_size),
                          vertical: (5.5).pdfHeight(_size),
                        ),
                        decoration: pw.BoxDecoration(
                            border: pw.Border.all(
                          color: PdfColor.fromHex('DEDEDE'),
                        )),
                        child: cell.value,
                      ))
                  .toList()),
          pw.SizedBox(height: 5.pdfHeight(_size)),

          // Closing Balance
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              "Closing balance                ${AcnooUtils.businessCurrency}${closingBalance.addCommaSeparator}",
              textAlign: pw.TextAlign.end,
              style: _cellStyle.copyWith(fontWeight: pw.FontWeight.bold),
            ),
          ),
        ],
      );
    });
  }
}

class __PartyStatementDetails extends pw.StatelessWidget {
  __PartyStatementDetails({
    required this.transactions,
    required this.totalTransaction,
    required this.totalReceived,
    required this.totalDue,
    required this.totalReturn,
  });
  final List<psdm.Transaction> transactions;
  final num totalTransaction;
  final num totalReceived;
  final num totalDue;
  final num totalReturn;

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
                "Date",
                "Invoice",
                // "Party Type",
                "Tnx Type",
                "Total",
                "Received",
                "Due",
                "Return Sales",
              ].map((header) {
                return pw.Padding(
                  padding: pw.EdgeInsets.symmetric(
                    horizontal: 10.pdfWidth(_size),
                    vertical: 5.pdfHeight(_size),
                  ),
                  child: pw.Text(
                    header,
                    textAlign: switch (header) {
                      "Date" => pw.TextAlign.start,
                      _ => pw.TextAlign.center,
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
            ...List.generate(_generateTransactions(transactions).length,
                (index) {
              final _transaction = _generateTransactions(transactions)[index];

              return pw.TableRow(
                children: [
                  pw.Text(
                    "${_transaction['date'] ?? 'N/A'}",
                    textAlign: pw.TextAlign.start,
                    style: _cellStyle,
                  ),
                  pw.Text("${_transaction["invoice"] ?? 'N/A'}",
                      style: _cellStyle),
                  pw.Text(
                    "${_transaction["tnxType"]}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_transaction["total"] as num?)?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_transaction["received"] as num?)?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_transaction["due"] as num?)?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
                  ),
                  pw.Text(
                    "${AcnooUtils.businessCurrency}${(_transaction["return"] as num?)?.addCommaSeparator ?? 0}",
                    textAlign: pw.TextAlign.center,
                    style: _cellStyle,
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
                  'Total : ',
                  textAlign: pw.TextAlign.end,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalTransaction.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalReceived.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalDue.addCommaSeparator}",
                  textAlign: pw.TextAlign.center,
                  style: pw.Theme.of(context).defaultTextStyle.copyWith(
                        fontSize: 12.pdfWidth(_size),
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromHex('2E2E3E'),
                      ),
                ),
                pw.Text(
                  "${AcnooUtils.businessCurrency}${totalReturn.addCommaSeparator}",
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

  List<Map<String, dynamic>> _generateTransactions(
    List<psdm.Transaction> transactions,
  ) {
    if (transactions.isEmpty) return [];

    String _getPartyType(String? partyType) {
      return switch (partyType) {
        "1" => "Supplier",
        "2" => "Dealer",
        "3" => "Retailer",
        "4" => "Wholesaler",
        _ => "N/A"
      };
    }

    List<Map<String, dynamic>> _transactionList = [];
    for (final transaction in transactions) {
      final _date = transaction.transactionableDate == null
          ? null
          : DateFormat("dd MMM yyyy").format(transaction.transactionableDate!);
      final _invoice = (transaction.transactionable?.prefix == null &&
              transaction.transactionable?.invoice == null)
          ? null
          : "${transaction.transactionable?.prefix}${transaction.transactionable?.invoice}";

      final _newTransaction = {
        "date": _date,
        "invoice": _invoice,
        // "partyType":_getPartyType(transaction.transactionable.)
        "tnxType": transaction.transactionableType ?? 'N/A',
        "total": switch (
            transaction.transactionableType?.trim().toLowerCase()) {
          "sale" || "purchase" => transaction.transactionable?.grandTotal ?? 0,
          "sale return" || "purchase return" => 0,
          "due collect" ||
          "due payment" =>
            transaction.transactionable?.dueAmount ?? 0,
          _ => 0,
        },

        "received": switch (
            transaction.transactionableType?.trim().toLowerCase()) {
          "sale" || "purchase" => transaction.transactionable?.paidAmount ?? 0,
          "sale return" || "purchase return" => 0,
          "due collect" ||
          "due payment" =>
            transaction.transactionable?.amount ?? 0,
          _ => 0,
        },

        "due": switch (transaction.transactionableType?.trim().toLowerCase()) {
          "sale" || "purchase" => transaction.transactionable?.dueAmount ?? 0,
          "sale return" || "purchase return" => 0,
          "due collect" ||
          "due payment" =>
            transaction.transactionable?.remainingDueAmount ?? 0,
          _ => 0,
        },

        "return": switch (
            transaction.transactionableType?.trim().toLowerCase()) {
          "sale return" ||
          "purchase return" =>
            transaction.transactionable?.grandTotal ?? 0,
          _ => 0,
        }
      };

      _transactionList.add(_newTransaction);
    }

    return _transactionList;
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
            context.pagesCount != context.pageNumber
                ? pw.SizedBox()
                : pw.Text(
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
