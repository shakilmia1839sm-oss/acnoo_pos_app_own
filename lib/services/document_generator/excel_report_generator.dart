import 'dart:async';
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:intl/intl.dart';

import 'package:electronics_pos/app/widgets/constants.dart';

import '../../../app/data/business/due_list/due_list_model.dart' as dlm;
import '../../../app/data/business/sales/sale_loss_profit_model.dart' as slpm;
import '../../app/data/business/due_list/due_collection_list_model.dart'
    as dclm;
import '../../app/data/business/income_expense/expense_list_model.dart' as elrm;
import '../../app/data/business/income_expense/income_list_model.dart' as ilrm;
import '../../app/data/business/parties/parties_model.dart' as partiesModel;
import '../../app/data/business/parties/party_ledger_details_model.dart'
    as pldm;
import '../../app/data/business/sales/sale/return_sales_model.dart' as rslm;
import '../../app/data/business/parties/party_ledger_list_model.dart' as pllm;
import '../../app/data/business/parties/party_statement_details_model.dart'
    as psdm;
import '../../app/data/business/sales/sale/sales_list_model.dart' as slm;
import '../../app/data/products/products/products_model.dart' as productsModel;
import '../../app/data/products/purchase/purchase_list_model.dart' as plm;
import '../../app/data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../app/data/products/warehouse/warehouse_model.dart' as wm;
import '../../app/data/user_info/user_info_repo.dart';
import '../../core/helpers/shared_directory.dart';

class AcnooExcelReportGenerator {
  static final _userInfo = UserInfoRepoSingleton.instance.userInfo;

  // Shared Style
  static final _cellStyle = CellStyle(
    fontFamily: getFontFamily(FontFamily.Microsoft_Sans_Serif),
    horizontalAlign: HorizontalAlign.Center,
  );

  //------------------------All Parties Report------------------------//
  static FutureOr<String?> generateAllPartiesReport(
    List<partiesModel.Party> partyList,
  ) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];
    final _today = DateFormat('dd/MM/yyyy').format(DateTime.now());

    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Name
      1: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Type
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Phone Number
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Advance
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Supplier Due
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Customer Due
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("G6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nAll Parties Report\nDate: ${_today}',
      ),
    );

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Party Name",
      "Party Type",
      "Mobile",
      "Advance",
      "Supplier Due",
      "Customer Due",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // [Header] Row Style
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    num supplierTotalDue = 0;
    num supplierTotalAdvance = 0;

    num dealerTotalDue = 0;
    num dealerTotalAdvance = 0;

    num retailerTotalDue = 0;
    num retailerTotalAdvance = 0;

    num wholesalerTotalDue = 0;
    num wholesalerTotalAdvance = 0;

    (num advance, num supplierDue, num customerDue) _handleCalculation(
      partiesModel.Party party,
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

    // Parties List
    List<List<CellValue>> _rows = [];
    partyList.forEach((party) {
      final _aSdCd = _handleCalculation(party);
      final _cells = <CellValue>[
        TextCellValue(party.name ?? 'N/A'),
        TextCellValue(AcnooUtils.getPartyType(party.partyType)),
        TextCellValue(party.phone ?? 'N/A'),
        DoubleCellValue(_aSdCd.$1.toDouble()),
        DoubleCellValue(_aSdCd.$2.toDouble()),
        DoubleCellValue(_aSdCd.$3.toDouble()),
      ];
      _rows.add(_cells);
    });
    _rows.asMap().forEach((sl, row) {
      row.insert(0, IntCellValue(sl + 1));
      _sheet1.appendRow(row);
    });

    // [Other] Row Style
    for (var i = 8; i <= _sheet1.rows.length - 1; i++) {
      _sheet1.row(i).forEach(
            (cell) => cell?.cellStyle = columnStyles[cell.columnIndex],
          );
    }

    // [Total] Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total : '),
    );

    final _totalAdvanceCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalAdvanceCell.value = FormulaCellValue(
      'SUM(E8:E${_sheet1.rows.length - 1})',
    );

    final _totalSupplierDue = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalSupplierDue.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalCustomerDue = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalCustomerDue.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    // [Total] Row Style
    _sheet1.row(_sheet1.rows.length - 1).asMap().entries.forEach(
          (totalRow) => totalRow.value?.cellStyle = _cellStyle.copyWith(
            horizontalAlignVal: switch (totalRow.key) {
              4 || 5 || 6 => HorizontalAlign.Center,
              _ => HorizontalAlign.Right,
            },
            verticalAlignVal: VerticalAlign.Center,
            boldVal: true,
          ),
        );

    // [Overview] Row
    final _overviewData = [
      {
        "Retailer Advance": retailerTotalAdvance,
        "Retailer Due": retailerTotalDue
      },
      {
        "Wholesaler Advance": wholesalerTotalAdvance,
        "Wholesaler Due": wholesalerTotalDue
      },
      {
        "Dealer Advance": dealerTotalAdvance,
        "Dealer Due": dealerTotalDue,
      },
      {
        "Supplier Advance": supplierTotalAdvance,
        "Supplier Due": supplierTotalDue,
      },
    ];

    _sheet1.appendRow(List.generate(7, (index) => TextCellValue('')));
    _overviewData.forEach((ovData) {
      List<CellValue> _row = [];
      ovData.entries.forEach((element) {
        _row.add(TextCellValue(''));
        _row.add(TextCellValue(element.key));
        _row.add(DoubleCellValue(element.value.toDouble()));
      });

      _sheet1.appendRow(_row);
    });

    // _sheet1.row(_sheet1.rows.length - 5).asMap().entries.forEach(
    //       (ovRow) => ovRow.value?.cellStyle = _cellStyle.copyWith(
    //           boldVal: switch (ovRow.key) {
    //         2 || 5 => true,
    //         _ => false,
    //       }),
    //     );

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/All Parties Report ${_today.split('/').join('-')}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------All Parties Report------------------------//

  //------------------------Sale Report------------------------//
  static FutureOr<String?> generateSaleReport(
    List<slm.SaleData> saleList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("J6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nSales Reports\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Party Name",
      "Party Type",
      "Bill amount",
      "Paid",
      "Due",
      "Payment Type",
      "Sales By"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Sale List
    saleList.asMap().entries.forEach((sale) {
      final _invoice = (sale.value.invoice != null && sale.value.prefix != null)
          ? "${sale.value.prefix}${sale.value.invoice}"
          : "N/A";
      final _partyType = switch (sale.value.party?.partyType) {
        "1" => "Supplier",
        "2" => "Dealer",
        "3" => "Retailer",
        "4" => "Wholesaler",
        _ => "Retailer",
      };

      final _cells = <CellValue>[
        IntCellValue(sale.key + 1),
        DateTimeCellValue.fromDateTime(sale.value.saleDate!),
        TextCellValue(_invoice),
        TextCellValue(sale.value.party?.name ?? 'N/A'),
        TextCellValue(_partyType),
        DoubleCellValue((sale.value.grandTotal ?? 0).toDouble()),
        DoubleCellValue((sale.value.paidAllAmount ?? 0).toDouble()),
        DoubleCellValue((sale.value.payableDueAmount ?? 0).toDouble()),
        TextCellValue(sale.value.paymentType?.name ?? 'N/A'),
        TextCellValue(sale.value.user?.name ?? 'N/A'),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalBillCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalBillCelll.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalPaidCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCelll.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(H8:H${_sheet1.rows.length - 1})',
    );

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

      // Party Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Type
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Bill amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Payment Type
      8: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Sales By
      9: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) => cell?.cellStyle = columnStyles[cell.columnIndex],
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Sale Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Sale Report------------------------//

  //------------------------Return Sale Report------------------------//
  static FutureOr<String?> generateReturnSaleReport(
    List<rslm.SaleReturnData> purchaseList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("J6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nReturn Sale Reports\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Party Name",
      "Party Type",
      "Sale",
      "Paid",
      "Return",
      "Payment Type",
      "Return By"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Sale List
    purchaseList.asMap().entries.forEach((sale) {
      final _invoice = (sale.value.invoice != null && sale.value.prefix != null)
          ? "${sale.value.prefix}${sale.value.invoice}"
          : "N/A";
      final _partyType = switch (sale.value.party?.partyType) {
        "1" => "Supplier",
        "2" => "Dealer",
        "3" => "Retailer",
        "4" => "Wholesaler",
        _ => "Supplier",
      };

      final _cells = <CellValue>[
        IntCellValue(sale.key + 1),
        DateTimeCellValue.fromDateTime(sale.value.returnDate!),
        TextCellValue(_invoice),
        TextCellValue(sale.value.party?.name ?? 'N/A'),
        TextCellValue(_partyType),
        DoubleCellValue((sale.value.sale?.grandTotal ?? 0).toDouble()),
        DoubleCellValue((sale.value.sale?.paidAmount ?? 0).toDouble()),
        DoubleCellValue((sale.value.grandTotal ?? 0).toDouble()),
        TextCellValue(sale.value.paymentBy ?? 'N/A'),
        TextCellValue(sale.value.user?.name ?? 'N/A'),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalSaleCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalSaleCelll.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalPaidCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCelll.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    final _totalReturnCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalReturnCelll.value = FormulaCellValue(
      'SUM(H8:H${_sheet1.rows.length - 1})',
    );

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

      // Party Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Type
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Bill amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Payment Type
      8: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Sales By
      9: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Sale Return Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Return Sale Report------------------------//

  //------------------------Purchase Report------------------------//
  static FutureOr<String?> generatePurchaseReport(
    List<plm.PurchaseData> purchaseList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("J6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nPurchase Reports\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Party Name",
      "Party Type",
      "Bill amount",
      "Paid",
      "Due",
      "Payment Type",
      "Purchase By"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Sale List
    purchaseList.asMap().entries.forEach((purchase) {
      final _invoice =
          (purchase.value.invoice != null && purchase.value.prefix != null)
              ? "${purchase.value.prefix}${purchase.value.invoice}"
              : "N/A";
      final _partyType = switch (purchase.value.party?.partyType) {
        "1" => "Supplier",
        "2" => "Dealer",
        "3" => "Retailer",
        "4" => "Wholesaler",
        _ => "Supplier",
      };

      final _cells = <CellValue>[
        IntCellValue(purchase.key + 1),
        DateTimeCellValue.fromDateTime(purchase.value.purchaseDate!),
        TextCellValue(_invoice),
        TextCellValue(purchase.value.party?.name ?? 'N/A'),
        TextCellValue(_partyType),
        DoubleCellValue((purchase.value.grandTotal ?? 0).toDouble()),
        DoubleCellValue((purchase.value.paidAllAmount ?? 0).toDouble()),
        DoubleCellValue((purchase.value.payableDueAmount ?? 0).toDouble()),
        TextCellValue(purchase.value.paymentType?.name ?? 'N/A'),
        TextCellValue(purchase.value.user?.name ?? 'N/A'),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalBillCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalBillCelll.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalPaidCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCelll.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(H8:H${_sheet1.rows.length - 1})',
    );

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

      // Party Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Type
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Bill amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Payment Type
      8: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Sales By
      9: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Purchase Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Purchase Report------------------------//

  //------------------------Return Purchase Report------------------------//
  static FutureOr<String?> generateReturnPurchaseReport(
    List<prlm.PurchaseReturn> returnPurchaseList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("J6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nReturn Purchase Reports\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Party Name",
      "Party Type",
      "Sale",
      "Paid",
      "Return",
      "Payment Type",
      "Return By"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Sale List
    returnPurchaseList.asMap().entries.forEach((purchase) {
      final _invoice =
          (purchase.value.invoice != null && purchase.value.prefix != null)
              ? "${purchase.value.prefix}${purchase.value.invoice}"
              : "N/A";
      final _partyType = switch (purchase.value.party?.partyType) {
        "1" => "Supplier",
        "2" => "Dealer",
        "3" => "Retailer",
        "4" => "Wholesaler",
        _ => "Supplier",
      };

      final _cells = <CellValue>[
        IntCellValue(purchase.key + 1),
        DateTimeCellValue.fromDateTime(purchase.value.returnDate!),
        TextCellValue(_invoice),
        TextCellValue(purchase.value.party?.name ?? 'N/A'),
        TextCellValue(_partyType),
        DoubleCellValue((purchase.value.grandTotal ?? 0).toDouble()),
        DoubleCellValue((purchase.value.paidAmount ?? 0).toDouble()),
        DoubleCellValue((purchase.value.grandTotal ?? 0).toDouble()),
        TextCellValue(purchase.value.paymentBy ?? 'N/A'),
        TextCellValue(purchase.value.user?.name ?? 'N/A'),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalBillCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalBillCelll.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalPaidCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCelll.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(H8:H${_sheet1.rows.length - 1})',
    );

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

      // Party Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Type
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Bill amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Payment Type
      8: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Sales By
      9: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Return Purchase Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Return Purchase Report------------------------//

  //------------------------Stock Report------------------------//
  static FutureOr<String?> generateStockReport(
    List<productsModel.Product> productList,
  ) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];
    final _today = DateFormat('dd/MM/yyyy').format(DateTime.now());

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("G6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nStock Report\n${_today}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Item Name",
      "Item Category",
      "Purchase Price",
      "Sale Price",
      "Stock Quantity",
      "Stock Value",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Product List
    List<List<CellValue>> _rows = [];
    productList.forEach((product) {
      if (product.productStocks?.isNotEmpty == true) {
        product.productStocks?.forEach((stock) {
          final _stockValue =
              (stock.quantity ?? 0) * (stock.purchasePrice ?? 0);
          final _cells = <CellValue>[
            TextCellValue(product.name ?? 'N/A'),
            TextCellValue(product.productCategory?.name ?? 'N/A'),
            DoubleCellValue((stock.purchasePrice ?? 0).toDouble()),
            DoubleCellValue((stock.salePrice ?? 0).toDouble()),
            DoubleCellValue((stock.quantity ?? 0).toDouble()),
            DoubleCellValue(_stockValue.toDouble()),
          ];
          _rows.add(_cells);
        });
      }
    });
    _rows.asMap().forEach((sl, row) {
      row.insert(0, IntCellValue(sl + 1));
      _sheet1.appendRow(row);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalStockValueCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalStockValueCell.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Product Name
      1: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Product's Category Name
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Purchase Price
      3: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Sale Price
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Stock Quantity
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Stock Value
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Stock Report${_today.split('/').join('-')}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Stock Report------------------------//

  //------------------------Warehouse Report------------------------//
  static FutureOr<String?> generateWarehouseReport(
    List<wm.Warehouse> warehouseList,
  ) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];
    final _today = DateFormat('dd/MM/yyyy').format(DateTime.now());

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("D6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nWarehouse Report\nDate: ${_today}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Warehouse Name",
      "Total Items",
      "Stock Value",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Warehouse List
    List<List<CellValue>> _rows = [];
    warehouseList.forEach((warehouse) {
      final _cells = <CellValue>[
        TextCellValue(warehouse.name ?? 'N/A'),
        DoubleCellValue((warehouse.totalProduct ?? 0).toDouble()),
        DoubleCellValue((warehouse.purchaseProductValue ?? 0).toDouble()),
      ];
      _rows.add(_cells);
    });
    _rows.asMap().forEach((sl, row) {
      row.insert(0, IntCellValue(sl + 1));
      _sheet1.appendRow(row);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 1,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalQuantityCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 2,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalQuantityCell.value = FormulaCellValue(
      'SUM(C8:C${_sheet1.rows.length - 1})',
    );

    final _totalStockValueCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalStockValueCell.value = FormulaCellValue(
      'SUM(D8:D${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Warehouse Name
      1: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Item Quantity
      2: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###'),
      ),

      // Stock Value
      3: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Stock Report${_today.split('/').join('-')}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Warehouse Report------------------------//

  //------------------------Loss Profit Report------------------------//
  static FutureOr<String?> generateLossProfitReport(
    List<slpm.LossProfit> lossProfitList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("H6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nLoss/Profit Report\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Party Name",
      "Sale	",
      "Profit",
      "Loss",
      "Status"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Sale List
    lossProfitList.asMap().entries.forEach((lossProfit) {
      final _invoice =
          (lossProfit.value.invoice != null && lossProfit.value.prefix != null)
              ? "${lossProfit.value.prefix}${lossProfit.value.invoice}"
              : "N/A";

      final _cells = <CellValue>[
        IntCellValue(lossProfit.key + 1),
        DateTimeCellValue.fromDateTime(lossProfit.value.saleDate!),
        TextCellValue(_invoice),
        TextCellValue(lossProfit.value.party?.name ?? 'N/A'),
        DoubleCellValue((lossProfit.value.grandTotal ?? 0).toDouble()),
        DoubleCellValue(
          (lossProfit.value.saleDetailsSumProfit ?? 0).toDouble(),
        ),
        DoubleCellValue((lossProfit.value.saleDetailsSumLoss ?? 0).toDouble()),
        TextCellValue(
          (lossProfit.value.payableDueAmount ?? 0) <= 0 ? "Paid" : "Due",
        ),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalBillCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalBillCelll.value = FormulaCellValue(
      'SUM(E8:E${_sheet1.rows.length - 1})',
    );

    final _totalPaidCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCelll.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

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

      // Party Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Sale Amount
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Profit
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Loss
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Status
      7: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Loss-Profit Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Loss Profit Report------------------------//

  //------------------------Ledger List Report------------------------//
  static FutureOr<String?> generateLedgerListReport(
    List<pllm.Datum> ledgerList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("G6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nLedger Report',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Party Name",
      "Phone Number",
      "Party Type",
      "Total Amount",
      "Paid",
      "Due",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Sale List
    ledgerList.asMap().entries.forEach((party) {
      final _partyType = switch (party.value.partyType) {
        "1" => "Supplier",
        "2" => "Dealer",
        "3" => "Retailer",
        "4" => "Wholesaler",
        _ => "Retailer",
      };

      final _cells = <CellValue>[
        IntCellValue(party.key + 1),
        TextCellValue(party.value.name ?? 'N/A'),
        TextCellValue(party.value.phone ?? 'N/A'),
        TextCellValue(_partyType),
        DoubleCellValue((party.value.partyTotalTransaction ?? 0).toDouble()),
        DoubleCellValue((party.value.partyTotalPaid ?? 0).toDouble()),
        DoubleCellValue((party.value.partyTotalDue ?? 0).toDouble()),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalBillCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalBillCelll.value = FormulaCellValue(
      'SUM(E8:E${_sheet1.rows.length - 1})',
    );

    final _totalPaidCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCelll.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Name
      1: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Mobile Number
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Type
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Total Amount
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid Amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due Amount
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Ledger List Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Ledger List Report------------------------//

  //------------------------Ledger Details Report------------------------//
  static FutureOr<String?> generateLedgerDetailsReport(
    pldm.Data ledgerDetails, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("J6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nLedger Details Report${(fromDate == null && toDate == null) ? '' : '\nDuration ${fromDate} to ${toDate}'}',
      ),
    );

    // Party Info
    _sheet1.merge(
      CellIndex.indexByString("A7"),
      CellIndex.indexByString("J10"),
      customValue: TextCellValue(
        'Name  : ${ledgerDetails.party?.name ?? 'N/A'}\nMobile  : ${ledgerDetails.party?.phone ?? 'N/A'}\nAddress  : ${ledgerDetails.party?.address ?? 'N/A'}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Transaction Mode",
      "A/C Name",
      "Narration",
      "Chq No.",
      "Voucher",
      "Debit",
      "Credit",
      "Balance"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 10);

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

    (num debit, num credit, num balance) _checkDebitCredit({
      required pldm.Transaction transaction,
    }) {
      final _transactionType =
          transaction.transactionableType?.trim().toLowerCase();
      if (_transactionType == 'sale') {
        final _debit = (transaction.transactionable?.grandTotal ?? 0);
        final _credit = 0;
        final _balance = transaction.transactionable?.ledgerBalance ?? 0;

        return (_debit, _credit, _balance);
      } else if (switch (_transactionType) {
        'paid sale' || 'due collect' => true,
        _ => false,
      }) {
        final _debit = 0;
        final _credit = transaction.transactionable?.amount ?? 0;
        final _balance = transaction.transactionable?.ledgerBalance ?? 0;

        return (_debit, _credit, _balance);
      }
      return (0, 0, 0);
    }

    List<List<CellValue>> _transactionList = [];
    ledgerDetails.transactions?.forEach((transaction) {
      final _paymentTypeId = transaction.transactionable?.paymentTypeId;

      final _transactionDate = transaction.transactionableDate == null
          ? TextCellValue("N/A")
          : DateTimeCellValue.fromDateTime(transaction.transactionableDate!);

      final _transactionMode = switch (transaction.transactionableType) {
        'Sale' || 'Purchase' => 'Credit ${transaction.transactionableType}',
        null => 'N/A',
        _ =>
          'Received By ${_getPaymentBy(transaction.transactionable?.paymentTypeId)}'
      };

      final _accountNumber = switch (_paymentTypeId) {
        2 || 4 => true,
        _ => false,
      }
          ? transaction.transactionable?.transactionid ?? "N/A"
          : "";

      final _narration = transaction.transactionable?.note ?? '';
      final _chqNo = _paymentTypeId != 3
          ? ""
          : transaction.transactionable?.transactionid ?? "N/A";

      final _invoice = transaction.transactionable?.invoice != null &&
              transaction.transactionable?.prefix != null
          ? "${transaction.transactionable?.prefix}${transaction.transactionable?.invoice}"
          : "N/A";

      final _dcb = _checkDebitCredit(transaction: transaction);
      final _newTransaction = [
        _transactionDate,
        TextCellValue(_transactionMode),
        TextCellValue(_accountNumber),
        TextCellValue(_narration),
        TextCellValue(_chqNo),
        TextCellValue(_invoice),
        DoubleCellValue(_dcb.$1.toDouble()),
        DoubleCellValue(_dcb.$2.toDouble()),
        DoubleCellValue(_dcb.$3.toDouble())
      ];

      _transactionList.add(_newTransaction);
    });

    _transactionList.asMap().forEach((sl, row) {
      row.insert(0, IntCellValue(sl + 1));
      _sheet1.appendRow(row);
    });

    final _totalDebit = ledgerDetails.salePurchaseTotal ?? 0;
    final _totalCredit = (ledgerDetails.salePurchasePaid ?? 0) +
        (ledgerDetails.collectPaymentDue ?? 0);
    //----------------------------Ledger Calculation Part----------------------------//

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalDebitCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDebitCell.value = DoubleCellValue(_totalDebit.toDouble());

    final _totalCreditCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 8,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalCreditCell.value = DoubleCellValue(_totalCredit.toDouble());

    final _lastBalaceCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 9,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _lastBalaceCell.value = DoubleCellValue(
      (ledgerDetails.currentBalance ?? 0).toDouble(),
    );
    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Date
      1: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomDateTimeNumFormat(formatCode: 'DD/MM/yyyy'),
      ),

      // Transaction Mode
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Account Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Narration
      4: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Chq No.
      5: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Voucher
      6: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Debit
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Credit
      8: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Balance
      9: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    final _topNextCell = _sheet1.cell(CellIndex.indexByString('A10'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );
    _topNextCell.cellStyle = _cellStyle.copyWith(
      horizontalAlignVal: HorizontalAlign.Left,
      verticalAlignVal: VerticalAlign.Top,
      fontSizeVal: 12,
    );

    // Header Row
    _sheet1.row(10).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 11; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Ledger Details Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Ledger Details Report------------------------//

  //------------------------Due List Report------------------------//
  static FutureOr<String?> generateDueListReport(
    List<dlm.DueParty> dueList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("F6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nDue List Report',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Party Name",
      "Mobile Number",
      "Total",
      "Pay Amount",
      "Due Amount",
      // "Total Due"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Sale List
    dueList.asMap().entries.forEach((dueParty) {
      final _cells = <CellValue>[
        IntCellValue(dueParty.key + 1),
        TextCellValue(dueParty.value.name ?? 'N/A'),
        TextCellValue(dueParty.value.phone ?? 'N/A'),
        DoubleCellValue((dueParty.value.partyTotalTransaction ?? 0).toDouble()),
        DoubleCellValue((dueParty.value.partyTotalPaid ?? 0).toDouble()),
        DoubleCellValue((dueParty.value.partyTotalDue ?? 0).toDouble()),
        // DoubleCellValue((dueParty.value.partyTotalDue ?? 0).toDouble()),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 2,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalBillCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalBillCelll.value = FormulaCellValue(
      'SUM(D8:D${_sheet1.rows.length - 1})',
    );

    final _totalPaidCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCelll.value = FormulaCellValue(
      'SUM(E8:E${_sheet1.rows.length - 1})',
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Name
      1: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Mobile Number
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Total Amount
      3: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid Amount
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due Amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Total Due
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Due List Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Due List Report------------------------//

  //------------------------Due Collection Report------------------------//
  /*
  static FutureOr<String?> generateDueCollectionReport(
    List<dclm.TransactionInvoice> collectionList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("I6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nDue Collection Report\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Party Name",
      "Phone Number",
      "Total",
      "Paid",
      "Due",
      "Balance",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 6);

    int _startRow = 8;
    int end = 8;
    for (int i = 0; i < collectionList.length; i++) {
      final _transaction = collectionList[i];
      final _dueCollects = _transaction.dueCollects ?? [];

      final _date = (_transaction.dueCollects?.isNotEmpty == true)
          ? _transaction.saleDate
          : (_transaction.duePayments?.isNotEmpty == true)
              ? _transaction.purchaseDate
              : null;

      end = _startRow + _dueCollects.length + 2;
      // Merge S.L Field
      _sheet1.merge(
        CellIndex.indexByString("A$_startRow"),
        CellIndex.indexByString("A$end"),
        customValue: IntCellValue(i + 1),
      );

      // Merge Date Field
      _sheet1.merge(
        CellIndex.indexByString("B$_startRow"),
        CellIndex.indexByString("B$end"),
        customValue: _date == null
            ? TextCellValue('N/A')
            : TextCellValue(DateFormat('d MMM, yyyy').format(_date)),
      );

      // Insert Invoice Row
      final _invoice =
          _transaction.prefix != null && _transaction.invoice != null
              ? "${_transaction.prefix}${_transaction.prefix}"
              : "N/A";
      _sheet1
          .cell(
            CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: _startRow - 1),
          )
          .value = TextCellValue(_invoice);

      // Insert Party Name
      _sheet1
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 3,
              rowIndex: _startRow - 1,
            ),
          )
          .value = TextCellValue(_transaction.party?.name ?? 'N/A');

      // Insert Party Phone Number
      _sheet1
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 4,
              rowIndex: _startRow - 1,
            ),
          )
          .value = TextCellValue(_transaction.party?.phone ?? 'N/A');

      // Insert Invoice Total Amount
      _sheet1
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 5,
              rowIndex: _startRow - 1,
            ),
          )
          .value = DoubleCellValue((_transaction.grandTotal ?? 0).toDouble());

      // Insert Invoice Paid Amount
      _sheet1
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 6,
              rowIndex: _startRow - 1,
            ),
          )
          .value = DoubleCellValue((_transaction.paidAmount ?? 0).toDouble());

      // Insert Invoice Due Amount
      _sheet1
          .cell(
            CellIndex.indexByColumnRow(
              columnIndex: 6,
              rowIndex: _startRow - 1,
            ),
          )
          .value = DoubleCellValue((_transaction.dueAmount ?? 0).toDouble());

      // Merge Balance Field
      _sheet1.merge(
        CellIndex.indexByString("I$_startRow"),
        CellIndex.indexByString("I$end"),
        customValue: DoubleCellValue(
          (_transaction.payableDueAmount ?? 0).toDouble(),
        ),
      );

      // Inner Header
      final _innerHeaders = [" S.L ", " Date ", "PaymentSlip", "Amount"]
          .map((innerHeader) => TextCellValue(innerHeader))
          .toList();
      _sheet1.insertRowIterables(_innerHeaders, _startRow, startingColumn: 2);

      _startRow = end + 1;
    }

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 8,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(I8:I${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        verticalAlignVal: VerticalAlign.Center,
      ),

      // Date Field
      1: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        verticalAlignVal: VerticalAlign.Center,
        numberFormat: CustomDateTimeNumFormat(formatCode: 'DD/MM/yyyy'),
      ),

      // Invoice Field
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Party Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Phone Number
      4: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Total Amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid Amount
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due Amount
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Balance
      8: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        verticalAlignVal: VerticalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) => cell?.cellStyle = columnStyles[cell.columnIndex],
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Ledger List Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  */
  static FutureOr<String?> generateDueCollectionReport(
    List<dclm.TransactionInvoice> collectionList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("H6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nDue Collection Report\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Receipt",
      "Party Name",
      "Total",
      "Paid",
      "Due",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 6);

    List<List<CellValue>> _dueCollectionRows = [];
    collectionList.forEach((salePurchaseInvoice) {
      salePurchaseInvoice.dueCollects?.forEach((collection) {
        final _dateCell = TextCellValue(
          collection.collectDate == null
              ? 'N/A'
              : DateFormat("dd MMM yyyy").format(collection.collectDate!),
        );

        final _invoice = (salePurchaseInvoice.prefix == null &&
                salePurchaseInvoice.invoice == null)
            ? "N/A"
            : "${salePurchaseInvoice.prefix}${salePurchaseInvoice.invoice}";
        final _invoiceCell = TextCellValue(_invoice);

        final _receipt =
            (collection.prefix == null && collection.invoice == null)
                ? "N/A"
                : "${collection.prefix}${collection.invoice}";
        final _receiptCell = TextCellValue(_receipt);

        final _partyNameCell = TextCellValue(
          salePurchaseInvoice.party?.name ?? 'N/A',
        );
        final _totalAmountCell = DoubleCellValue(
          (salePurchaseInvoice.dueAmount ?? 0).toDouble(),
        );
        final _paidAmountCell = DoubleCellValue(
          (collection.amount ?? 0).toDouble(),
        );
        final _dueAmountCell = DoubleCellValue(
          (collection.remainingDueAmount ?? 0).toDouble(),
        );
        _dueCollectionRows.add([
          _dateCell,
          _invoiceCell,
          _receiptCell,
          _partyNameCell,
          _totalAmountCell,
          _paidAmountCell,
          _dueAmountCell,
        ]);
      });

      salePurchaseInvoice.duePayments?.forEach((collection) {
        final _dateCell = TextCellValue(
          collection.collectDate == null
              ? 'N/A'
              : DateFormat("dd MMM yyyy").format(collection.collectDate!),
        );

        final _invoice = (salePurchaseInvoice.prefix == null &&
                salePurchaseInvoice.invoice == null)
            ? "N/A"
            : "${salePurchaseInvoice.prefix}${salePurchaseInvoice.invoice}";
        final _invoiceCell = TextCellValue(_invoice);

        final _receipt =
            (collection.prefix == null && collection.invoice == null)
                ? "N/A"
                : "${collection.prefix}${collection.invoice}";
        final _receiptCell = TextCellValue(_receipt);

        final _partyNameCell = TextCellValue(
          salePurchaseInvoice.party?.name ?? 'N/A',
        );
        final _totalAmountCell = DoubleCellValue(
          (salePurchaseInvoice.dueAmount ?? 0).toDouble(),
        );
        final _paidAmountCell = DoubleCellValue(
          (collection.amount ?? 0).toDouble(),
        );
        final _dueAmountCell = DoubleCellValue(
          (collection.remainingDueAmount ?? 0).toDouble(),
        );
        _dueCollectionRows.add([
          _dateCell,
          _invoiceCell,
          _receiptCell,
          _partyNameCell,
          _totalAmountCell,
          _paidAmountCell,
          _dueAmountCell,
        ]);
      });
    });

    _dueCollectionRows.asMap().forEach((sl, row) {
      row.insert(0, IntCellValue(sl + 1));
      _sheet1.appendRow(row);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalBillCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalBillCell.value = FormulaCellValue(
      'SUM(F8:F${_sheet1.rows.length - 1})',
    );

    final _totalPaidCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalPaidCell.value = FormulaCellValue(
      'SUM(G8:G${_sheet1.rows.length - 1})',
    );

    final _totalDueCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCell.value = FormulaCellValue(
      'SUM(H8:H${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(
        verticalAlignVal: VerticalAlign.Center,
      ),

      // Date Field
      1: _cellStyle.copyWith(
        verticalAlignVal: VerticalAlign.Center,
        numberFormat: CustomDateTimeNumFormat(formatCode: 'DD/MM/yyyy'),
      ),

      // Invoice Field
      2: _cellStyle.copyWith(verticalAlignVal: VerticalAlign.Center),

      // Receipt Field
      3: _cellStyle.copyWith(verticalAlignVal: VerticalAlign.Center),

      // Party Name
      4: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Total Amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Paid Amount
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due Amount
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Balance
      8: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        verticalAlignVal: VerticalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(6).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 7; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) => cell?.cellStyle = columnStyles[cell.columnIndex],
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Ledger List Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Due Collection Report------------------------//

  //------------------------Party Statement Details Report------------------------//
  static FutureOr<String?> generatePartyStatementDetailsReport(
    psdm.Data statementDetails, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("H6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nParty Statement Reports\nCustomer Name: ${statementDetails.party?.name ?? "N/A"}\n${(fromDate == null && toDate == null) ? '' : "Duration: ${fromDate} to ${toDate}"}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Invoice",
      "Tnx Type",
      "Total",
      "Received",
      "Due",
      "Return Sales"
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 7);

    // Transaction List
    statementDetails.transactions?.asMap().entries.forEach((transaction) {
      final _dateCell = transaction.value.transactionableDate == null
          ? TextCellValue('N/A')
          : DateTimeCellValue.fromDateTime(
              transaction.value.transactionableDate!,
            );

      final _transactionAmount =
          switch (transaction.value.transactionableType?.trim().toLowerCase()) {
        "sale" ||
        "purchase" =>
          transaction.value.transactionable?.grandTotal ?? 0,
        "sale return" || "purchase return" => 0,
        "due collect" ||
        "due payment" =>
          transaction.value.transactionable?.dueAmount ?? 0,
        _ => 0,
      };

      final _receivedAmount =
          switch (transaction.value.transactionableType?.trim().toLowerCase()) {
        "sale" ||
        "purchase" =>
          transaction.value.transactionable?.paidAmount ?? 0,
        "sale return" || "purchase return" => 0,
        "due collect" ||
        "due payment" =>
          transaction.value.transactionable?.amount ?? 0,
        _ => 0,
      };

      final _dueAmount =
          switch (transaction.value.transactionableType?.trim().toLowerCase()) {
        "sale" ||
        "purchase" =>
          transaction.value.transactionable?.dueAmount ?? 0,
        "sale return" || "purchase return" => 0,
        "due collect" ||
        "due payment" =>
          transaction.value.transactionable?.remainingDueAmount ?? 0,
        _ => 0,
      };

      final _returnAmount =
          switch (transaction.value.transactionableType?.trim().toLowerCase()) {
        "sale return" ||
        "purchase return" =>
          transaction.value.transactionable?.grandTotal ?? 0,
        _ => 0,
      };

      final _cells = <CellValue>[
        IntCellValue(transaction.key + 1),
        _dateCell,
        TextCellValue(transaction.value.transactionable?.invoice ?? 'N/A'),
        TextCellValue(transaction.value.transactionableType ?? 'N/A'),
        DoubleCellValue(_transactionAmount.toDouble()),
        DoubleCellValue(_receivedAmount.toDouble()),
        DoubleCellValue(_dueAmount.toDouble()),
        DoubleCellValue(_returnAmount.toDouble()),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalAmountCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalAmountCell.value = DoubleCellValue(
      (statementDetails.salePurchaseTotal ?? 0).toDouble(),
    );

    final _totalReceivedCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 5,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalReceivedCell.value = DoubleCellValue(
      (statementDetails.receivedAmount ?? 0).toDouble(),
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 6,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = DoubleCellValue(
      (statementDetails.salePurchaseDue ?? 0).toDouble(),
    );

    final _totalReturnCell = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 7,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalReturnCell.value = DoubleCellValue(
      (statementDetails.salePurchaseReturn ?? 0).toDouble(),
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Transaction Date
      1: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomDateTimeNumFormat(formatCode: 'DD/MM/yyyy'),
      ),

      // Invoice Number
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Transaction Type
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Total Amount
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Received Amount
      5: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Due Amount
      6: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),

      // Return Amount
      7: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(7).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 8; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/${statementDetails.party?.name ?? "Party"} Statement Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Party Statement Details Report------------------------//

  //------------------------Expense Report------------------------//
  static FutureOr<String?> generateExpenseReport(
    List<elrm.Datum> expenseList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("E6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nExpense Report\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Name",
      "Category",
      "Amount",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 6);

    // Sale List
    expenseList.asMap().entries.forEach((expense) {
      final _cells = <CellValue>[
        IntCellValue(expense.key + 1),
        DateTimeCellValue.fromDateTime(expense.value.expenseDate!),
        TextCellValue(expense.value.sector ?? 'N/A'),
        TextCellValue(expense.value.incomeExpenseCategory?.name ?? 'N/A'),
        DoubleCellValue((expense.value.amount ?? 0).toDouble()),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(E8:E${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Date
      1: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomDateTimeNumFormat(formatCode: 'DD/MM/yyyy'),
      ),

      // Name
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Category Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Amount
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(6).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 7; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Expense Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Expense Report------------------------//

  //------------------------Income Report------------------------//
  static FutureOr<String?> generateIncomeReport(
    List<ilrm.Datum> incomeList, {
    String? fromDate,
    String? toDate,
  }) async {
    // Creating new excel and a sheet
    final _excel = Excel.createExcel();
    final _sheet1 = _excel['Sheet1'];

    // Company Info
    _sheet1.merge(
      CellIndex.indexByString("A1"),
      CellIndex.indexByString("E6"),
      customValue: TextCellValue(
        '${_userInfo?.business?.name ?? "N/A"}\nIncome Report\nDuration: ${fromDate ?? ''} to ${toDate ?? ''}',
      ),
    );

    // Inserting Table Header Row
    final _headerRow = [
      "S.L",
      "Date",
      "Name",
      "Category",
      "Amount",
    ].map((columnName) => TextCellValue(columnName)).toList();
    _sheet1.insertRowIterables(_headerRow, 6);

    // Sale List
    incomeList.asMap().entries.forEach((expense) {
      final _cells = <CellValue>[
        IntCellValue(expense.key + 1),
        DateTimeCellValue.fromDateTime(expense.value.incomeDate!),
        TextCellValue(expense.value.sector ?? 'N/A'),
        TextCellValue(expense.value.incomeExpenseCategory?.name ?? 'N/A'),
        DoubleCellValue((expense.value.amount ?? 0).toDouble()),
      ];
      _sheet1.appendRow(_cells);
    });

    // Bottom Row
    _sheet1.merge(
      CellIndex.indexByColumnRow(
        columnIndex: 0,
        rowIndex: _sheet1.rows.length + 1,
      ),
      CellIndex.indexByColumnRow(
        columnIndex: 3,
        rowIndex: _sheet1.rows.length + 1,
      ),
      customValue: TextCellValue('Total'),
    );

    final _totalDueCelll = _sheet1.cell(
      CellIndex.indexByColumnRow(
        columnIndex: 4,
        rowIndex: _sheet1.rows.length - 1,
      ),
    );
    _totalDueCelll.value = FormulaCellValue(
      'SUM(E8:E${_sheet1.rows.length - 1})',
    );

    //-------------Cell Styling-------------//
    final columnStyles = {
      // S.L
      0: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Date
      1: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomDateTimeNumFormat(formatCode: 'DD/MM/yyyy'),
      ),

      // Name
      2: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Category Name
      3: _cellStyle.copyWith(horizontalAlignVal: HorizontalAlign.Center),

      // Amount
      4: _cellStyle.copyWith(
        horizontalAlignVal: HorizontalAlign.Center,
        numberFormat: CustomNumericNumFormat(formatCode: '###,###0.00'),
      ),
    };

    final _topCell = _sheet1.cell(CellIndex.indexByString('A1'));
    _topCell.cellStyle = _cellStyle.copyWith(
      verticalAlignVal: VerticalAlign.Center,
      horizontalAlignVal: HorizontalAlign.Center,
      fontSizeVal: 16,
      boldVal: true,
    );

    // Header Row
    _sheet1.row(6).forEach(
          (cell) => cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(
            boldVal: true,
          ),
        );

    // Other Row
    for (var i = 7; i <= _sheet1.rows.length; i++) {
      _sheet1.row(i).forEach(
            (cell) =>
                cell?.cellStyle = columnStyles[cell.columnIndex]?.copyWith(),
          );
    }

    // Last Row (Total Value Row)
    _sheet1.row(_sheet1.rows.length + 1).forEach(
          (lastRow) => lastRow?.cellStyle = _cellStyle.copyWith(boldVal: true),
        );
    //-------------Cell Styling-------------//

    //------------------------Generating File & Return Path------------------------//
    final _dir = (await getDownloadDirectory())?.path;
    final _file = File(
      "$_dir/Income Report${fromDate?.split('/').join('-') ?? ''}${toDate?.split('/').join('-') ?? ''}.xlsx",
    );
    await _file.writeAsBytes(_excel.encode() ?? []);
    return _file.path;
    //------------------------Generating File & Return Path------------------------//
  }
  //------------------------Income Report------------------------//
}
