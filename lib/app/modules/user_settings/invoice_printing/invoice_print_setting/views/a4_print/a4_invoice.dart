part of '../invoice_print_setting_view.dart';

class AcnooA4PrintPreview extends StatelessWidget {
  const AcnooA4PrintPreview({
    super.key,
    required this.controller,
  });
  final InvoicePrintSettingController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Company Header
              __A4CompanyHeader(
                companyLogo: (controller.userInfo?.image
                            ?.split('storage/')
                            .join('')
                            .isNotEmpty ??
                        false)
                    ? NetworkImage(
                        controller.apiConf.imageBaseUrl +
                            controller.userInfo!.business!.image!,
                      )
                    : null,
                companyName: controller.userInfo?.business?.name,
                companyMobile: controller.userInfo?.phone,
                companyEmail: controller.userInfo?.email,
                companyAddress: controller.userInfo?.business?.businessAddress,
                showCompanyLogo:
                    controller.drawerSettings["company_info"]!["logo"]!,
                showCompanyMobile:
                    controller.drawerSettings["company_info"]!["mobile"]!,
                showCompanyEmail:
                    controller.drawerSettings["company_info"]!["email"]!,
                showCompanyAddress:
                    controller.drawerSettings["company_info"]!["address"]! &&
                        controller.userInfo?.business?.businessAddress != null,
              ),

              // Invoice Header
              __A4InvoiceHeader(
                customerName: controller.saleInvoice?.party?.name ??
                    controller.purchaseInvoice?.party?.name ??
                    (controller.dueInvoice?.purchase?.party?.name ??
                        controller.dueInvoice?.sale?.party?.name),
                customerMobile: controller.saleInvoice?.party?.phone ??
                    controller.purchaseInvoice?.party?.phone ??
                    (controller.dueInvoice?.purchase?.party?.phone ??
                        controller.dueInvoice?.sale?.party?.phone),
                customerAddress: controller.saleInvoice?.party?.address ??
                    controller.purchaseInvoice?.party?.address ??
                    (controller.dueInvoice?.purchase?.party?.address ??
                        controller.dueInvoice?.sale?.party?.address),
                invoiceDueDate: DateFormat('dd/MM/yyyy').format(
                  controller.purchaseInvoice?.dueDate ??
                      controller.saleInvoice?.dueInstallmentDate ??
                      DateTime.now(),
                ),
                // invoiceNumber: controller.saleInvoice?.invoice ??
                //     (controller.purchaseInvoice?.prefix +
                //         controller.purchaseInvoice?.invoice) ??
                //     controller.dueInvoice?.invoice,
                invoiceNumber: _generateInvoice(
                  controller.purchaseInvoice?.prefix,
                  controller.purchaseInvoice?.prefix,
                ),
                invoiceDate: DateFormat('dd/MM/yyyy').format(
                  controller.purchaseInvoice?.purchaseDate ??
                      controller.saleInvoice?.saleDate ??
                      DateTime.now(),
                ),
                paymentType: switch (controller.saleInvoice?.paymentTypeId ??
                    controller.purchaseInvoice?.paymentTypeId) {
                  1 => "Cash",
                  2 => "Bank",
                  3 => "Cheque",
                  4 => "Mobile Banking",
                  5 => "Loan",
                  _ => "Cash"
                },
                salesBy: controller.userInfo?.name,
              ),
              Gap(_size.width * (0.016 * 4)),

              // Invoice Items & Amount Calculations
              switch (controller.invoiceType) {
                AcnooInvoiceType.DUE => _DueInvoice(
                    controller: controller,
                    descriptions: [controller.dueInvoice?.note ?? ''],
                    note: controller.dueInvoice?.note,
                    amounts: [
                      num.tryParse(controller.dueInvoice?.amount ?? '') ?? 0
                    ],
                  ),
                AcnooInvoiceType.SALE ||
                AcnooInvoiceType.PURCHASE =>
                  __A4ItemsWrapperWithCredit(
                    controller: controller,
                  ),
              },
              Gap(_size.width * (0.024 * 4)),

              // Invoice Printing Options
              // __A4PrintingOption(),
            ],
          ),
        );
      },
    );
  }

  String? _generateInvoice(String? prefix, String? invoice) {
    if (prefix == null) return invoice;
    if (invoice == null) return prefix;

    return prefix + invoice;
  }
}

class __A4CompanyHeader extends StatelessWidget {
  const __A4CompanyHeader({
    super.key,
    this.companyLogo,
    this.companyName,
    this.companyMobile,
    this.companyEmail,
    this.companyAddress,

    // Visibility Props
    this.showCompanyLogo = true,
    this.showCompanyName = true,
    this.showCompanyMobile = true,
    this.showCompanyEmail = true,
    this.showCompanyAddress = true,
  });

  final ImageProvider<Object>? companyLogo;
  final String? companyName;
  final String? companyMobile;
  final String? companyEmail;
  final String? companyAddress;

  // Visibility Props
  final bool showCompanyLogo;
  final bool showCompanyName;
  final bool showCompanyMobile;
  final bool showCompanyEmail;
  final bool showCompanyAddress;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company Logo
            Visibility(
              visible: showCompanyLogo,
              child: Container(
                height: _size.width * 0.176,
                width: _size.width * 0.176,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AcnooAppColors.kPrimary,
                    width: 2,
                  ),
                  shape: BoxShape.circle,
                  image: companyLogo != null
                      ? DecorationImage(image: companyLogo!)
                      : null,
                  color: companyLogo != null ? null : AcnooAppColors.kStarColor,
                ),
              ).marginOnly(right: _size.width * (0.062 * 3)),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Company Name
                  Visibility(
                    visible: showCompanyName,
                    child: Text(
                      companyName ?? 'Store Name',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            height: 14.52 / 16,
                          ),
                    ).marginOnly(bottom: _size.width * (0.004 * 4)),
                  ),

                  //Company Mobile & Email
                  Visibility(
                    visible: showCompanyMobile || showCompanyEmail,
                    child: Text.rich(
                      TextSpan(
                        children: [
                          if (showCompanyMobile) ...[
                            TextSpan(
                              text: 'Mobile: ',
                              children: [
                                TextSpan(
                                  text: companyMobile ?? 'N/A',
                                ),
                              ],
                            ),
                          ],
                          if (showCompanyMobile && showCompanyEmail) ...[
                            TextSpan(text: ' , ')
                          ],
                          if (showCompanyEmail) ...[
                            TextSpan(
                              text: 'Email: ',
                              children: [
                                TextSpan(
                                    text: companyEmail ?? 'N/A',
                                    semanticsLabel: 'asdasd'),
                              ],
                            ),
                          ],
                        ],
                      ),
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 14,
                            height: 1.2,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                    ).marginOnly(bottom: _size.width * (0.004 * 2)),
                  ),

                  //Company Address
                  Visibility(
                    visible: showCompanyAddress,
                    child: Text(
                      'Address : ${companyAddress ?? 'N/A'}',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 14,
                            height: 1.2,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                    ).marginOnly(bottom: _size.width * 0.016),
                  ),
                ],
              ),
            )
          ],
        );
      },
    );
  }
}

class __A4InvoiceHeader extends StatelessWidget {
  const __A4InvoiceHeader({
    super.key,
    // Customer Info
    this.customerName,
    this.customerMobile,
    this.customerAddress,
    this.remarks,

    // Invoice Info
    this.invoiceNumber,
    this.invoiceDate,
    this.invoiceDueDate,
    this.paymentType,
    this.salesBy,
  });
  // Customer Info
  final String? customerName;
  final String? customerMobile;
  final String? customerAddress;
  final String? remarks;

  // Invoice Info
  final String? invoiceNumber;
  final String? invoiceDate;
  final String? invoiceDueDate;
  final String? paymentType;
  final String? salesBy;

  @override
  Widget build(BuildContext context) {
    print(customerAddress);
    final Map<String, dynamic> _invoiceCustomer = {
      "Customer": customerName,
      "Mobile ": customerMobile,
      "Address": customerAddress,
      "Remarks": remarks,
    };

    final Map<String, dynamic> _invoiceInfo = {
      "Invoice No": invoiceNumber,
      "Date": invoiceDate,
      "Bill Type": paymentType,
      "Sold By": salesBy,
      "Sale By": salesBy,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;
        return Column(
          children: [
            // Invoice Flag
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: _size.width * 0.032,
                vertical: _size.width * 0.016,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AcnooAppColors.kParagraphColor,
                ),
                borderRadius: BorderRadius.circular(_size.width / 2),
              ),
              child: Text(
                'Invoice/Bill',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ).marginSymmetric(vertical: _size.width * (0.020 * 2)),

            // Invoice Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: _invoiceCustomer.entries
                        .map(
                          (customer) => __infoRow(
                            context,
                            key: customer.key,
                            value: customer.value ?? 'N/A',
                          ),
                        )
                        .toList(),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: _invoiceInfo.entries
                        .map(
                          (customer) => __infoRow(
                            context,
                            key: customer.key,
                            value: customer.value ?? 'N/A',
                            mainAxisAlignment: MainAxisAlignment.end,
                            textAlign: TextAlign.end,
                          ),
                        )
                        .toList(),
                  ),
                )
              ],
            )
          ],
        );
      },
    );
  }

  Widget __infoRow(
    BuildContext context, {
    required String key,
    required String value,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    TextAlign? textAlign,
  }) {
    final TextStyle? _labelStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              height: 1.5,
              fontWeight: FontWeight.w500,
            );

    final TextStyle? _valueStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              height: 1.5,
              color: AcnooAppColors.kParagraphColor,
            );

    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: mainAxisAlignment,
          children: [
            Expanded(
              child: Text(
                "${key} : ",
                style: _labelStyle,
                textAlign: textAlign,
              ),
            ),
            SizedBox(
              width: _size.width * 0.50,
              child: Text(
                value,
                style: _valueStyle,
                textAlign: textAlign,
              ),
            )
          ],
        );
      },
    );
  }
}

class __A4ItemsWrapperWithCredit extends StatelessWidget {
  const __A4ItemsWrapperWithCredit({
    super.key,
    required this.controller,
  });
  final InvoicePrintSettingController controller;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;

        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            border: Border.all(),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            children: [
              __A4InvoiceItems(
                itemNames: controller.saleInvoice?.saleDetails
                        ?.map((sale) => sale.productStock?.product?.name)
                        .toList() ??
                    controller.purchaseInvoice?.purchaseDetails
                        ?.map(
                            (purchase) => purchase.productStock?.product?.name)
                        .toList() ??
                    [],

                warrenties: controller.saleInvoice?.saleDetails
                        ?.map((sale) => sale.warranty)
                        .toList() ??
                    controller.purchaseInvoice?.purchaseDetails
                        ?.map(
                            (purchase) => purchase.productStock?.product?.name)
                        .toList() ??
                    [],
                itemPrices: controller.saleInvoice?.saleDetails
                        ?.map((sale) => sale.salePrice ?? 0)
                        .toList() ??
                    controller.purchaseInvoice?.purchaseDetails
                        ?.map((purchase) => purchase.purchasePrice ?? 0)
                        .toList() ??
                    [],
                itemQuantities: controller.saleInvoice?.saleDetails
                        ?.map((sale) => sale.quantity ?? 0)
                        .toList() ??
                    controller.purchaseInvoice?.purchaseDetails
                        ?.map((purchase) => purchase.quantity ?? 0)
                        .toList() ??
                    [],
                itemSubtotals: controller.saleInvoice?.saleDetails
                        ?.map((sale) => sale.totalPrice ?? 0)
                        .toList() ??
                    controller.purchaseInvoice?.purchaseDetails
                        ?.map((purchase) => purchase.totalPrice ?? 0)
                        .toList() ??
                    [],
                invoiceSubtotal: controller.saleInvoice?.totalAmount ??
                    controller.purchaseInvoice?.totalAmount ??
                    0,
                invoiceDiscount: controller.saleInvoice?.discount ??
                    controller.purchaseInvoice?.discount ??
                    0,
                invoiceVAT: controller.saleInvoice?.vatAmount ??
                    controller.purchaseInvoice?.vat ??
                    0,
                // TODO: Fix Service Charge For Purchase Later
                invoiceServiceCharge:
                    controller.saleInvoice?.serviceCharge ?? 0,
                invoiceGrandTotal: controller.saleInvoice?.grandTotal ??
                    controller.purchaseInvoice?.grandTotal ??
                    0,
                invoicePaid: controller.saleInvoice?.paidAmount ??
                    controller.purchaseInvoice?.paidAmount ??
                    0,

                // TODO: Fix Previous Due For Purchase Later
                previousDue: controller.saleInvoice?.previousDue ?? 0,
                invoiceDue: controller.saleInvoice?.dueAmount ??
                    controller.purchaseInvoice?.dueAmount ??
                    0,
              ),
              Gap(_size.width * 0.096),

              // Copyright & Message
              __THCopyrightMessage(
                transactionTime: controller.saleInvoice?.saleDate ??
                    controller.purchaseInvoice?.purchaseDate ??
                    controller.dueInvoice?.collectDate ??
                    DateTime.now(),
                qrString: controller.qrString,
              ).marginOnly(
                left: _size.width * 0.024,
                right: _size.width * 0.024,
                bottom: _size.width * 0.024,
              ),
            ],
          ),
        );
      },
    );
  }
}

class __A4InvoiceItems extends StatelessWidget {
  const __A4InvoiceItems({
    required this.itemNames,
    required this.itemQuantities,
    required this.itemPrices,
    required this.itemSubtotals,
    required this.warrenties,
    this.invoiceSubtotal = 0,
    this.invoiceDiscount = 0,
    this.invoiceVAT = 0,
    this.invoiceServiceCharge = 0,
    this.invoiceGrandTotal = 0,
    this.invoicePaid = 0,
    this.previousDue = 0,
    this.invoiceDue = 0,
  });

  final List<String?> itemNames;
  final List<String?> warrenties;
  final List<int> itemQuantities;
  final List<num> itemPrices;
  final List<num> itemSubtotals;

  final num invoiceSubtotal;
  final num invoiceDiscount;
  final num invoiceVAT;
  final num invoiceServiceCharge;
  final num invoiceGrandTotal;
  final num invoicePaid;
  final num previousDue;
  final num invoiceDue;

  @override
  Widget build(BuildContext context) {
    final _columLabelStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 12,
        );

    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Items
            __A4CustomTable(
              tableData: [
                // Serial No.
                __CustomTableData(
                  label: Text(
                    'S.L',
                    style: _columLabelStyle,
                  ),
                  columnData: List.generate(
                    itemNames.length,
                    (index) => Text('${index + 1}'),
                  ),
                  columnFlex: 1,
                ),

                // Product Descriptions
                __CustomTableData(
                  label: Text(
                    'Product Description',
                    overflow: TextOverflow.ellipsis,
                    style: _columLabelStyle,
                  ),
                  columnData: List.generate(
                    itemNames.length,
                    (index) => Text(itemNames[index] ?? 'N/A'),
                  ),
                  columnFlex: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                ),

                // Warrenties
                __CustomTableData(
                  label: Text(
                    'Warranty',
                    style: _columLabelStyle,
                  ),
                  columnData: List.generate(
                    warrenties.length,
                    (index) => Text(warrenties[index] ?? 'N/A'),
                  ),
                  columnFlex: 4,
                ),

                // Quantities
                __CustomTableData(
                  label: Text(
                    'QTY',
                    style: _columLabelStyle,
                  ),
                  columnData: List.generate(
                    itemQuantities.length,
                    (index) => Text(itemQuantities[index].toString()),
                  ),
                  columnFlex: 3,
                ),

                // Unit Prices
                __CustomTableData(
                  label: Text(
                    'Unit Price',
                    overflow: TextOverflow.ellipsis,
                    style: _columLabelStyle,
                  ),
                  columnData: List.generate(
                    itemPrices.length,
                    (index) => Text(itemPrices[index].toString()),
                  ),
                  columnFlex: 4,
                ),

                // Subtotal Amounts
                __CustomTableData(
                  label: Text('Amount', style: _columLabelStyle),
                  columnData: List.generate(
                    itemSubtotals.length,
                    (index) => Text(itemSubtotals[index].toString()),
                  ),
                  columnFlex: 4,
                  crossAxisAlignment: CrossAxisAlignment.end,
                ),
              ],
            ),

            // Calculations
            Flexible(
              child: Row(
                children: [
                  // Grand total in words
                  Expanded(
                    flex: 3,
                    child: Text(
                      'Amount in words:\n${amountToWords(invoiceGrandTotal.toInt()).toTitleCase}',
                    ).marginOnly(left: 12),
                  ),
                  Gap(_size.width * (0.016 * 2)),

                  // Amount Details
                  Expanded(
                    flex: 5,
                    child: Column(
                      children: [
                        // Invoice Subtotal Amount
                        __infoRow(
                          context,
                          key: 'Sub-Total',
                          value: invoiceSubtotal.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),

                        // Invoice Discount Amount
                        __infoRow(
                          context,
                          key: 'Discount',
                          value: invoiceDiscount.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),

                        // Invoice VAT Amount
                        __infoRow(
                          context,
                          key: 'Added VAT',
                          value: invoiceVAT.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),

                        // Invoice Service Charge
                        __infoRow(
                          context,
                          key: 'Add Service Charges',
                          value: invoiceServiceCharge.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),

                        // Divider
                        Divider(
                          thickness: 1,
                          color: AcnooAppColors.kParagraphColor,
                        ),

                        // Grand Total Amount
                        __infoRow(
                          context,
                          key: 'Total Amount',
                          value: invoiceGrandTotal.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),

                        // Paid Amount
                        __infoRow(
                          context,
                          key: 'Paid Amount',
                          value: invoicePaid.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),

                        // Previous Due
                        __infoRow(
                          context,
                          key: 'Previous Due',
                          value: previousDue.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),

                        // Divider
                        Divider(
                          thickness: 1,
                          color: AcnooAppColors.kParagraphColor,
                        ),

                        // Current Due Amount
                        __infoRow(
                          context,
                          key: 'Current Due Amount',
                          value: invoiceDue.addCommaSeparator,
                          textAlign: TextAlign.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget __infoRow(
    BuildContext context, {
    required String key,
    required String value,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    TextAlign? textAlign,
  }) {
    final TextStyle? _labelStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              height: 1.5,
              fontWeight: FontWeight.w500,
            );

    final TextStyle? _valueStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              height: 1.5,
              color: AcnooAppColors.kParagraphColor,
            );

    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: mainAxisAlignment,
          children: [
            Flexible(
              child: Text(
                "${key} : ",
                style: _labelStyle,
                textAlign: textAlign,
              ),
            ),
            SizedBox(
              width: _size.width * 0.50,
              child: Text(
                value,
                style: _valueStyle,
                textAlign: textAlign,
              ),
            )
          ],
        );
      },
    );
  }
}

class __A4PrintingOption extends StatelessWidget {
  const __A4PrintingOption({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;

        return Column(
          children: [
            Text(
              'Update Your Invoice',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
            ).marginOnly(bottom: _size.width * (0.016 * 2)),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Printer',
                    ),
                    items: [],
                  ),
                ),
                Gap(_size.width * (0.016 * 2)),
                Expanded(
                  child: DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Copies',
                    ),
                    items: [],
                  ),
                ),
              ],
            ).marginOnly(bottom: _size.width * (0.016 * 2)),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Paper Size',
                    ),
                    items: [],
                  ),
                ),
                Gap(_size.width * (0.016 * 2)),
                Expanded(
                  child: DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Color',
                    ),
                    items: [],
                  ),
                ),
              ],
            ).marginOnly(bottom: _size.width * (0.016 * 2)),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Print type',
                    ),
                    items: [],
                  ),
                ),
                Gap(_size.width * (0.016 * 2)),
                Expanded(
                  child: DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Pages',
                    ),
                    items: [],
                  ),
                ),
              ],
            ).marginOnly(bottom: _size.width * (0.016 * 2))
          ],
        );
      },
    );
  }
}
