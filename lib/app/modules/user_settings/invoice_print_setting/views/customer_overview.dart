part of 'invoice_print_setting_view.dart';

class _PartyOverview extends StatelessWidget {
  const _PartyOverview({
    super.key,
    required this.controller,
    this.partyName,
    this.partyPhoneNumber,
    this.invoiceNumber,
    this.invoiceDate,
    this.paymentID,
  });
  final InvoicePrintSettingController controller;

  final String? partyName;
  final String? partyPhoneNumber;
  final String? invoiceNumber;
  final DateTime? invoiceDate;
  final int? paymentID;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Name: ${partyName ?? 'John Doe'}',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              "#${invoiceNumber ?? '01INV20'}",
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const Gap(4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Mobile: ${partyPhoneNumber ?? '+1 212 5462 1826'}',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
              ),
            ),
            Text(
              DateFormat('dd MMM yyyy').format(invoiceDate ?? DateTime.now()),
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
              ),
            ),
          ],
        ),
        const Gap(4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Payment : ${switch (paymentID) {
                1 => "Cash",
                2 => "Bank",
                3 => "Cheque",
                4 => "Mobile Banking",
                5 => "Loan",
                _ => "Cash"
              }}',
              style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 12),
            ),
            Text(
              'Time: ${DateFormat('hh:mm a').format(invoiceDate ?? DateTime.now())}',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
