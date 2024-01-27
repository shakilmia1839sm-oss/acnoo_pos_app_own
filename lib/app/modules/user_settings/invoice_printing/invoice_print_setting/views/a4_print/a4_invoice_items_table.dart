part of '../invoice_print_setting_view.dart';

class __A4CustomTable extends StatelessWidget {
  const __A4CustomTable({
    super.key,
    required this.tableData,
  });

  final List<__CustomTableData> tableData;

  @override
  Widget build(BuildContext context) {
    bool _moreThan10 = tableData[0].columnData.length >= 10;

    return SingleChildScrollView(
      scrollDirection: _moreThan10 ? Axis.horizontal : Axis.vertical,
      physics: _moreThan10 ? null : const NeverScrollableScrollPhysics(),
      child: DataTable(
        border: TableBorder(
          bottom: BorderSide(),
          horizontalInside: BorderSide(),
          verticalInside: BorderSide(),
        ),
        columnSpacing: 10,
        horizontalMargin: 10,
        headingRowHeight: 32,
        columns: [
          ...tableData.map(
            (column) => DataColumn(
              label: Flexible(
                flex: column.columnFlex,
                child: column.label,
              ),
            ),
          )
        ],
        rows: List.generate(
          tableData[0].columnData.length,
          (dataIndex) => DataRow(
            cells: [
              ...tableData.map(
                (column) => DataCell(
                  column.columnData[dataIndex],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class __CustomTableData {
  final Text label;
  final List<Text> columnData;
  final int columnFlex;

  final CrossAxisAlignment crossAxisAlignment;
  const __CustomTableData({
    required this.label,
    required this.columnData,
    this.columnFlex = 1,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });
}
