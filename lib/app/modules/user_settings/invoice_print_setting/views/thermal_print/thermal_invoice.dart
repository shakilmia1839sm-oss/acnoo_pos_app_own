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
        final Size _size = constraints.biggest;
        return SingleChildScrollView(
          child: Column(
            children: [
              // Company Header
              Align(
                child: __TCompanyHeader(
                  logo: (controller.userInfo?.image
                              ?.split('storage/')
                              .join('')
                              .isNotEmpty ??
                          false)
                      ? NetworkImage(
                          controller.apiConf.imageBaseUrl +
                              controller.userInfo!.image!,
                        )
                      : null,
                  companyName: controller.userInfo?.business?.name,
                  companyPhoneNumber: controller.userInfo?.phone ?? '',
                  companyAddress:
                      controller.userInfo?.business?.businessAddress ?? '',
                  showLogo: controller
                      .drawerSettings['Print Company Info']!['Company Logo']!
                      .value,
                  showName: controller
                      .drawerSettings['Print Company Info']!['Company Name']!
                      .value,
                  showPhoneNumber: controller
                      .drawerSettings['Print Company Info']!['Mobile number']!
                      .value,
                  showAddress: controller
                          .drawerSettings['Print Company Info']!['Address']!
                          .value &&
                      controller.userInfo?.business?.businessAddress != null,
                ).marginOnly(bottom: _size.width * 0.018),
              ),

              // Customer & Transaction Info
              __TPartyTransactionInfo(
                partyName: controller.saleInvoice?.party?.name ??
                    controller.purchaseInvoice?.party?.name ??
                    (controller.dueInvoice?.purchase?.party?.name ??
                        controller.dueInvoice?.sale?.party?.name),
                partyPhoneNumber: controller.saleInvoice?.party?.phone ??
                    controller.purchaseInvoice?.party?.phone ??
                    (controller.dueInvoice?.purchase?.party?.phone ??
                        controller.dueInvoice?.sale?.party?.phone),
                invoiceNumber: controller.saleInvoice?.invoice ??
                    controller.purchaseInvoice?.purchaseInvoice ??
                    controller.dueInvoice?.invoice,
                invoiceDate: controller.purchaseInvoice?.purchaseDate ??
                    DateTime.tryParse(
                      controller.saleInvoice?.saleDate ?? '20240110 242000',
                    ),
                paymentID: controller.saleInvoice?.paymentTypeId ??
                    controller.purchaseInvoice?.paymentTypeId,
              ).marginOnly(bottom: _size.width * 0.032),

              // Invoice Widget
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
                  _SalePurchaseInvoice(
                    controller: controller,
                  ),
              },

              // Credit & Thank you message
              __TCopyrightInfo(
                invoiceType: controller.invoiceType,
              ).marginOnly(top: _size.width * 0.072),
            ],
          ),
        );
      },
    );
  }
}

class __TCompanyHeader extends StatelessWidget {
  const __TCompanyHeader({
    super.key,
    this.logo,
    this.companyName,
    this.companyPhoneNumber,
    this.companyAddress,
    this.showLogo = true,
    this.showName = true,
    this.showPhoneNumber = true,
    this.showAddress = true,
  });
  final ImageProvider<Object>? logo;
  final String? companyName;
  final String? companyPhoneNumber;
  final String? companyAddress;

  final bool showLogo;
  final bool showName;
  final bool showPhoneNumber;
  final bool showAddress;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;

        return Column(
          children: [
            // Company Logo
            Visibility(
              visible: showLogo,
              child: Container(
                height: _size.width * 0.2,
                width: _size.width * 0.2,
                decoration: BoxDecoration(
                  border: Border.all(color: AcnooAppColors.kPrimary, width: 2),
                  shape: BoxShape.circle,
                  image: logo != null ? DecorationImage(image: logo!) : null,
                  color: logo != null ? null : AcnooAppColors.kStarColor,
                ),
              ).marginOnly(bottom: _size.width * 0.016),
            ),

            // Company Name
            Visibility(
              visible: showName,
              child: Text(
                companyName ?? 'Maan Technology',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
              ).marginOnly(bottom: _size.width * 0.004),
            ),

            // Company Phone Number
            Visibility(
              visible: showPhoneNumber,
              child: Text(
                "Mobile: ${companyPhoneNumber ?? '1234567890'}",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                    ),
              ).marginOnly(bottom: _size.width * 0.004),
            ),

            // Company Address
            Visibility(
              visible: showAddress,
              child: Text(
                companyAddress ?? 'RH Home Cener, 2nd floor',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                    ),
              ).marginOnly(bottom: _size.width * 0.016),
            ),
            Divider(color: AcnooAppColors.kLine, thickness: 1),
          ],
        );
      },
    );
  }
}

class __TPartyTransactionInfo extends StatelessWidget {
  const __TPartyTransactionInfo({
    super.key,
    this.partyName,
    this.partyPhoneNumber,
    this.paymentID,
    this.invoiceNumber,
    this.invoiceDate,
  });

  final String? partyName;
  final String? partyPhoneNumber;
  final int? paymentID;

  final String? invoiceNumber;
  final DateTime? invoiceDate;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name: ${partyName ?? 'John Doe'}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                SizedBox(height: _size.width * 0.004),
                Text(
                  'Mobile: ${partyPhoneNumber ?? '+1 212 5462 1826'}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                      ),
                ),
                SizedBox(height: _size.width * 0.004),
                Text(
                  'Payment : ${switch (paymentID) {
                    1 => "Cash",
                    2 => "Bank",
                    3 => "Cheque",
                    4 => "Mobile Banking",
                    5 => "Loan",
                    _ => "Cash"
                  }}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                      ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "#${invoiceNumber ?? '01INV20'}",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                SizedBox(height: _size.width * 0.004),
                Text(
                  DateFormat('dd MMM yyyy')
                      .format(invoiceDate ?? DateTime.now()),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                      ),
                ),
                SizedBox(height: _size.width * 0.004),
                Text(
                  'Time : ${DateFormat('hh:mm').format(invoiceDate ?? DateTime.now())}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                      ),
                ),
              ],
            )
          ],
        );
      },
    );
  }
}

class __TCopyrightInfo extends StatelessWidget {
  const __TCopyrightInfo({
    super.key,
    required this.invoiceType,
  });

  final AcnooInvoiceType invoiceType;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;
        return Column(
          children: [
            Divider(color: AcnooAppColors.kLine, thickness: 1),
            SizedBox(height: _size.width * 0.020),
            Text(
              'Thank you for ${switch (invoiceType) {
                AcnooInvoiceType.DUE => 'the payment',
                _ => 'your purchase'
              }}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: AcnooAppColors.k02,
                  ),
            ),
            SizedBox(height: _size.width * 0.016),
            Text(
              'Powered By: Acnoo.com',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
              ),
            )
          ],
        );
      },
    );
  }
}
