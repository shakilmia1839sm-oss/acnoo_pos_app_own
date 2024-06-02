part of 'set_default_devices_view.dart';

class __BluetoothDevicesTab extends StatelessWidget {
  const __BluetoothDevicesTab({super.key, required this.controller});

  final SetDefaultDevicesController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Device list Container
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    clipBehavior: Clip.antiAlias,
                    margin: REdgeInsets.only(bottom: 12),
                    constraints: BoxConstraints(
                      minWidth: _size.width,
                      maxWidth: _size.width,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kLine,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SingleChildScrollView(
                      padding: REdgeInsets.all(16),
                      child: ObxValue(
                        (demoDevices) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Number of paired devices
                            Text(
                              'Paired Devices (${demoDevices.value.length <= 0 ? 0 : 1})',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            const RSizedBox(height: 16),

                            // List of paired devices
                            if (demoDevices.value.isEmpty)
                              Center(
                                  child: Text(
                                'No device found',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontSize: 16.sp),
                              ).marginSymmetric(vertical: 4.h))
                            else
                              ...demoDevices.value.entries.map((device) {
                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  visualDensity: const VisualDensity(
                                    horizontal: -4,
                                    vertical: -4,
                                  ),
                                  title: Text(
                                      device.value['name'] as String? ?? 'N/A'),
                                  titleTextStyle: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 16.sp,
                                      ),
                                  subtitle: Text(device.key),
                                  trailing: _buildSetDefaultButton(
                                    context,
                                    isDefault:
                                        device.value["isDefault"] as bool,
                                    onTap: () {
                                      // TODO: Perform other action here to get/set default device
                                      controller.demoDevices.value.forEach(
                                        (deviceMac, props) {
                                          if (deviceMac == device.key) {
                                            props['isDefault'] = true;
                                          } else {
                                            props['isDefault'] = false;
                                          }
                                        },
                                      );
                                      controller.update();
                                    },
                                  ),
                                );
                              })
                          ],
                        ),
                        controller.demoDevices,
                      ),
                    ),
                  ),

                  // Show Scanning Status Widget
                  Obx(
                    () => controller.isScanning.value != null
                        ? _buildScanningStatusWidget(
                            context,
                            status: (controller.isScanning.value ?? false)
                                ? SearchStatus.Searching
                                : SearchStatus.NotFound,
                          )
                        : SizedBox.fromSize(),
                  ),
                ],
              ).marginAll(16.w),
            ),

            // Scan For devices btn
            ObxValue(
              (isScanning) => TextButton(
                onPressed: (isScanning.value ?? false)
                    ? null
                    : controller.handleScanButton,
                style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                  backgroundColor: !(isScanning.value ?? false)
                      ? null
                      : MaterialStateProperty.all<Color>(
                          AcnooAppColors.kPrimary.withOpacity(0.25),
                        ),
                ),
                child: Text('Scan For New Device'),
              ).marginSymmetric(horizontal: 20, vertical: 16),
              controller.isScanning,
            ),
          ],
        );
      },
    );
  }

  Widget _buildSetDefaultButton(
    BuildContext context, {
    required bool isDefault,
    required void Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.red,
      child: FittedBox(
        child: Container(
          constraints: BoxConstraints.tightForFinite(height: 38.w),
          padding: REdgeInsets.symmetric(
            horizontal: isDefault ? 14 : 8,
            vertical: 8,
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AcnooAppColors.kPrimary.withOpacity(isDefault ? 1 : 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            isDefault ? 'Default' : 'Set Default',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: isDefault
                      ? AcnooAppColors.kWhite
                      : AcnooAppColors.kPrimary,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildScanningStatusWidget(
    BuildContext context, {
    SearchStatus status = SearchStatus.Searching,
  }) {
    final _text = switch (status) {
      SearchStatus.Searching => 'Scanning for new devices',
      SearchStatus.NotFound => 'No new devices found',
    };

    final _child = status == SearchStatus.Searching
        ? CircularProgressIndicator(strokeWidth: 1.25)
        : null;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AcnooAppColors.kLine,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(_text, style: Theme.of(context).textTheme.bodyLarge),
          if (_child != null) RSizedBox(width: 24, height: 24, child: _child),
        ],
      ),
    );
  }
}
