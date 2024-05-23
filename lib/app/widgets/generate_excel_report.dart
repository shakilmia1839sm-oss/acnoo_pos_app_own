import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';

import '../data/business/sales/sale/sales_list_model.dart';
import '../data/products/products/products_model.dart' as p;
import '../data/products/purchase/purchase_list_model.dart';
import '../data/products/warehouse/warehouse_model.dart' as wm;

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
    // sheet.appendRow(
    //     ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']);

    // Add data
    // for (int i = 0; i < saleList.length; i++) {
    //   sheet.appendRow([
    //     i + 1,
    //     saleList[i].saleDate,
    //     saleList[i].invoice,
    //     saleList[i].party?.name,
    //     saleList[i].grandTotal,
    //     saleList[i].paidAmount,
    //     saleList[i].dueAmount,
    //     saleList[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due"
    //   ]);
    // }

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
    // sheet.appendRow(
    //     ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']);

    // // Add data
    // for (int i = 0; i < saleList.length; i++) {
    //   sheet.appendRow([
    //     i + 1,
    //     saleList[i].purchaseDate,
    //     saleList[i].invoice,
    //     saleList[i].party?.name,
    //     saleList[i].grandTotal,
    //     saleList[i].paidAmount,
    //     saleList[i].dueAmount,
    //     saleList[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due"
    //   ]);
    // }

    // Save the Excel file
    final String dir = (await getApplicationDocumentsDirectory()).path;
    var file = File('$dir/purchase_report.xlsx');
    await file.writeAsBytes(excel.encode()!);
    print('Excel file generated: ${file.path}');
    return file.path;
  }

  FutureOr<String> generateStockReport(List<p.Product> productList) async {
    // Create an Excel workbook
    var excel = Excel.createExcel();

    // Create a sheet
    var sheet = excel['Sheet1'];

    // Add headers
    // sheet.appendRow([
    //   'S.L',
    //   'Name',
    //   'Category',
    //   'Purchase Price',
    //   'Sale Price',
    //   'Stock',
    //   'Status',
    //   'Stock Value',
    // ]);

    // if (productList.isNotEmpty) {
    //   List<Map<String, dynamic>> _stockList = [];
    //   for (final _product in productList) {
    //     if (_product.productType != p.ProductType.Standard ||
    //         _product.productStocks == null ||
    //         _product.productStocks!.isEmpty) {
    //       continue;
    //     }
    //     for (final _stock in _product.productStocks!) {
    //       final _newStock = {
    //         "item_name": _product.name,
    //         "item_category": _product.productCategory?.name,
    //         "purchase_price": _stock.purchasePrice,
    //         "sale_price": _stock.unitPrice,
    //         "stock_quantity": _stock.quantity,
    //       };
    //       _stockList.add(_newStock);
    //     }
    //   }

    //   // Add data
    //   if (_stockList.isNotEmpty) {
    //     for (final _stock in _stockList) {
    //       sheet.appendRow(
    //         [
    //           _stockList.indexOf(_stock) + 1,
    //           _stock["item_name"] ?? "N/A",
    //           _stock["item_category"] ?? "N/A",
    //           _stock["purchase_price"] ?? 0,
    //           _stock["sale_price"] ?? 0,
    //           _stock["stock_quantity"] ?? 0,
    //           (_stock["stock_quantity"] ?? 0) <= 0
    //               ? "Out Of Stock"
    //               : "In Stock",
    //           ((_stock["stock_quantity"] ?? 0) *
    //               (_stock["purchase_price"] ?? 0))
    //         ],
    //       );
    //     }
    //   }
    // }

    // Save the Excel file
    final String dir = (await getApplicationDocumentsDirectory()).path;
    var file = File('$dir/stock_report.xlsx');
    await file.writeAsBytes(excel.encode()!);
    print('Excel file generated: ${file.path}');
    return file.path;
  }

  static FutureOr<String> generateWarehouseReport(
    List<wm.Warehouse> warehouseList,
  ) async {
    // // Create an Excel workbook
    // final _excel = Excel.createExcel();

    // // Create a sheet
    // final _sheet = _excel['Sheet1'];

    // // Add headers
    // _sheet.appendRow(["S.L", "Warehouse Name", "Total Items", "Stock Value"]);

    // for (var i = 0; i < warehouseList.length; i++) {
    //   final _warehouse = warehouseList[i];

    //   _sheet.appendRow([
    //     (i + 1),
    //     _warehouse.name,
    //     _warehouse.totalProduct,
    //     _warehouse.purchaseProductValue,
    //   ]);
    // }

    // _sheet.appendRow(
    //   [
    //     'Total Value:',
    //     '',
    //     '',
    //     warehouseList.fold<num>(
    //       0,
    //       (p, eV) => p + (eV.purchaseProductValue ?? 0),
    //     ),
    //   ],
    // );

    // Save the Excel file
    final String dir = (await getApplicationDocumentsDirectory()).path;
    var file = File('$dir/Warehouse Report.xlsx');
    // await file.writeAsBytes(_excel.encode()!);
    print('Excel file generated: ${file.path}');
    return file.path;
  }
}
