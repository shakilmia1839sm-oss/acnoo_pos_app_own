import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:loadmore/loadmore.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/empty_view.dart';
import '../../../../widgets/generate_excel_report.dart';
import '../../../../widgets/helper_widgets/loadmore_delegate.dart';
import '../../../quick_access/parties/party_details/widgets/transaction_info.dart';
import '../controllers/sales_report_controller.dart';

class SalesReportView extends StatelessWidget {
  const SalesReportView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SalesReportController>(
      init: SalesReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Sale Report'),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  InkWell(
                    onTap: () async {
                     var data = await GenerateExcelReport().generateSellReport(controller.salesList.value);
                     await Share.shareXFiles([XFile(data)],
                         text: 'Sale Report');
                    },
                    child: Container(
                      height: 30.h,
                      width: 30.h,
                      padding: REdgeInsets.all(5),
                      decoration: BoxDecoration(
                        // color: AcnooAppColors.kWhite.withOpacity(0.22),
                        border: Border.all(
                          color: AcnooAppColors.kWhite,
                          width: 1.2,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                          'assets/images/acnoo_assets/sheet_icon.png'),
                    ),
                  ),
                  RSizedBox.horizontal(16),
                  InkWell(
                    child: Container(
                      height: 30.h,
                      width: 30.h,
                      padding: REdgeInsets.all(5),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AcnooAppColors.kWhite,
                          width: 1.2,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                          'assets/images/acnoo_assets/pdf_icon.png'),
                    ),
                  ),
                  RSizedBox.horizontal(16),
                  InkWell(
                    child: Container(
                      height: 30.h,
                      width: 30.h,
                      padding: REdgeInsets.all(5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AcnooAppColors.kWhite,
                          width: 1.2,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                          'assets/images/acnoo_assets/printer_icon.png'),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              //Filters
              AcnooTopbarFilter(
                onSelectDate: (fromDate, toDate) {
                  controller.fromDate = fromDate;
                  controller.toDate = toDate;
                  controller.isLoading(true);
                  controller.loadMoreSale(loadNew: true).then(
                        (value) => controller.isLoading(false),
                      );
                },
              ),

              /* Padding(
                padding: REdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller.fromDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: 'From Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () async => await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then((selectedDate) {
                          if (selectedDate != null) {
                            controller.fromDate =
                                DateFormat("dd/MM/yyyy").format(selectedDate);
                            controller.fromDateController.text =
                                controller.fromDate ?? '';
                            controller.isLoading(true);
                            controller
                                .loadMoreSale(loadNew: true)
                                .then((value) => controller.isLoading(false));
                          }
                        }),
                      ),
                    ),
                    RSizedBox(width: 12),

                    //To Date Selector
                    Expanded(
                      child: TextFormField(
                        controller: controller.toDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: 'To Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () => showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then(
                          (selectedDate) {
                            if (selectedDate != null) {
                              controller.toDate =
                                  DateFormat("dd/MM/yyyy").format(selectedDate);
                              controller.toDateController.text =
                                  controller.toDate ?? '';
                              controller.isLoading(true);
                              controller
                                  .loadMoreSale(loadNew: true)
                                  .then((value) => controller.isLoading(false));
                            }
                          },
                        ),
                      ),
                    ),

                    /*
                  RSizedBox(width: 12),

                    //Frequency Selector
                  Expanded(
                    child: DropdownButton2(
                      underline: SizedBox(),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k03,
                      ),
                      dropdownStyleData: DropdownStyleData(width: 100),
                      customButton: InputDecorator(
                        decoration: InputDecoration(
                          label: Text(
                            'Daily',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 20.sp,
                              color: AcnooAppColors.k02,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(controller.selectedFilterByFrequency.value),
                            Icon(
                              UniconsLine.angle_down,
                              size: 16.spMax,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      items: controller.filterByFrequency
                          .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedFilterByFrequency.value = value!;
                        controller.update();
                      },
                    ),
                  ), */
                  ],
                ),
              ), */

              //Overview Card
              /*   Container(
                padding: REdgeInsets.symmetric(vertical: 12),
                color: AcnooAppColors.kbg3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          '\$${controller.salesList.fold<num>(0, (previousValue, element) => (previousValue) + (element.grandTotal ?? 0)).toStringAsFixed(2)}',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w600,
                            color: AcnooAppColors.k09,
                          ),
                        ),
                        RSizedBox.vertical(4),
                        Text(
                          'Total Sale',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 54.h,
                      width: 2.5,
                      margin: REdgeInsets.symmetric(horizontal: 20),
                      color: AcnooAppColors.kLine,
                    ),
                    Column(
                      children: [
                        Text(
                          '\$${controller.salesList.fold<num>(0, (previousValue, element) => (previousValue) + (element.dueAmount ?? 0)).toStringAsFixed(2)}',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w600,
                            color: AcnooAppColors.k05,
                          ),
                        ),
                        RSizedBox.vertical(4),
                        Text(
                          'Due Balance',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ), */

              //Search Field
              Padding(
                padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
                child: TextFormField(
                  controller: controller.searchController,
                  decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                    prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                    hintText: 'Search here...',
                    suffixIcon: InkResponse(
                      onTap: () => Get.bottomSheet(
                        SalesReportBottomSheet(controller: controller),
                        backgroundColor: AcnooAppColors.kWhite,
                        isScrollControlled: false,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(30),
                          ),
                        ),
                      ),
                      child: Container(
                        margin: REdgeInsets.all(4),
                        height: 44.h,
                        width: 44.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AcnooAppColors.kPrimary,
                        ),
                        child: Icon(
                          MdiIcons.tuneVariant,
                          color: AcnooAppColors.kWhite,
                          size: 24.sp,
                        ),
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    controller.handleFilter(searchString: value).then(
                          (value) => controller.update(),
                        );
                  },
                ),
              ),
            ],
          ),
          child: ObxValue(
            (isLoading) => isLoading.value
                ? Center(child: CircularProgressIndicator())
                : controller.salesList.isEmpty
                    ? AcnooEmptyScreen(yourMsg: 'No Date Found')
                    : LoadMore(
                        isFinish: controller.salesList.length >
                            (controller
                                    .salesRepo.salesList?.data?.sale?.total ??
                                0),
                        onLoadMore: () => controller.loadMoreSale(),
                        delegate: CustomLoadMoreDelegate(),
                        child: ListView.builder(
                          itemBuilder: (BuildContext context, int index) {
                            final salesData = controller.salesList[index];
                            return TransactionInfoWidget(
                              customerName: salesData.party?.name,
                              totalAmount: ((salesData.grandTotal ?? 0) +
                                      (salesData.interestAmount ?? 0))
                                  .toInt(),
                              paidAmount: salesData.paidAmount?.round(),
                              dueAmount: salesData.dueAmount?.round(),
                              transactionID: salesData.invoice,
                              dateTime:
                                  DateTime.tryParse(salesData.saleDate ?? ''),
                              status: (salesData.dueAmount ?? 0) <= 0
                                  ? "Paid"
                                  : "Due",
                            );
                          },
                          itemCount: controller.salesList.length,
                        ),
                      ),
            controller.isLoading,
          ),
        ),
      ),
    );
  }
}

class AcnooTopbarFilter extends StatefulWidget {
  const AcnooTopbarFilter({
    super.key,
    this.onSelectDate,
  });

  final void Function(String fromDate, String toDate)? onSelectDate;

  @override
  State<AcnooTopbarFilter> createState() => _AcnooTopbarFilterState();
}

class _AcnooTopbarFilterState extends State<AcnooTopbarFilter> {
  late String _fromDate;
  late String _toDate;

  late String? _selectedFilter;
  List<String> _filters = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
    "Custom",
  ];

  Future<void> selectDateRange(BuildContext context) async {
    var _selectedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2021),
      lastDate: DateTime(2100),
      builder: (BuildContext context, Widget? child) => Theme(
        data: ThemeData.light().copyWith(
          appBarTheme: AppBarTheme(color: AcnooAppColors.kPrimary),
        ),
        child: child!,
      ),
    );
    if (_selectedRange == null) return;
    _fromDate = DateFormat('dd/MM/yyyy').format(_selectedRange.start);
    _toDate = DateFormat('dd/MM/yyyy').format(_selectedRange.end);

    updateFilter(fromDate: _fromDate, toDate: _toDate);

    widget.onSelectDate?.call(_fromDate, _toDate);
    setState(() {});
  }

  void _setDateRange(DateTime start, DateTime end) {
    _fromDate = DateFormat('dd/MM/yyyy').format(start);
    _toDate = DateFormat('dd/MM/yyyy').format(end);

    widget.onSelectDate?.call(_fromDate, _toDate);
  }

  void selectFilter(String? value) async {
    {
      if (_selectedFilter == null) return;
      _selectedFilter = value;

      switch (_selectedFilter) {
        case 'Daily':
          _setDateRange(DateTime.now(), DateTime.now());
          break;

        case 'Weekly':
          _setDateRange(
              DateTime.now().subtract(Duration(days: 6)), DateTime.now());
          break;

        case 'Monthly':
          _setDateRange(DateTime(DateTime.now().year, DateTime.now().month, 1),
              DateTime.now());
          break;

        case 'Yearly':
          _setDateRange(DateTime(DateTime.now().year, DateTime.january, 1),
              DateTime.now());
          break;

        case 'Custom':
          await selectDateRange(context);
          break;

        default:
          _setDateRange(DateTime.now(), DateTime.now());
      }

      setState(() {});
    }
  }

  void updateFilter({
    required String fromDate,
    required String toDate,
  }) {
    var _parsedFromDate = DateTime.tryParse(fromDate);
    var _parsedToDate = DateTime.tryParse(toDate);

    if (_parsedFromDate == null || _parsedToDate == null) return;

    if (_parsedFromDate ==
            DateTime(DateTime.now().year, DateTime.now().month,
                DateTime.now().day) &&
        _parsedToDate == DateTime.now()) {
      _selectedFilter = _filters[0];
      setState(() {});
    } else if (DateTime(
                DateTime.now()
                    .subtract(
                      const Duration(days: 6),
                    )
                    .year,
                DateTime.now()
                    .subtract(
                      const Duration(days: 6),
                    )
                    .month,
                DateTime.now()
                    .subtract(
                      const Duration(days: 6),
                    )
                    .day) ==
            _parsedFromDate &&
        _parsedToDate ==
            DateTime(DateTime.now().year, DateTime.now().month,
                DateTime.now().day)) {
      _selectedFilter = _filters[1];
    }
  }

  @override
  void initState() {
    _fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _selectedFilter = _filters.first;
    widget.onSelectDate?.call(_fromDate, _toDate);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                IconlyLight.calendar,
                color: AcnooAppColors.kPrimary,
              ),
              const Gap(8),

              // FromDate ToDate
              Text.rich(
                TextSpan(
                  text: _fromDate,
                  children: [
                    TextSpan(
                      text: '  To  ',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: _toDate,
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => selectDateRange(context),
                    )
                  ],
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => selectDateRange(context),
                ),
              )
            ],
          ),

          // Frequency filter
          DropdownButton2(
            underline: SizedBox(),
            style: AcnooDropdownStyle.textStyle,
            iconStyleData: AcnooDropdownStyle.iconStyle,
            value: _selectedFilter,
            items: _filters
                .map((filter) => DropdownMenuItem(
                      child: Text(filter),
                      value: filter,
                    ))
                .toList(),
            onChanged: selectFilter,
          ),
        ],
      ),
    );
  }
}

class SalesReportBottomSheet extends StatelessWidget {
  const SalesReportBottomSheet({super.key, required this.controller});

  final SalesReportController controller;

  @override
  Widget build(BuildContext context) {
    String? _tempFilter;
    List<String> status = [
      "All",
      "Due",
      "Paid",
      "Advanced",
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        //Heading
        Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () => Get.close(1),
                child: Icon(Icons.close, size: 24.sp),
              )
            ],
          ),
        ),
        Padding(
          padding: REdgeInsets.all(24),
          child: Column(
            children: [
              DropdownButtonFormField2<String>(
                dropdownStyleData: DropdownStyleData(width: 366.w),
                decoration: InputDecoration(
                  labelText: 'Status*',
                  hintText: 'Select one Ex: paid, unpaid, return',
                ),
                items: status
                    .map(
                      (element) => DropdownMenuItem(
                        child: Text(element),
                        value: element,
                      ),
                    )
                    .toList(),
                value: controller.selectedFilter,
                onChanged: (value) => switch (value) {
                  "All" => _tempFilter = null,
                  _ => _tempFilter = value,
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: REdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Get.close(1),
                  style: AcnooButtonStyle.kSecondaryButton.copyWith(
                    foregroundColor:
                        MaterialStateProperty.all(AcnooAppColors.k06),
                    backgroundColor: MaterialStateProperty.all(
                      AcnooAppColors.k06.withOpacity(0.1),
                    ),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        side: BorderSide(
                          color: AcnooAppColors.k06,
                          width: 1.25,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  child: Text('Cancel'),
                ),
              ),
              RSizedBox(width: 18),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    controller.selectedFilter = _tempFilter;
                    Get.close(1);
                    controller.loadMoreSale(loadNew: true).then(
                          (value) => controller.update(),
                        );
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Apply'),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
