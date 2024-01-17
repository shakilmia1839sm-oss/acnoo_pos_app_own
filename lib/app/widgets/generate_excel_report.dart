import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import '../data/products/products/products_model.dart' as p;
import '../data/business/sales/sale/sales_list_model.dart';
import '../data/products/products/transactionable_product_model.dart';
import '../data/products/purchase/purchase_list_model.dart';

class GenerateExcelReport {
  FutureOr<String> generateSellReport(List<SaleData> saleList) async {
    // Replace this with your actual JSON data
    String jsonData =
        '[{"name": "John", "age": 25}, {"name": "Alice", "age": 30}]';

    // Parse the JSON data
    List<dynamic> data = jsonDecode(jsonData);

    // Create an Excel workbook
    var excel = Excel.createExcel();

    // Create a sheet
    var sheet = excel['Sheet1'];

    // Add headers
    sheet.appendRow(
        ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']);

    // Add data
    for (int i = 0; i < saleList.length; i++) {
      sheet.appendRow([
        i + 1,
        saleList[i].saleDate,
        saleList[i].invoice,
        saleList[i].party?.name,
        saleList[i].grandTotal,
        saleList[i].paidAmount,
        saleList[i].dueAmount,
        saleList[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due"
      ]);
    }

    // Save the Excel file
    final String dir = (await getApplicationDocumentsDirectory()).path;
    var file = File('$dir/sale_report.xlsx');
    await file.writeAsBytes(excel.encode()!);
    print('Excel file generated: ${file.path}');
    return file.path;
  }

  FutureOr<String> generatePurchaseReport(List<PurchaseData> saleList) async {
    // Replace this with your actual JSON data
    String jsonData =
        '[{"name": "John", "age": 25}, {"name": "Alice", "age": 30}]';

    // Parse the JSON data
    List<dynamic> data = jsonDecode(jsonData);

    // Create an Excel workbook
    var excel = Excel.createExcel();

    // Create a sheet
    var sheet = excel['Sheet1'];

    // Add headers
    sheet.appendRow(
        ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']);

    // Add data
    for (int i = 0; i < saleList.length; i++) {
      sheet.appendRow([
        i + 1,
        saleList[i].purchaseDate,
        saleList[i].invoice,
        saleList[i].party?.name,
        saleList[i].grandTotal,
        saleList[i].paidAmount,
        saleList[i].dueAmount,
        saleList[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due"
      ]);
    }

    // Save the Excel file
    final String dir = (await getApplicationDocumentsDirectory()).path;
    var file = File('$dir/purchase_report.xlsx');
    await file.writeAsBytes(excel.encode()!);
    print('Excel file generated: ${file.path}');
    return file.path;
  }

  FutureOr<String> generateStockReport(List<p.Product> products) async {
    // Replace this with your actual JSON data
    String jsonData =
        '[{"name": "John", "age": 25}, {"name": "Alice", "age": 30}]';

    // Parse the JSON data
    List<dynamic> data = jsonDecode(jsonData);

    // Create an Excel workbook
    var excel = Excel.createExcel();

    // Create a sheet
    var sheet = excel['Sheet1'];

    // Add headers
    sheet.appendRow([
      'S.L',
      'Name',
      'Category',
      'Sale Price',
      'Purchase Price',
      'Stock Value',
      'Stock',
      'Status'
    ]);

    // Add data
    for (int i = 0; i < products.length; i++) {
      sheet.appendRow([
        i + 1,
        products[i].name,
        products[i].productCategory,
        products[i].salePrice,
        products[i].purchasePrice,
        products[i].quantity! * products[i].purchasePrice!,
        products[i].quantity,
        products[i].quantity!.toInt() == 0 ? "Out Of Stock" : "In Stock"
      ]);
    }

    // Save the Excel file
    final String dir = (await getApplicationDocumentsDirectory()).path;
    var file = File('$dir/stock_report.xlsx');
    await file.writeAsBytes(excel.encode()!);
    print('Excel file generated: ${file.path}');
    return file.path;
  }
}
