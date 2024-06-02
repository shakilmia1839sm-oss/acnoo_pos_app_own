part of '../views/set_default_devices_view.dart';

class _SetDefaultButton extends StatelessWidget {
  const _SetDefaultButton({
    super.key,
    required this.isDefault,
    required this.onTap,
  });

  final bool isDefault;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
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
}
