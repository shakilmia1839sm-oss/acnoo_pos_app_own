part of 'set_default_devices_view.dart';

class __USBDevicesTab extends StatelessWidget {
  const __USBDevicesTab({super.key, required this.controller});

  final SetDefaultDevicesController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // final _size = constraints.biggest;

        return _buildNoDeviceWidget(context);
      },
    );
  }

  Widget _buildNoDeviceWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset('assets/images/acnoo_assets/usb_device01.svg'),
        const RSizedBox(height: 16),
        Text(
          LangKeys.usbDeviceNotConnected.tr,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
              ),
        ),
        const RSizedBox(height: 8),
        Text(
          // 'We could not find any USB device. Please\ncheck the cable connection',
          LangKeys.weCouldNotFindAnyUSBDevicePleaseCheckTheCableConnection.tr,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                color: AcnooAppColors.kParagraphColor,
              ),
        )
      ],
    );
  }
}
