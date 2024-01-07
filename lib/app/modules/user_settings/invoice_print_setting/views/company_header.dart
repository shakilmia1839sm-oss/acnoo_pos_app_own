part of 'invoice_print_setting_view.dart';

class _CompanyHeader extends StatelessWidget {
  const _CompanyHeader({
    super.key,
    required this.controller,
  });
  final InvoicePrintSettingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //Company Name
        Visibility(
          visible: controller
              .drawerSettings['Print Company Info']!['Company Name']!.value,
          child: Text(
            controller.userInfo?.business?.name ?? 'Business Name',
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16.spMax,
              fontWeight: FontWeight.w500,
            ),
          ).marginOnly(bottom: 4.h),
        ),
      ],
    );
  }
}
