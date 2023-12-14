import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

final commonIconStyle = IconStyleData(
  icon: Icon(FeatherIcons.chevronDown),
  iconSize: 16,
);

final commonTextStyle = AcnooTextStyle.kSubtitleText.copyWith(
  fontSize: 12.sp,
  color: AcnooAppColors.k02,
);

final OutlineInputBorder commonEnabledBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(0),
  borderSide: BorderSide(color: AcnooAppColors.kLine),
);
final OutlineInputBorder commonFocusedBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(0),
  borderSide: BorderSide(
    color: AcnooAppColors.kPrimary,
    width: 1.5,
  ),
);
final OutlineInputBorder commonErrorBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(0),
  borderSide: BorderSide(
    color: AcnooAppColors.k06,
    width: 1.5,
  ),
);
final OutlineInputBorder commonFocusedErrorBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(0),
  borderSide: BorderSide(
    color: AcnooAppColors.kPrimary,
    width: 1.5,
  ),
);