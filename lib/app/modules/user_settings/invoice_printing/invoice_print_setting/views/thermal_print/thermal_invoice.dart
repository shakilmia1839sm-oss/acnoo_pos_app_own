part of '../invoice_print_setting_view.dart';

class AcnooThermalPrintPreview extends StatelessWidget {
  const AcnooThermalPrintPreview({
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
            children: [
              // Company Header
              Align(
                child: __THCompanyHeader(
                  companyLogo: (controller.userInfo?.business?.image != null)
                      ? NetworkImage(
                          controller.apiConf.imageBaseUrl +
                              controller.userInfo!.business!.image!,
                        )
                      : null,
                  companyName: controller.userInfo?.business?.name,
                  companyMobile: controller.userInfo?.phone,
                  companyEmail: controller.userInfo?.email,
                  companyAddress:
                      controller.userInfo?.business?.businessAddress,
                  showCompanyLogo:
                      controller.drawerSettings["company_info"]!["logo"]!,
                  showCompanyMobile:
                      controller.drawerSettings["company_info"]!["mobile"]!,
                  showCompanyEmail:
                      controller.drawerSettings["company_info"]!["email"]!,
                  showCompanyAddress: controller
                          .drawerSettings["company_info"]!["address"]! &&
                      controller.userInfo?.business?.businessAddress != null,
                ),
              ),

              // Invoice Header
              __THInvoiceHeader(
                customerName: _getInvoiceInfo()['customerName'],
                customerMobile: _getInvoiceInfo()['customerMobile'],
                invoiceNumber: _getInvoiceInfo()['invoiceNumber'],
                invoiceDate: _getInvoiceInfo()['invoiceDate'],
                paymentType: _getInvoiceInfo()['paymentType'],
                salesBy: _getInvoiceInfo()['salesBy'],
                invoiceType: controller.invoiceType,
                fromWarehouse: controller.stockTransferInvoice == null
                    ? null
                    : {
                        "Name": controller
                                .stockTransferInvoice?.fromWarehouse?.name ??
                            "In-House",
                        "Mobile": controller
                            .stockTransferInvoice?.fromWarehouse?.phone,
                        "Address": controller
                            .stockTransferInvoice?.fromWarehouse?.address,
                      },
                toWarehouse: controller.stockTransferInvoice == null
                    ? null
                    : {
                        "Name": controller
                                .stockTransferInvoice?.toWarehouse?.name ??
                            'In-House',
                        "Mobile":
                            controller.stockTransferInvoice?.toWarehouse?.phone,
                        "Address": controller
                            .stockTransferInvoice?.toWarehouse?.address,
                      },
              ),

              // Invoice Items & Amount Calculations
              switch (controller.invoiceType) {
                AcnooInvoiceType.DUE => _DueInvoice(
                    controller: controller,
                    descriptions: imh.getCollectedFrom(
                      controller.multiDueInvoice,
                    ),
                    note: controller.dueInvoice?.note,
                    amounts: controller.multiDueInvoice
                            ?.map((e) => e?.amount ?? 0)
                            .toList() ??
                        [],
                  ),
                AcnooInvoiceType.SALE ||
                AcnooInvoiceType.PURCHASE ||
                AcnooInvoiceType.SALERETURN ||
                AcnooInvoiceType.PURCHASERETURN ||
                AcnooInvoiceType.STOCKTRANSFER =>
                  __THInvoiceItems(
                    invoiceType: controller.invoiceType,
                    itemNames: _getItemInfo().$1,
                    itemQuantities: _getItemInfo().$2,
                    itemPrices: _getItemInfo().$3,
                    itemSubtotals: _getItemInfo().$4,
                    invoiceSubtotal: controller.saleInvoice?.totalAmount ??
                        controller.purchaseInvoice?.totalAmount ??
                        controller.saleReturnInvoice?.totalAmount ??
                        controller.purchaseReturnInvoice?.totalAmount ??
                        0,
                    invoiceDiscount: controller.saleInvoice?.discount ??
                        controller.purchaseInvoice?.discount ??
                        controller.saleReturnInvoice?.discount ??
                        controller.purchaseReturnInvoice?.discount ??
                        0,
                    invoiceVAT: controller.saleInvoice?.vatAmount ??
                        controller.purchaseInvoice?.vat ??
                        0,
                    invoiceServiceCharge:
                        controller.saleInvoice?.serviceCharge ??
                            controller.purchaseInvoice?.serviceCharge ??
                            0,
                    invoiceGrandTotal: controller.saleInvoice?.grandTotal ??
                        controller.purchaseInvoice?.grandTotal ??
                        0,
                    invoicePaid: controller.saleInvoice?.paidAmount ??
                        controller.purchaseInvoice?.paidAmount ??
                        0,
                    previousDue: controller.saleInvoice?.previousDue ??
                        controller.purchaseInvoice?.previousDueAmount ??
                        0,
                    invoiceDue: controller.saleInvoice?.dueAmount ??
                        controller.purchaseInvoice?.dueAmount ??
                        controller.saleReturnInvoice?.paidDue ??
                        controller.purchaseReturnInvoice?.paidDue ??
                        0,
                    totalStockTransferQty:
                        controller.stockTransferInvoice?.quantity ?? 0,
                    totalStockTransferValue:
                        controller.stockTransferInvoice?.amount ?? 0,
                  ),
              },

              Gap(_size.width * 0.096),

              // Copyright & Message
              __THCopyrightMessage(
                transactionTime: controller.saleInvoice?.saleDate ??
                    controller.purchaseInvoice?.purchaseDate ??
                    controller.dueInvoice?.collectDate ??
                    DateTime.now(),
                qrString: controller.qrString,
                controller: controller,
                showSignature: false,
              ),
            ],
          ),
        );
      },
    );
  }

  Map<String, dynamic> _getInvoiceInfo() {
    Map<String, dynamic> _info = {
      'customerName': 'N/A',
      'customerMobile': 'N/A',
      'invoiceNumber': 'N/A',
      'invoiceDate': 'N/A',
      'paymentType': 'N/A',
      'salesBy': 'N/A',
    };

    final _customerName = switch (controller.invoiceType) {
      AcnooInvoiceType.SALE => controller.saleInvoice?.party?.name ?? 'N/A',
      AcnooInvoiceType.SALERETURN =>
        controller.saleReturnInvoice?.party?.name ?? 'N/A',
      AcnooInvoiceType.PURCHASE =>
        controller.purchaseInvoice?.party?.name ?? 'N/A',
      AcnooInvoiceType.PURCHASERETURN =>
        controller.purchaseReturnInvoice?.party?.name ?? 'N/A',
      AcnooInvoiceType.DUE =>
        controller.multiDueInvoice?.firstOrNull?.party?.name,
      _ => 'N/A',
    };
    _info['customerName'] = _customerName;

    final _customerMobile = switch (controller.invoiceType) {
      AcnooInvoiceType.SALE => controller.saleInvoice?.party?.phone ?? 'N/A',
      AcnooInvoiceType.SALERETURN =>
        controller.saleReturnInvoice?.party?.phone ?? 'N/A',
      AcnooInvoiceType.PURCHASE =>
        controller.purchaseInvoice?.party?.phone ?? 'N/A',
      AcnooInvoiceType.PURCHASERETURN =>
        controller.purchaseReturnInvoice?.party?.phone ?? 'N/A',
      AcnooInvoiceType.DUE =>
        controller.multiDueInvoice?.firstOrNull?.party?.phone,
      _ => 'N/A',
    };
    _info['customerMobile'] = _customerMobile;

    final _invocieNumber = switch (controller.invoiceType) {
      AcnooInvoiceType.SALE => _getInvoice(
          controller.saleInvoice?.prefix,
          controller.saleInvoice?.invoice,
        ),
      AcnooInvoiceType.SALERETURN => _getInvoice(
          controller.saleReturnInvoice?.prefix,
          controller.saleReturnInvoice?.invoice,
        ),
      AcnooInvoiceType.PURCHASE => _getInvoice(
          controller.purchaseInvoice?.prefix,
          controller.purchaseInvoice?.invoice,
        ),
      AcnooInvoiceType.PURCHASERETURN => _getInvoice(
          controller.purchaseReturnInvoice?.prefix,
          controller.purchaseReturnInvoice?.invoice,
        ),
      AcnooInvoiceType.DUE => _getInvoice(
          controller.dueInvoice?.prefix,
          controller.dueInvoice?.invoice,
        ),
      _ => 'N/A',
    };
    _info['invoiceNumber'] = _invocieNumber;

    final _invoiceDate = DateFormat('dd/MM/yyyy').format(
      switch (controller.invoiceType) {
            AcnooInvoiceType.SALE => controller.saleInvoice?.saleDate,
            AcnooInvoiceType.SALERETURN =>
              controller.saleReturnInvoice?.returnDate,
            AcnooInvoiceType.PURCHASE =>
              controller.purchaseInvoice?.purchaseDate,
            AcnooInvoiceType.PURCHASERETURN =>
              controller.purchaseReturnInvoice?.returnDate,
            AcnooInvoiceType.DUE =>
              controller.multiDueInvoice?.firstOrNull?.collectDate,
            _ => null,
          } ??
          DateTime.now(),
    );
    _info['invoiceDate'] = _invoiceDate;

    final _paymentType = AcnooUtils.getPaymentType(
      switch (controller.invoiceType) {
        AcnooInvoiceType.SALE => controller.saleInvoice?.paymentTypeId,
        AcnooInvoiceType.SALERETURN => controller.saleReturnInvoice?.paymentBy,
        AcnooInvoiceType.PURCHASE => controller.purchaseInvoice?.paymentTypeId,
        AcnooInvoiceType.PURCHASERETURN =>
          controller.purchaseReturnInvoice?.paymentBy,
        AcnooInvoiceType.DUE => controller.dueInvoice?.paymentTypeId,
        _ => null,
      },
    );
    _info['paymentType'] = _paymentType;

    final _salesBy = switch (controller.invoiceType) {
      AcnooInvoiceType.SALE => controller.saleInvoice?.user?.name ?? 'N/A',
      AcnooInvoiceType.SALERETURN =>
        controller.saleReturnInvoice?.user?.name ?? 'N/A',
      AcnooInvoiceType.PURCHASE =>
        controller.purchaseInvoice?.user?.name ?? 'N/A',
      AcnooInvoiceType.PURCHASERETURN =>
        controller.purchaseReturnInvoice?.user?.name ?? 'N/A',
      AcnooInvoiceType.DUE =>
        controller.multiDueInvoice?.firstOrNull?.user?.name,
      _ => 'N/A',
    };
    _info['salesBy'] = _salesBy;

    return _info;
  }

  String _getInvoice(String? prefix, String? invoice) {
    if (prefix == null && invoice == null) return 'N/A';

    return '${prefix}${invoice}';
  }

  _ThermalInvoiceItems _getItemInfo() {
    List<String?> _names = [];
    List<int> _quantities = [];
    List<num> _prices = [];
    List<num> _amounts = [];

    [
      _names,
      _quantities,
      _prices,
      _amounts,
    ].forEach((element) => element.clear());

    switch (controller.invoiceType) {
      case AcnooInvoiceType.SALE:
        {
          controller.saleInvoice?.saleDetails?.forEach((element) {
            _names.add(element.productStock?.product?.name);
            _quantities.add(element.quantity ?? 0);
            _prices.add(element.salePrice ?? 0);
            _amounts.add(element.totalPrice ?? 0);
          });
        }
        break;

      case AcnooInvoiceType.SALERETURN:
        {
          controller.saleReturnInvoice?.sale?.saleDetails?.forEach((saleItem) {
            controller.saleReturnInvoice?.saleReturnDetails
                ?.forEach((returnedItem) {
              if (saleItem.stockCode == returnedItem.stockCode) {
                final _newItem = saleItem.copyWith(
                  quantity: (returnedItem.quantity ?? 0) +
                      (returnedItem.saleFreeQuantity ?? 0),
                  freeQuantity: returnedItem.freeQuantity,
                  serialNo: [
                    ...(returnedItem.serialNo ?? []),
                    ...(returnedItem.saleFreeSerialNo ?? [])
                  ],
                  freeSerialNo: returnedItem.freeSerialNo,
                  totalPrice: returnedItem.totalPrice,
                );

                _names.add(_newItem.productStock?.product?.name);
                _quantities.add(_newItem.quantity ?? 0);
                _prices.add(_newItem.salePrice ?? 0);
                _amounts.add(_newItem.totalPrice ?? 0);
              }
            });
          });
        }
        break;

      case AcnooInvoiceType.PURCHASE:
        {
          controller.purchaseInvoice?.purchaseDetails?.forEach((element) {
            _names.add(element.productStock?.product?.name);
            _quantities.add(element.quantity ?? 0);
            _prices.add(element.purchasePrice ?? 0);
            _amounts.add(element.totalPrice ?? 0);
          });
        }
        break;

      case AcnooInvoiceType.PURCHASERETURN:
        {
          controller.purchaseReturnInvoice?.purchase?.purchaseDetails
              ?.forEach((purchaseItem) {
            controller.purchaseReturnInvoice?.purchaseReturnDetails
                ?.forEach((returnedItem) {
              if (purchaseItem.stockCode == returnedItem.stockCode) {
                final _newItem = purchaseItem.copyWith(
                  purchasePrice: returnedItem.purchasePrice,
                  quantity: returnedItem.quantity,
                  freeQuantity: returnedItem.freeQuantity,
                  serialNo: returnedItem.serialNo,
                  freeSerialNo: returnedItem.freeSerialNo,
                  totalPrice: returnedItem.totalPrice,
                );
                _names.add(_newItem.productStock?.product?.name);
                _quantities.add(_newItem.quantity ?? 0);
                _prices.add(_newItem.purchasePrice ?? 0);
                _amounts.add(_newItem.totalPrice ?? 0);
              }
            });
          });
        }
        break;

      case AcnooInvoiceType.STOCKTRANSFER:
        {
          controller.stockTransferInvoice?.stockTransferDetails?.forEach(
            (item) {
              final _name = item.fromStock?.product?.name;
              final _qty = item.quantity ?? 0;
              final _price = item.purchasePrice ?? 0;
              final _stockValue = (_qty * _price);

              _names.add(_name);
              _quantities.add(_qty);
              _prices.add(_price);
              _amounts.add(_stockValue);
            },
          );
        }
        break;
      default:
    }

    return (_names, _quantities, _prices, _amounts);
  }
}

class __THCompanyHeader extends StatelessWidget {
  const __THCompanyHeader({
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
        final _size = constraints.biggest;

        return SizedBox(
          // width: _size.width - (_size.width * 0.05),
          child: Column(
            children: [
              // Company Logo
              Visibility(
                visible: showCompanyLogo,
                child: Align(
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
                      color: companyLogo != null
                          ? null
                          : AcnooAppColors.kStarColor,
                    ),
                  ),
                ).marginOnly(bottom: _size.width * 0.032),
              ),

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
                ).marginOnly(bottom: _size.width * 0.016),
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
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        height: 9.68 / 12,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ).marginOnly(bottom: _size.width * 0.016),
              ),

              //Company Address
              Visibility(
                visible: showCompanyAddress,
                child: Text(
                  'Address : ${companyAddress ?? 'N/A'}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        height: 13.68 / 12,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ).marginOnly(bottom: _size.width * 0.016),
              ),

              // Divider
              AcnooDashedDivider(
                dashColor: AcnooAppColors.k03,
              ),
            ],
          ),
        );
      },
    );
  }
}

class __THInvoiceHeader extends StatelessWidget {
  const __THInvoiceHeader({
    super.key,
    this.invoiceNumber,
    this.invoiceDate,
    this.invoiceDueDate,
    this.customerName,
    this.customerMobile,
    this.paymentType,
    this.salesBy,
    this.invoiceType,
    this.fromWarehouse,
    this.toWarehouse,
  });

  final String? invoiceNumber;
  final String? invoiceDate;
  final String? invoiceDueDate;
  final String? customerName;
  final String? customerMobile;
  final String? paymentType;
  final String? salesBy;
  final AcnooInvoiceType? invoiceType;
  final Map<String, dynamic>? fromWarehouse;
  final Map<String, dynamic>? toWarehouse;

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> _invoiceInfo = {
      'Invoice No.': invoiceNumber,
      'Date': invoiceDate,
      //  '' : invoiceDueDate,
      'Customer': customerName,
      'Mobile': customerMobile,
      'Payment Type': paymentType,
      switch (invoiceType) {
        AcnooInvoiceType.PURCHASERETURN ||
        AcnooInvoiceType.SALERETURN =>
          'Return By',
        AcnooInvoiceType.DUE => 'Collected By',
        _ => 'Sales By',
      }: salesBy,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return SizedBox(
          // width: _size.width - (_size.width * 0.05),
          child: Column(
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
              ).marginOnly(bottom: _size.width * 0.016),

              if (invoiceType != AcnooInvoiceType.STOCKTRANSFER)
                ..._invoiceInfo.entries.map(
                  (e) => __infoRow(
                    context,
                    key: e.key,
                    value: e.value ?? 'N/A',
                  ),
                ),

              if (invoiceType == AcnooInvoiceType.STOCKTRANSFER &&
                  (fromWarehouse != null && toWarehouse != null))
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'From',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                          const RSizedBox(height: 4),
                          ...fromWarehouse!.entries.map(
                            (from) => __infoRow(
                              context,
                              key: from.key,
                              value: from.value?.toString() ?? 'N/A',
                            ),
                          )
                        ],
                      ),
                    ),
                    const Spacer(flex: 3),
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'To',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                          const RSizedBox(height: 4),
                          ...toWarehouse!.entries.map(
                            (to) => __infoRow(
                              context,
                              key: to.key,
                              value: to.value?.toString() ?? 'N/A',
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                )
            ],
          ),
        );
      },
    );
  }

  Widget __infoRow(BuildContext context,
      {required String key, required String value}) {
    final TextStyle? _labelStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w500,
            );

    final TextStyle? _valueStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 12,
              height: 1.5,
              color: AcnooAppColors.kParagraphColor,
            );

    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: _size.width * 0.35,
              child: Text(
                key,
                style: _labelStyle,
              ),
            ),
            Flexible(
              child: Text(
                ":  ${value}",
                style: _valueStyle,
              ),
            )
          ],
        );
      },
    );
  }
}

class __THInvoiceItems extends StatelessWidget {
  const __THInvoiceItems({
    super.key,
    required this.invoiceType,
    required this.itemNames,
    required this.itemQuantities,
    required this.itemPrices,
    required this.itemSubtotals,
    this.invoiceSubtotal = 0,
    this.invoiceDiscount = 0,
    this.invoiceVAT = 0,
    this.invoiceServiceCharge = 0,
    this.invoiceGrandTotal = 0,
    this.invoicePaid = 0,
    this.previousDue = 0,
    this.invoiceDue = 0,
    this.totalStockTransferQty = 0,
    this.totalStockTransferValue = 0,
  });

  final AcnooInvoiceType invoiceType;

  final List<String?> itemNames;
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
  final num totalStockTransferQty;
  final num totalStockTransferValue;

  TextStyle? _headerStyle(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return Column(
          children: [
            //----------------Items----------------//
            AcnooDashedDivider(dashColor: AcnooAppColors.kParagraphColor),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 7,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Item', style: _headerStyle(context)).marginOnly(
                            bottom: _size.width * 0.016,
                          ),

                          // Item Names
                          ...itemNames
                              .map(
                                (item) => Text(item ?? 'N/A'),
                              )
                              .toList()
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Text('QTY', style: _headerStyle(context)).marginOnly(
                            bottom: _size.width * 0.016,
                          ),

                          // Item Quantities
                          ...itemQuantities
                              .map(
                                (qty) => Text(qty.toString()),
                              )
                              .toList()
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Price', style: _headerStyle(context))
                              .marginOnly(bottom: _size.width * 0.016),

                          // Unit Prices
                          ...itemPrices
                              .map((price) => Text(
                                    '${price.toString()}',
                                    textAlign: TextAlign.start,
                                  ))
                              .toList()
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Amount', style: _headerStyle(context))
                              .marginOnly(
                            bottom: _size.width * 0.016,
                          ),

                          // Subtotals
                          ...itemSubtotals.map(
                            (amount) => Text(
                              amount.addCommaSeparator,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            AcnooDashedDivider(dashColor: AcnooAppColors.kParagraphColor),
            //----------------Items----------------//

            //----------------Calculations----------------//
            // Subtotal

            if (invoiceType != AcnooInvoiceType.STOCKTRANSFER)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  __infoRow(
                    context,
                    key: 'Sub-Total',
                    value: invoiceSubtotal,
                    labelStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                    valueStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                  ).marginOnly(bottom: _size.width * 0.016),

                  // Discount Amount
                  __infoRow(
                    context,
                    key: 'Discount',
                    value: invoiceDiscount,
                  ).marginOnly(bottom: _size.width * 0.016),

                  // VAT Amount
                  __infoRow(
                    context,
                    key: 'Added VAT',
                    value: invoiceVAT,
                  ).marginOnly(bottom: _size.width * 0.016),

                  // Service/Shipping Charge
                  __infoRow(
                    context,
                    key: 'Added Service Charges',
                    value: invoiceServiceCharge,
                  ),
                  AcnooDashedDivider(
                    dashColor: AcnooAppColors.kParagraphColor,
                  ),

                  // Grand Total Amount
                  __infoRow(
                    context,
                    key: 'Total Amount',
                    value: invoiceGrandTotal,
                    labelStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                    valueStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                  ).marginOnly(bottom: _size.width * 0.016),

                  // Receive Amount
                  __infoRow(
                    context,
                    key: 'Receive Amount',
                    value: invoicePaid,
                  ).marginOnly(bottom: _size.width * 0.016),

                  // Previous Due
                  __infoRow(
                    context,
                    key: 'Previous Due',
                    value: previousDue,
                  ).marginOnly(bottom: _size.width * 0.016),

                  AcnooDashedDivider(dashColor: AcnooAppColors.kParagraphColor),

                  // Current Due Amount
                  __infoRow(
                    context,
                    key: 'Current Due Amount',
                    value: invoiceDue,
                    labelStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                    valueStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                  ).marginOnly(bottom: _size.width * 0.016),
                ],
              ),

            if (invoiceType == AcnooInvoiceType.STOCKTRANSFER)
              Column(
                children: [
                  __infoRow(
                    context,
                    key: 'Total Qty',
                    value: totalStockTransferQty,
                  ),
                  __infoRow(
                    context,
                    key: 'Total Stock Value',
                    value: totalStockTransferValue,
                  )
                ],
              ),

            //----------------Calculations----------------//
          ],
        );
      },
    );
  }

  Widget __infoRow(
    BuildContext context, {
    required String key,
    required num value,
    TextStyle? labelStyle,
    TextStyle? valueStyle,
  }) {
    final TextStyle? _labelStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: AcnooAppColors.kParagraphColor,
            );

    final TextStyle? _valueStyle =
        Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              height: 1.5,
              color: AcnooAppColors.kParagraphColor,
            );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            key,
            style: labelStyle ?? _labelStyle,
          ),
        ),
        Flexible(
          child: Text(
            value.addCommaSeparator,
            style: valueStyle ?? _valueStyle,
          ),
        )
      ],
    );
  }
}

class __THCopyrightMessage extends StatelessWidget {
  const __THCopyrightMessage({
    super.key,
    required this.transactionTime,
    required this.qrString,
    required this.controller,
    this.showSignature = true,
  });
  final String qrString;
  final DateTime transactionTime;
  final bool showSignature;
  final InvoicePrintSettingController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;
        return Column(
          children: [
            // Thank You Message
            Text(
              'Thank You',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
            ).marginOnly(bottom: _size.width * 0.0032),

            // Transaction Time
            Text(
              DateFormat('yyyy-MM-dd hh:mma').format(transactionTime),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                  ),
            ).marginOnly(bottom: _size.width * 0.044),

            // Note
            controller.drawerSettings["print_footer_settings"]![
                    "show_message_title"]!
                ? Text(
                    controller.drawerSettings["print_footer_settings"]![
                            "message_title"]! +
                        " : " +
                        controller.drawerSettings["print_footer_settings"]![
                            "message_body"]!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                  ).marginOnly(bottom: _size.width * 0.040)
                : Container(),

            // Credit & QR
            Align(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // QR Code
                  Container(
                    constraints: BoxConstraints.tight(
                      Size(_size.width * 0.248, _size.width * 0.248),
                    ),
                    child: PrettyQrView.data(
                      data: qrString,
                    ),
                  ).marginOnly(bottom: _size.width * 0.016),

                  // Credit
                  Text(
                    'Developed by acnoo.com',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                  )
                ],
              ),
            ).marginOnly(bottom: _size.width * 0.080),

            // Signature of Customer & Authorized
            Visibility(
              visible: showSignature,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Divider(
                          thickness: 2,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                        Flexible(child: Text('Customer Signature')),
                      ],
                    ),
                  ),
                  Gap(_size.width * 0.16),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Divider(
                          thickness: 2,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                        Flexible(child: Text('Authorized Signature')),
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        );
      },
    );
  }
}

typedef _ThermalInvoiceItems = (
  List<String?> name,
  List<int> qty,
  List<num> price,
  List<num> amount
);
