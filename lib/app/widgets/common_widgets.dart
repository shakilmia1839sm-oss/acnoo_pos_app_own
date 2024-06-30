import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/helpers/extensions.dart';
import '../data/business/parties/parties_model.dart';
import '../shared_controller/image_picker_controller.dart';
import 'constants.dart';

//Rounded Scaffold Container
class AcnooScaffoldContainer extends StatelessWidget {
  const AcnooScaffoldContainer({
    Key? key,
    required this.child,
    this.topBar,
    this.childBgColor,
    this.topBarBgColor,
  }) : super(key: key);
  final Widget child;
  final Widget? topBar;
  final Color? topBarBgColor;
  final Color? childBgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.only(top: 8),
      clipBehavior: Clip.antiAlias,
      height: ScreenUtil().screenHeight,
      width: ScreenUtil().screenWidth,
      decoration: BoxDecoration(
        color: AcnooAppColors.kWhite,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(35.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (topBar != null)
            DecoratedBox(
              decoration:
                  BoxDecoration(color: topBarBgColor ?? AcnooAppColors.kWhite),
              child: topBar!,
            ),
          Flexible(
            child: DecoratedBox(
              decoration:
                  BoxDecoration(color: childBgColor ?? AcnooAppColors.kWhite),
              child: child,
            ),
          )
        ],
      ),
    );
  }
}

//Image picker popup
class AcnooImagePickerPopup extends GetView<AcnooImagePickerController> {
  const AcnooImagePickerPopup({Key? key, this.galleryImage, this.cameraImage})
      : super(key: key);

  final VoidCallback? galleryImage;
  final VoidCallback? cameraImage;

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<AcnooImagePickerController>(() => AcnooImagePickerController());
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.fromLTRB(16, 12, 16, 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(LangKeys.choose.tr,
                    style: AcnooTextStyle.kHeadingText
                        .copyWith(fontSize: 18, color: AcnooAppColors.k02)),
                IconButton(
                    onPressed: () => Get.back(),
                    iconSize: 16.sp,
                    icon: CircleAvatar(
                        backgroundColor: AcnooAppColors.kbg,
                        foregroundColor: AcnooAppColors.k02,
                        radius: 16.r,
                        child: Icon(Icons.close)))
              ],
            ),
            RSizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkResponse(
                  onTap: galleryImage,
                  child: Column(children: [
                    Image.asset('assets/images/acnoo_assets/gallery_icon.png',
                        color: AcnooAppColors.kPrimary, width: 40),
                    RSizedBox(height: 6),
                    Text(LangKeys.gallery.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18.sp, color: AcnooAppColors.kPrimary))
                  ]),
                ),
                RSizedBox(width: 40),
                InkResponse(
                  onTap: cameraImage,
                  child: Column(children: [
                    Icon(
                      BootstrapIcons.camera,
                      size: 40,
                      color: AcnooAppColors.k03,
                    ),
                    RSizedBox(height: 6),
                    Text(LangKeys.camera.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18.sp, color: AcnooAppColors.k03))
                  ]),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

//Acnoo Styled Custom Switch
class AcnooSwitch extends StatefulWidget {
  const AcnooSwitch._({
    required this.key,
    required this.value,
    this.onChanged,
    required this.height,
    required this.width,
    this.customPadding,
    required this.padding,
    required this.circleSize,
    this.activeTrackColor,
    this.activeThumbColor,
    this.inactiveTrackColor,
    this.inactiveThumbColor,
  }) : super(key: key);

  final Key? key;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final double height;
  final double width;
  final EdgeInsetsGeometry? customPadding;
  final double padding;
  final double circleSize;
  final Color? activeTrackColor;
  final Color? activeThumbColor;
  final Color? inactiveTrackColor;
  final Color? inactiveThumbColor;

  // Large Switch
  const AcnooSwitch.large({
    Key? key,
    required bool value,
    required ValueChanged<bool> onChanged,
    Color? activeTrackColor,
    Color? activeThumbColor,
    Color? inactiveTrackColor,
    Color? inactiveThumbColor,
    EdgeInsetsGeometry? customPadding,
  }) : this._(
          key: key,
          value: value,
          onChanged: onChanged,
          height: 22.0,
          width: 40.0,
          padding: 2,
          circleSize: 18.0,
          activeTrackColor: activeTrackColor,
          activeThumbColor: activeThumbColor,
          inactiveTrackColor: inactiveTrackColor,
          inactiveThumbColor: inactiveThumbColor,
          customPadding: customPadding,
        );

  // Medium Switch
  const AcnooSwitch.medium({
    Key? key,
    required bool value,
    ValueChanged<bool>? onChanged,
    Color? activeTrackColor,
    Color? activeThumbColor,
    Color? inactiveTrackColor,
    Color? inactiveThumbColor,
    EdgeInsetsGeometry? customPadding,
  }) : this._(
          key: key,
          value: value,
          onChanged: onChanged,
          height: 20,
          width: 35.0,
          padding: 4.0,
          circleSize: 10.0,
          activeTrackColor: activeTrackColor,
          activeThumbColor: activeThumbColor,
          inactiveTrackColor: inactiveTrackColor,
          inactiveThumbColor: inactiveThumbColor,
          customPadding: customPadding,
        );

  // Small Switch
  const AcnooSwitch.small({
    Key? key,
    required bool value,
    required ValueChanged<bool> onChanged,
    Color? activeTrackColor,
    Color? activeThumbColor,
    Color? inactiveTrackColor,
    Color? inactiveThumbColor,
    EdgeInsetsGeometry? customPadding,
  }) : this._(
          key: key,
          value: value,
          onChanged: onChanged,
          height: 14.0,
          width: 28.0,
          padding: 3.0,
          circleSize: 8.0,
          activeTrackColor: activeTrackColor,
          activeThumbColor: activeThumbColor,
          inactiveTrackColor: inactiveTrackColor,
          inactiveThumbColor: inactiveThumbColor,
          customPadding: customPadding,
        );

  @override
  State<AcnooSwitch> createState() => _AcnooSwitchState();
}

class _AcnooSwitchState extends State<AcnooSwitch> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.customPadding ?? EdgeInsets.all(14),
      child: GestureDetector(
        onTap: () {
          final newValue = !widget.value;
          widget.onChanged?.call(newValue);
        },
        onPanEnd: (_) {
          final newValue = !widget.value;
          widget.onChanged?.call(newValue);
        },
        child: AnimatedContainer(
          height: widget.height,
          width: widget.width,
          padding: EdgeInsets.all(widget.padding),
          alignment:
              widget.value ? Alignment.centerRight : Alignment.centerLeft,
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: widget.value
                ? widget.activeTrackColor ?? AcnooAppColors.kPrimary
                : widget.inactiveTrackColor,
            border: widget.value
                ? null
                : Border.all(color: const Color(0xff767676)),
            borderRadius: BorderRadius.circular(widget.width / 2),
          ),
          child: Container(
            height: widget.circleSize,
            width: widget.circleSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.value
                  ? widget.activeThumbColor ?? AcnooAppColors.kWhite
                  : widget.inactiveThumbColor ?? const Color(0xff767676),
            ),
          ),
        ),
      ),
    );
  }
}

//AcnooInfoCard Widget
class AcnooInfoCard extends StatelessWidget {
  AcnooInfoCard({
    Key? key,
    this.ontap,
    this.avatarImage,
    this.leading,
    this.topbarTitle,
    this.topbarSubtitle,
    this.trailing,
    this.bottomBar,
  }) : super(key: key)

  //Throwing exception for {avatar image and leading can't be access at the same time}
  {
    if (avatarImage != null && leading != null) {
      throw ArgumentError(
          'Only either avatarImage or leading can be used, not both.');
    }
  }

  final VoidCallback? ontap;
  final ImageProvider? avatarImage;
  final Widget? leading;
  final Widget? topbarTitle;
  final Widget? topbarSubtitle;
  final Widget? trailing;
  final Row? bottomBar;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: ontap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AcnooAppColors.kWhite,
          boxShadow: [
            BoxShadow(
              color: AcnooAppColors.k03,
              blurStyle: BlurStyle.outer,
              blurRadius: 0.3,
            ),
          ],
        ),
        child: Column(
          children: [
            // Top Section
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // Avatar Section or Leading Widget
                    if (avatarImage != null)
                      Container(
                        height: 42,
                        width: 42,
                        clipBehavior: Clip.antiAlias,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AcnooAppColors.kPrimary,
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: avatarImage!,
                          ),
                        ),
                      )
                    else if (leading != null)
                      leading!,
                    const RSizedBox(width: 10),
                    // Title And Subtitle area
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (topbarTitle != null) topbarTitle!,
                        const RSizedBox(height: 2),
                        if (topbarSubtitle != null) topbarSubtitle!,
                      ],
                    ),
                  ],
                ),
                trailing ?? const SizedBox(),
              ],
            ),
            const RSizedBox(height: 17),

            // Bottom bar
            bottomBar ?? const SizedBox(),
          ],
        ),
      ),
    );
  }
}

//Acnoo Chip Style Discount TextFiled
class AcnooDiscountChip extends StatelessWidget {
  const AcnooDiscountChip({
    super.key,
    this.height,
    this.width,
    this.chipColor,
    this.textStyle,
    this.chipUnit,
    this.prefixIcon,
    this.hintText,
    this.maxLength,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
    this.validator,
    this.chipController,
    this.inputFormatters,
  });

  final double? height;
  final double? width;
  final Color? chipColor;
  final TextStyle? textStyle;
  final String? chipUnit;
  final Widget? prefixIcon;
  final String? hintText;
  final int? maxLength;
  final bool readOnly;
  final Function()? onTap;
  final Function(String value)? onChanged;
  final String? Function(String? value)? validator;
  final TextEditingController? chipController;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: (height ?? 30).h,
      width: (width ?? 84).w,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.r),
          side: BorderSide(
              color: chipColor ?? AcnooAppColors.kPrimary, width: 1.5.w),
        ),
      ),
      child: Row(children: [
        Container(
          alignment: Alignment.center,
          height: height ?? 30.h,
          // width: 26.w,
          padding: REdgeInsets.symmetric(horizontal: 8),
          color: chipColor ?? AcnooAppColors.kPrimary,
          child: prefixIcon ??
              Text(
                chipUnit ?? "%",
                style: AcnooTextStyle.kHeadingText
                    .copyWith(color: AcnooAppColors.kWhite, fontSize: 16.sp),
              ),
        ),
        Expanded(
          child: TextFormField(
            textAlign: TextAlign.end,
            cursorColor: AcnooAppColors.kPrimary,
            controller: chipController,
            readOnly: readOnly,
            style: textStyle ?? AcnooTextStyle.kSubtitleText,
            decoration: InputDecoration(
              hintText: hintText ?? "0",
              counterText: '',
              contentPadding: REdgeInsets.symmetric(horizontal: 2),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
            ),
            onTap: onTap,
            validator: validator,
            onChanged: onChanged,
            maxLength: maxLength,
            keyboardType: TextInputType.number,
            inputFormatters: inputFormatters,
          ),
        ),
      ]),
    );
  }
}

//Scaffold Toast
DateTime? _lastSnackbarTime;
void showScaffoldToast({
  required BuildContext context,
  required String message,
  Duration? duration,
  SnackBarAction? action,
}) {
  final scaffold = ScaffoldMessenger.of(context);

  // Check if the snackbar was shown within the last 3 seconds
  final now = DateTime.now();
  if (_lastSnackbarTime != null &&
      now.difference(_lastSnackbarTime!) < const Duration(seconds: 3)) {
    return;
  }

  scaffold.showSnackBar(
    SnackBar(
      backgroundColor: AcnooAppColors.kPrimary,
      duration: duration ?? const Duration(milliseconds: 2000),
      content: Text(
        message,
        style: AcnooTextStyle.kSubtitleText.copyWith(
          color: AcnooAppColors.kWhite,
          fontWeight: FontWeight.w500,
        ),
      ),
      action: action,
    ),
  );

  // Update the last snackbar time
  _lastSnackbarTime = now;
}

//Acnoo Initial Avatar
class AcnooInitialsAvatar extends StatelessWidget {
  final String fullName;
  final double size;
  final Color backgroundColor;
  final Color textColor;

  const AcnooInitialsAvatar({
    Key? key,
    required this.fullName,
    this.size = 44,
    this.backgroundColor = AcnooAppColors.kPrimary,
    this.textColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<String> nameParts = fullName.split(" ");
    String firstInitial = nameParts.isNotEmpty ? _getInitial(nameParts[0]) : '';
    String lastInitial =
        nameParts.length > 1 ? _getInitial(nameParts.last) : '';

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Text(
        '$firstInitial$lastInitial'.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: size * 0.4,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _getInitial(String name) {
    return name.isNotEmpty ? name[0] : '';
  }
}

//Customized Tile
class TileContainer extends StatelessWidget {
  const TileContainer({super.key, required this.title, required this.content});
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
          color: AcnooAppColors.kbg2, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
          RSizedBox(height: 8),
          Text(
            content,
            style: AcnooTextStyle.kHeadingText
                .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
          )
        ],
      ),
    );
  }
}

//Info Row
class AcnooInfoRow extends StatelessWidget {
  const AcnooInfoRow({
    Key? key,
    required this.title,
    this.value,
    this.titleTextStyle,
    this.valueTextStyle,
    this.width = 160,
    this.onTap,
  }) : super(key: key);
  final double? width;
  final String title;
  final String? value;
  final TextStyle? titleTextStyle;
  final TextStyle? valueTextStyle;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: width,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: titleTextStyle ??
                      AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.spMax)
                          .copyWith(color: AcnooAppColors.k03),
                ),
                Text(':   ',
                    style: titleTextStyle ??
                        AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 14.spMax))
              ],
            ),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                text: value,
                recognizer: TapGestureRecognizer()..onTap = onTap,
              ),
              style: valueTextStyle ??
                  AcnooTextStyle.kSubtitleText.copyWith(fontSize: 14.spMax),
            ),
          ),
        ],
      ),
    );
  }
}

//Toggle Row
class BuildToggleRow extends StatelessWidget {
  const BuildToggleRow({
    super.key,
    required this.title,
    required this.value,
    this.onChanged,
  });
  final String title;
  final bool value;
  final void Function(bool value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            flex: 8,
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AcnooTextStyle.kSubtitleText,
            ),
          ),
          Flexible(
            flex: 3,
            child: AcnooSwitch.medium(
              value: value,
              onChanged: onChanged,
              inactiveThumbColor: AcnooAppColors.kWhite,
              inactiveTrackColor: Color(0xff9F9F9F),
            ),
          ),
        ],
      ),
    );
  }
}

//Customer Tile
class CustomerTile extends StatelessWidget {
  const CustomerTile({
    super.key,
    required this.party,
    this.onTap,
    this.dotAction,
  });

  final Party party;
  final VoidCallback? onTap;
  final PopupMenuButton? dotAction;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: AcnooInitialsAvatar(fullName: party.name ?? ''),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 8,
            child: Text(
              party.name ?? '',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.sp,
                color: Color(0xff22215B),
              ),
            ),
          ),
          Flexible(
            flex: 4,
            child: Text(
              "${AcnooUtils.businessCurrency}${(party.closingBalance ?? 0).abs().addCommaSeparator}",
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.sp,
                color: const Color(0xff22215B),
                // color: _getBalanceColor(
                //   (party.closingBalance ?? 0) < 0 ? "Due" : "Advance",
                // ),
              ),
            ),
          ),
        ],
      ),
      subtitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              _getPartyTypeText(party.partyType ?? ''),
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                color: _getRoleColor(_getPartyTypeText(party.partyType ?? '')),
              ),
            ),
          ),
          Flexible(
            child: Text(
              (party.closingBalance?.isNegative == true) ? "Advance" : "Due",
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                color: _getBalanceColor(
                  (party.closingBalance?.isNegative == true)
                      ? LangKeys.advance.tr
                      : LangKeys.due.tr,
                ),
              ),
            ),
          ),
        ],
      ),
      trailing: dotAction,
    );
  }

  String _getPartyTypeText(String partyType) {
    switch (partyType) {
      case "1":
        return "Supplier";
      case "2":
        return "Dealer";
      case "3":
        return "Retailer";
      case "4":
        return "Wholesaler";
      default:
        return '';
    }
  }

  Color _getRoleColor(String role) {
    if (role == 'Retailer') return AcnooAppColors.k09;
    if (role == 'Wholesaler') return AcnooAppColors.k06;
    if (role == 'Supplier') return AcnooAppColors.kPrimary;
    return AcnooAppColors.k07;
  }

  Color _getBalanceColor(String status) {
    if (status == "Due") {
      return AcnooAppColors.k05;
    } else if (status == "Advance") {
      return AcnooAppColors.k10;
    } else {
      return AcnooAppColors.k09;
    }
  }
}

//Large Overview Card
class LargeOverviewCard extends StatelessWidget {
  const LargeOverviewCard({
    Key? key,
    required this.value1,
    required this.title1,
    required this.value2,
    required this.title2,
  }) : super(key: key);
  final String value1;
  final String title1;
  final String value2;
  final String title2;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 40, vertical: 20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AcnooAppColors.kbg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AcnooAppColors.kPrimary,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          //Total Sale
          Column(
            children: [
              Text(
                value1,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 20.spMax,
                  fontWeight: FontWeight.w600,
                  color: AcnooAppColors.k09,
                ),
              ),
              RSizedBox(height: 2),
              Text(
                title1,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  color: AcnooAppColors.kParagraphColor,
                ),
              )
            ],
          ),

          //Divider
          Container(
            height: 50.h,
            width: 1.w,
            color: AcnooAppColors.kParagraphColor,
          ),

          // Total Due
          Column(
            children: [
              Text(
                value2,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 20.spMax,
                  fontWeight: FontWeight.w600,
                  color: AcnooAppColors.k05,
                ),
              ),
              RSizedBox(height: 2),
              Text(
                title2,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  color: AcnooAppColors.kParagraphColor,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

//Show Remove Alert
class ShowRemoveAlert extends StatelessWidget {
  const ShowRemoveAlert({required this.msg, this.onCancel, this.onYes});
  final String msg;
  final Function()? onCancel;
  final Function()? onYes;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(msg,
                textAlign: TextAlign.center,
                style: AcnooTextStyle.kHeadingText.copyWith(fontSize: 20.sp)),
            RSizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: onCancel,
                    style: AcnooButtonStyle.kTertiaryButton,
                    child: Text(LangKeys.cancel.tr),
                  ),
                ),
                RSizedBox(width: 10),
                Expanded(
                  child: TextButton(
                    onPressed: onYes,
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text(LangKeys.yes.tr),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

//Plan Upgrade Popup
class AcnooSubsPopup extends StatelessWidget {
  const AcnooSubsPopup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.fromLTRB(20, 16, 20, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Container(
                  margin: REdgeInsets.only(top: 46),
                  height: 198.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/acnoo_assets/upgrade.png'),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  child: IconButton(
                    onPressed: () => Get.close(1),
                    iconSize: 16.sp,
                    icon: const CircleAvatar(
                      backgroundColor: AcnooAppColors.kbg2,
                      foregroundColor: AcnooAppColors.k02,
                      child: Icon(Icons.close),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 9.h),
            Text(
              LangKeys.endYourFreePlan.tr,
              style: AcnooTextStyle.kHeadingText
                  .copyWith(fontSize: 24.sp, color: AcnooAppColors.k02),
            ),
            SizedBox(height: 12.h),
            Text(
              LangKeys.yourPackageIsAlmostDoneBuyYourPlan.tr,
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03),
            ),
            Padding(
              padding: REdgeInsets.only(top: 40),
              child: TextButton(
                onPressed: () => Get.toNamed('/subscription', arguments: false),
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text(LangKeys.updateYourPackage.tr),
              ),
            )
          ],
        ),
      ),
    );
  }
}

//bKash Style Balance Widget
class CustomBalanceWidget extends StatefulWidget {
  const CustomBalanceWidget({Key? key, required this.balance})
      : super(key: key);

  final double balance;

  @override
  State<CustomBalanceWidget> createState() => _CustomBalanceWidgetState();
}

class _CustomBalanceWidgetState extends State<CustomBalanceWidget> {
  bool showBalance = false;
  bool isAnimating = false;

  _animateContainer() {
    setState(() {
      showBalance = true;
      isAnimating = true;
    });
    Future.delayed(
      Duration(milliseconds: 3000),
      () => setState(() {
        showBalance = false;
        isAnimating = false;
      }),
    );
  }

//Number formatter
  String formatAmount(double amount) =>
      NumberFormat('#,###,###,###,###').format(amount);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(16),
      child: InkWell(
        onTap: () => isAnimating ? null : _animateContainer(),
        borderRadius: BorderRadius.circular(30),
        child: Container(
          constraints: BoxConstraints(
            minHeight: 28.h,
            minWidth: 100.w,
            maxHeight: 30.h,
            maxWidth: 110.w,
          ),
          alignment: Alignment.centerLeft,
          padding: REdgeInsets.symmetric(horizontal: 6, vertical: 3),
          decoration: BoxDecoration(
            color: AcnooAppColors.kWhite,
            borderRadius: BorderRadius.circular(160),
          ),
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              AnimatedOpacity(
                duration: Duration(milliseconds: 350),
                opacity: showBalance ? 1 : 0,
                alwaysIncludeSemantics: true,
                curve: Curves.easeInCubic,
                child: Visibility(
                  visible: showBalance,
                  child: RSizedBox(
                    width: 100 - 18,
                    child: Text(
                      formatAmount(widget.balance),
                      overflow: TextOverflow.ellipsis,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k02,
                      ),
                    ).marginOnly(left: 4),
                  ),
                ),
              ),
              AnimatedAlign(
                alignment:
                    showBalance ? Alignment.centerRight : Alignment.centerLeft,
                duration: Duration(milliseconds: 700),
                curve: Curves.linearToEaseOut,
                child: Container(
                  height: 22.h,
                  width: 22.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AcnooAppColors.kPrimary,
                  ),
                  child: Text(
                    '৳',
                    style: TextStyle(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: AnimatedOpacity(
                  duration: Duration(milliseconds: 350),
                  opacity: showBalance ? 0 : 1,
                  alwaysIncludeSemantics: true,
                  curve: Curves.easeInCubic,
                  child: Visibility(
                    visible: !showBalance,
                    child: Text(
                      LangKeys.balance.tr,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k02,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// Dashed Divider
class AcnooDashedDivider extends StatelessWidget {
  const AcnooDashedDivider({
    super.key,
    this.dashColor,
  });
  final Color? dashColor;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final Size _size = constraints.biggest;
        return Row(
          children: List.generate(
            (_size.width / 4).round(),
            (index) => Expanded(
              child: Text(
                index % 2 == 0 ? '-' : (' '),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: dashColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Report Generating Buttons
class ReportGenBtn extends StatelessWidget {
  const ReportGenBtn._({
    required this.key,
    this.onTap,
    required this.iconPath,
  }) : super(key: key);
  final Key? key;
  final void Function()? onTap;
  final String iconPath;

  const ReportGenBtn.excelIcon({
    Key? key,
    void Function()? onTap,
  }) : this._(
          key: key,
          iconPath: 'assets/images/acnoo_assets/sheet_icon.png',
          onTap: onTap,
        );

  const ReportGenBtn.pdfIcon({
    Key? key,
    void Function()? onTap,
  }) : this._(
          key: key,
          iconPath: 'assets/images/acnoo_assets/pdf_icon.png',
          onTap: onTap,
        );

  const ReportGenBtn.printerIcon({
    Key? key,
    void Function()? onTap,
  }) : this._(
          key: key,
          iconPath: 'assets/images/acnoo_assets/printer_icon.png',
          onTap: onTap,
        );

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30.w,
        width: 30.w,
        padding: REdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(
            color: AcnooAppColors.kWhite,
            width: 1.2.w,
            strokeAlign: BorderSide.strokeAlignOutside,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Image.asset(iconPath),
      ),
    );
  }
}
