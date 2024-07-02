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
                  ?.map((sale) => sale.productStock?.product?.name)
                  .toList() ??
              controller.purchaseInvoice?.purchaseDetails
                  ?.map((purchase) => purchase.productStock?.product?.name)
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
                  visible:
                      controller.drawerSettings['Print Taxes']!['VAT/GST']!,
                  child: Text(
                    'Total Vat ${controller.saleInvoice?.vatPercent ?? controller.purchaseInvoice?.vatPercent ?? 0}%',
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
                  '${AcnooUtils.businessCurrency}${(controller.saleInvoice?.totalAmount ?? controller.purchaseInvoice?.totalAmount)?.toStringAsFixed(2) ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
                Text(
                  '${AcnooUtils.businessCurrency}${controller.saleInvoice?.discount ?? controller.purchaseInvoice?.discount ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),
                Text(
                  '${AcnooUtils.businessCurrency}${controller.saleInvoice?.vatAmount ?? controller.purchaseInvoice?.vat ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),

                //Delivery Charge
                Text(
                  '${AcnooUtils.businessCurrency}${0}',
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
                  '${AcnooUtils.businessCurrency}${(controller.saleInvoice?.grandTotal ?? controller.purchaseInvoice?.grandTotal)?.toStringAsFixed(2) ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(bottom: 4),

                //Paid Amount
                Text(
                  '${AcnooUtils.businessCurrency}${(controller.saleInvoice?.paidAmount ?? controller.purchaseInvoice?.paidAmount)?.toStringAsFixed(2) ?? 0}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
                ).marginOnly(bottom: 4),

                //Due Amount
                Text(
                  '${AcnooUtils.businessCurrency}${(controller.saleInvoice?.dueAmount ?? controller.purchaseInvoice?.dueAmount)?.toStringAsFixed(2) ?? 0}',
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
    this.note,
  });

  final InvoicePrintSettingController controller;

  final List<String>? descriptions;
  final List<num>? amounts;
  final String? note;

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
        const RSizedBox(height: 10),
        // Description & Received Amount
        DecoratedBox(
          decoration: BoxDecoration(
            color: AcnooAppColors.k01.withOpacity(0.15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Description',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Amount',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ).marginSymmetric(horizontal: 6),
        ).marginOnly(bottom: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(
                descriptions?.length ?? 0,
                (index) => Text(descriptions?[index] ?? ''),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(
                (amounts?.length ?? 0),
                (index) => Text(
                  '${AcnooUtils.businessCurrency}${AcnooUtils.numberFormatter(inputNumber: amounts?[index] ?? 0)}',
                ),
              ),
            )
          ],
        ).marginSymmetric(horizontal: 6),

        const RSizedBox(height: 14),

        // Divider
        // Divider(
        //   thickness: 1,
        //   height: 6 * 2,
        //   color: AcnooAppColors.kLine,
        // ),

        Flexible(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        amountToWords(
                          (amounts?.fold<num>(
                                    0,
                                    (previousValue, element) =>
                                        ((previousValue) + element),
                                  ) ??
                                  0)
                              .toInt(),
                        ).toTitleCase,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14,
                          backgroundColor: AcnooAppColors.kbg,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Gap(20),
                    Text.rich(
                      TextSpan(
                        text: 'Note: ',
                        children: [
                          TextSpan(
                            text: note ?? 'N/A',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${AcnooUtils.businessCurrency}${amounts?.fold<num>(0, (previousValue, element) => previousValue + element)}',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
