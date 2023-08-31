// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../data/customer_demo.dart';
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
          Expanded(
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
                Text('Choose',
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
                    Text('Gallery',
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
                    Text('Camera',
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
    required this.onChanged,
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
  final ValueChanged<bool> onChanged;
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
          widget.onChanged(newValue);
        },
        onPanEnd: (_) {
          final newValue = !widget.value;
          widget.onChanged(newValue);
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
    Key? key,
    this.height,
    this.width,
    this.chipColor,
    this.textStyle,
    this.chipUnit,
    this.prefixIcon,
    this.hintText,
    this.readOnly = false,
    this.onTap,
    this.chipController,
  }) : super(key: key);

  final double? height;
  final double? width;
  final Color? chipColor;
  final TextStyle? textStyle;
  final String? chipUnit;
  final Widget? prefixIcon;
  final String? hintText;
  final bool readOnly;
  final Function()? onTap;
  final TextEditingController? chipController;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 30.h,
      width: width ?? 84.w,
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
              contentPadding: REdgeInsets.symmetric(horizontal: 2),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
            ),
            onTap: onTap,
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
            ],
          ),
        ),
      ]),
    );
  }
}

//Scaffold Toast
showScaffoldToast(
    {required BuildContext context,
    required String message,
    SnackBarAction? action}) {
  final scaffold = ScaffoldMessenger.of(context);
  scaffold.showSnackBar(
    SnackBar(
        backgroundColor: AcnooAppColors.k03,
        duration: Duration(milliseconds: 1500),
        content: Text(message),
        action: action),
  );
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
    String firstInitial = nameParts.isNotEmpty ? nameParts[0][0] : '';
    String lastInitial = nameParts.length > 1 ? nameParts.last[0] : '';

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
    required this.value,
    this.titleTextStyle,
    this.valueTextStyle,
    this.width = 151,
  }) : super(key: key);
  final double? width;
  final String title;
  final String value;
  final TextStyle? titleTextStyle;
  final TextStyle? valueTextStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSizedBox(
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
            child: Text(
              '$value',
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
    Key? key,
    required this.title,
    required this.value,
    required this.onChanged,
  }) : super(key: key);
  final String title;
  final RxBool value;
  final Function(bool) onChanged;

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
          Text(
            title,
            style: AcnooTextStyle.kSubtitleText,
          ),
          Obx(
            () => AcnooSwitch.medium(
              value: value.value,
              onChanged: onChanged,
              inactiveThumbColor: AcnooAppColors.kWhite,
              inactiveTrackColor: Color(0xff9F9F9F),
            ),
          )
        ],
      ),
    );
  }
}

//Customer Tile
class CustomerTile extends StatelessWidget {
  const CustomerTile({Key? key, required this.customer, this.onTap})
      : super(key: key);

  final AcnooDemoCustomer customer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: AcnooInitialsAvatar(fullName: customer.fullName),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            customer.fullName,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16.sp,
              color: Color(0xff22215B),
            ),
          ),
          Text(
            customer.balance!.toString(),
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16.sp,
              color: Color(0xff22215B),
            ),
          ),
        ],
      ),
      subtitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            customer.role,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 12.spMax,
              color: _getRoleColor(customer.role),
            ),
          ),
          Text(
            _getBalanceStatus(customer.balance!),
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 12.spMax,
              color: _getBalanceColor(customer.balance!),
            ),
          ),
        ],
      ),
      trailing: Icon(UniconsLine.angle_right),
    );
  }

  Color _getRoleColor(String role) {
    if (role == 'Retailer') return AcnooAppColors.k09;
    if (role == 'Wholesaler') return AcnooAppColors.k06;
    if (role == 'Supplier') return AcnooAppColors.kPrimary;
    return AcnooAppColors.k07;
  }

  Color _getBalanceColor(double balance) {
    if (balance < 700) return AcnooAppColors.k05;
    if (balance >= 700 && balance <= 1000) return AcnooAppColors.k09;
    return AcnooAppColors.k07;
  }

  String _getBalanceStatus(double balance) {
    if (balance < 700) return 'Due';
    if (balance >= 700 && balance <= 1000) return 'Paid';
    return 'Advanced';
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

//Online Store Product Card
class StoreProductCard extends StatelessWidget {
  const StoreProductCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 95.h,
      width: 320.w,
      padding: REdgeInsets.fromLTRB(8, 8, 10, 8),
      decoration: BoxDecoration(
        color: AcnooAppColors.kWhite,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AcnooAppColors.kLine),
      ),
      child: Row(
        children: [
          //Product Image
          Container(
            height: 74.h,
            width: 74.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  'assets/images/acnoo_assets/demo_product.png',
                ),
              ),
            ),
          ),
          RSizedBox.horizontal(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Product Name
                Text(
                  'Lapel Neck Blazer Dress',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                RSizedBox.vertical(4),

                //Price & Discount
                Row(
                  children: [
                    Text(
                      '\$500',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    RSizedBox.horizontal(4),
                    Text(
                      '\$550',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                        color: AcnooAppColors.kParagraphColor,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    RSizedBox.horizontal(4),
                    Text(
                      '-20',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k06,
                      ),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: 'In Stock: ',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                        children: [
                          TextSpan(
                            text: '500',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              color: AcnooAppColors.k09,
                            ),
                          )
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        AcnooSwitch.small(
                          value: true,
                          onChanged: (value) {},
                          customPadding: EdgeInsets.zero,
                        ),
                        RSizedBox.horizontal(4),
                        PopupMenuButton(
                          child: Icon(
                            MdiIcons.dotsVertical,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              child: Row(
                                children: [
                                  Icon(
                                    IconlyLight.edit,
                                    size: 16.spMax,
                                  ),
                                  RSizedBox.horizontal(8),
                                  Text(
                                    'Edit',
                                    style: AcnooTextStyle.kSubtitleText
                                        .copyWith(fontSize: 13.spMax),
                                  ),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              child: Row(
                                children: [
                                  Icon(
                                    MdiIcons.shareOutline,
                                    size: 16.spMax,
                                  ),
                                  RSizedBox.horizontal(8),
                                  Text(
                                    'Share',
                                    style: AcnooTextStyle.kSubtitleText
                                        .copyWith(fontSize: 13.spMax),
                                  ),
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ],
                )
              ],
            ),
          )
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
                    child: Text('Cancel'),
                  ),
                ),
                RSizedBox(width: 10),
                Expanded(
                  child: TextButton(
                    onPressed: onYes,
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Yes'),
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
              'End your Free plan',
              style: AcnooTextStyle.kHeadingText
                  .copyWith(fontSize: 24.sp, color: AcnooAppColors.k02),
            ),
            SizedBox(height: 12.h),
            Text(
              'Your Free Package is almost done, buy your next plan Thanks.',
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03),
            ),
            Padding(
              padding: REdgeInsets.only(top: 40),
              child: TextButton(
                onPressed: () => Get.toNamed('/subscription', arguments: false),
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text("Update Your Package"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
