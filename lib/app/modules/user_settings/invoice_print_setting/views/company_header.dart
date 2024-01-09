part of 'invoice_print_setting_view.dart';

class _CompanyHeader extends StatelessWidget {
  const _CompanyHeader({
    super.key,
    required this.controller,
    this.companyName = "Company Name",
    this.companyEmailAddress = "shop@example.com",
    this.companyPhoneNumber = "+1 (234) 567 8901",
    this.companyAddress = "Business Address",
  });
  final InvoicePrintSettingController controller;

  final String companyName;
  final String companyEmailAddress;
  final String companyPhoneNumber;
  final String companyAddress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //Company Name
        Visibility(
          visible: controller
              .drawerSettings['Print Company Info']!['Company Name']!.value,
          child: Text(
            companyName,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ).marginOnly(bottom: 4),
        ),

        //Mobile Number
        Visibility(
          visible: controller
              .drawerSettings['Print Company Info']!['Mobile number']!.value,
          child: Text(
            'Mobile: $companyPhoneNumber',
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 12,
              color: AcnooAppColors.kParagraphColor,
            ),
          ).marginOnly(bottom: 4),
        ),

        // Business Address
        Visibility(
          visible: controller
                  .drawerSettings['Print Company Info']!['Address']!.value &&
              controller.userInfo?.business?.businessAddress != null,
          child: Text(
            controller.saleInvoice == null && controller.purchaseInvoice == null
                ? 'Business Address'
                : companyAddress,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 12,
              color: AcnooAppColors.kParagraphColor,
            ),
          ),
        ),

        //Divider
        Divider(
          color: AcnooAppColors.kLine,
          height: 16 * 2,
          thickness: 1,
        ),
      ],
    );
  }
}
