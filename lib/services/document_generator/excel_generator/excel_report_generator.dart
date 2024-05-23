import 'dart:async';
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart' as p;

import '../../../app/data/business/sales/sale/sales_list_model.dart' as slm;

class AcnooExcelReportGenerator {
  // Shared Style
  static final _cellStyle = CellStyle(
    fontFamily: getFontFamily(FontFamily.Arial),
    horizontalAlign: HorizontalAlign.Center,
  );

  static FutureOr<String> generateSaleReport(
    List<slm.SaleData> saleList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Inserting Header Row
    final _headerRow = [
      'SL No.',
      'Date',
      'Invoice',
      'Name',
      'Total',
      'Paid',
      'Due',
      'Status'
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 0);

    saleList.asMap().entries.forEach((sale) {
      final _invoice = (sale.value.invoice != null && sale.value.prefix != null)
          ? "${sale.value.prefix}${sale.value.invoice}"
          : "N/A";

      final _cells = <CellValue>[
        IntCellValue(sale.key + 1),
        DateTimeCellValue.fromDateTime(sale.value.saleDate!),
        TextCellValue(_invoice),
        TextCellValue(sale.value.party?.name ?? 'N/A'),
        DoubleCellValue((sale.value.grandTotal ?? 0).toDouble()),
        DoubleCellValue((sale.value.paidAllAmount ?? 0).toDouble()),
        DoubleCellValue((sale.value.payableDueAmount ?? 0).toDouble()),
        TextCellValue((sale.value.payableDueAmount ?? 0) <= 0 ? "Paid" : "Due"),
      ];
      _sheet1.appendRow(_cells);
    });

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Date
      1: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomDateTimeNumFormat(formatCode: 'DD/MM/yyyy'),
      ),

      // Invoice
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Total
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Paid
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Due
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Status
      7: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),
    };

    // Header Row
    _sheet1.row(0).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex],
        );

    // Other Row
    for (var i = 1; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
              fontColorHexVal: switch (cell.value.toString()) {
                "Due" => ExcelColor.fromInt(0xffFF8C34),
                "Paid" => ExcelColor.fromInt(0xff23B100),
                _ => null,
              },
            ),
          );
    }
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await p.getApplicationDocumentsDirectory()).path;
    final _file = File(
      "$_dir/Sale Report${fromDate ?? ''}${toDate ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
}
