part of 'invoice_print_setting_view.dart';

class _SalePurchaseInvoice extends StatelessWidget {
  const _SalePurchaseInvoice({
    super.key,
    required this.controller,
  });
  final InvoicePrintSettingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        //Item Overview
        CustomTable(
          productNames: controller.saleInvoice?.saleDetails
                  ?.map((sale) => sale.product?.name)
                  .toList() ??
              controller.purchaseInvoice?.purchaseDetails
                  ?.map((purchase) => purchase.product?.name)
                  .toList(),
          quantities: controller.saleInvoice?.saleDetails
                  ?.map((sale) => sale.quantity ?? 0)
                  .toList() ??
              controller.purchaseInvoice?.purchaseDetails
                  ?.map((purchase) => purchase.quantity ?? 0)
                  .toList(),
          unitPrices: controller.saleInvoice?.saleDetails
                  ?.map((sale) => sale.salePrice ?? 0)
                  .toList() ??
              controller.purchaseInvoice?.purchaseDetails
                  ?.map((purchase) => purchase.purchasePrice ?? 0)
                  .toList(),
        ),

        //Divider
        Divider(
          color: AcnooAppColors.kLine,
          height: 18,
          thickness: 1,
        ),

        //Sub Total Amount
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            //Titles
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Sub Total',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
                Text(
                  'Discount ${controller.saleInvoice?.discountPercent ?? controller.purchaseInvoice?.discountPercent ?? 0}%',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
                Visibility(
                  visible: controller
                      .drawerSettings['Print Taxes']!['VAT/GST']!.value,
                  child: Text(
                    'Total Vat',
                    style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                  ).marginOnly(bottom: 4),
                ),
                Text(
                  'Delivery Charge',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ),
              ],
            ),
            const Gap(48),
            //Values
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                //Subtotal Amount
                Text(
                  '\$${(controller.saleInvoice?.totalAmount ?? controller.purchaseInvoice?.totalAmount)?.toStringAsFixed(2) ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
                Text(
                  '\$${controller.saleInvoice?.discount ?? controller.purchaseInvoice?.discount ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
                Text(
                  '\$${controller.saleInvoice?.vatAmount ?? controller.purchaseInvoice?.vatAmount ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),

                //Delivery Charge
                Text(
                  '\$${0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ),
              ],
            )
          ],
        ),

        //Divider
        Divider(
          color: AcnooAppColors.kLine,
          height: 18,
          thickness: 1,
          indent: MediaQuery.of(context).size.width / 2.5,
        ),

        // Total Payable
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            //Titles
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Total Payable',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(bottom: 4),
                Text(
                  'Paid',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
                Text(
                  'Due',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
              ],
            ),
            const Gap(48),
            //Values
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                //Total Payble Amount
                Text(
                  '\$${(controller.saleInvoice?.grandTotal ?? controller.purchaseInvoice?.totalAmount)?.toStringAsFixed(2) ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(bottom: 4),

                //Paid Amount
                Text(
                  '\$${(controller.saleInvoice?.paidAmount ?? controller.purchaseInvoice?.paidAmount)?.toStringAsFixed(2) ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),

                //Due Amount
                Text(
                  '\$${(controller.saleInvoice?.dueAmount ?? controller.purchaseInvoice?.dueAmount)?.toStringAsFixed(2) ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
              ],
            )
          ],
        ),
      ],
    );
  }
}

class _DueInvoice extends StatelessWidget {
  const _DueInvoice({
    super.key,
    required this.controller,
    this.descriptions,
    this.amounts,
  });

  final InvoicePrintSettingController controller;

  final List<String>? descriptions;
  final List<num>? amounts;

  @override
  Widget build(BuildContext context) {
    assert(
      (descriptions == null && amounts == null) ||
          (descriptions != null &&
              amounts != null &&
              descriptions!.length == amounts!.length),
      'Descriptions and amounts lists must either both be null or have equal lengths.',
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Description & Received Amount
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              flex: 6,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Serial No.
                  Flexible(
                    flex: 1,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SL',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Gap(8),
                        ...List.generate(
                          (descriptions?.length ?? 0),
                          (index) => Text('${index + 1}'),
                        )
                      ],
                    ),
                  ),
                  const Gap(24),

                  // Description
                  Flexible(
                    flex: 7,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Gap(8),
                        ...List.generate(
                          (descriptions?.length ?? 0),
                          (index) => Text(descriptions?[index] ?? ''),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              flex: 2,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Amount',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Gap(8),
                  ...List.generate(
                    (amounts?.length ?? 0),
                    (index) => Text(
                      '\$${AcnooUtils.numberFormatter(inputNumber: amounts?[index] ?? 0)}',
                    ),
                  )
                ],
              ),
            ),
          ],
        ),

        // Divider
        Divider(
          thickness: 1,
          height: 6 * 2,
          color: AcnooAppColors.kLine,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Amounts in word',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14,
                  ),
                ),
                const Gap(4),
                Text(
                  amountToWords(1000).toTitleCase,
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    backgroundColor: AcnooAppColors.kbg,
                  ),
                ),
                const Gap(10),
                Text(
                  'Note',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14,
                  ),
                ),
                const Gap(4),
                Text(
                  'N/A',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    backgroundColor: AcnooAppColors.kbg,
                  ),
                ),
              ],
            ),
            Text(
              '\$1000',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        )
      ],
    );
  }
}
