import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as path;
import 'package:unicons/unicons.dart';

import '../../core/helpers/extensions.dart';
import '../../services/storage_service/local_storage_service.dart';

class AcnooAppColors {
  static const k01 = Color(0xff567DF4);
  static const k02 = Color(0xff212121);
  static const k03 = Color(0xff8B8B9E);
  static const k04 = Color(0xffFFFFFF);
  static const k05 = Color(0xffFF8C34);
  static const k06 = Color(0xffF44236);
  static const k07 = Color(0xff9D31FF);
  static const kbg = Color(0xffF6F8FE);
  static const kbg2 = Color(0xffF7F7F7);
  static const kbg3 = Color(0xffEEF3FF);
  static const kLine = Color(0xffE6E6E9);
  static const k09 = Color(0xff23B100);
  static const k10 = Color(0xff00A6FE);

  static const kPrimary = k01;
  static const kWhite = Color(0xffffffff);
  static const kParagraphColor = Color(0xff656565);
  static const kDarkbg = Color(0xff06071B);
  static const kStarColor = Color(0xffE7A711);

  static const kMenuTitle = Color(0xff22215B);
  static const kTextFiledBorder = Color(0xffD7D9DE);
  static const kDividerBorder = Color(0xffD7D9DE);
}

//Acnoo Text Styles
class AcnooTextStyle {
  static final kHeadingText = TextStyle(
      fontFamily: 'Poppins', fontSize: 24.sp, fontWeight: FontWeight.bold);

  static final kSubtitleText = TextStyle(
      fontFamily: 'Poppins', fontSize: 16.sp, fontWeight: FontWeight.normal);

  static final kButtonText = TextStyle(
      fontFamily: 'Poppins', fontSize: 20.sp, fontWeight: FontWeight.w600);
}

//InputDecoration
class AcnooInputDecoration {
  static final kSearchTextField = InputDecoration(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(36),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(36),
      borderSide: BorderSide(color: AcnooAppColors.k03),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(36),
      borderSide: BorderSide(color: AcnooAppColors.kPrimary, width: 1.2),
    ),
  );

  static final kUnstyledTextField = InputDecoration(
    contentPadding: REdgeInsets.symmetric(horizontal: 2),
    border: InputBorder.none,
    focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: AcnooAppColors.kPrimary)),
    enabledBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: AcnooAppColors.k03),
    ),
    errorBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: AcnooAppColors.k06),
    ),
    focusedErrorBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: AcnooAppColors.k06),
    ),
  );
}

//Acnoo Button Styles
class AcnooButtonStyle {
  static final kPrimaryTextButton = ButtonStyle(
    textStyle: MaterialStateProperty.all(
        TextStyle(fontSize: 18.spMax, fontWeight: FontWeight.bold)),
    minimumSize:
        MaterialStateProperty.all(Size(ScreenUtil().screenWidth, 54.h)),
    backgroundColor: MaterialStateProperty.all(AcnooAppColors.kPrimary),
    foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
    shape: MaterialStateProperty.all(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
    ),
  );
  static final kSecondaryButton = ButtonStyle(
    textStyle: MaterialStateProperty.all(
      TextStyle(fontSize: 18.spMax, fontWeight: FontWeight.bold),
    ),
    foregroundColor: MaterialStateProperty.all(AcnooAppColors.kPrimary),
    minimumSize: MaterialStateProperty.all(
      Size(ScreenUtil().screenWidth, 54.h),
    ),
    shape: MaterialStateProperty.all(
      RoundedRectangleBorder(
        side: BorderSide(color: AcnooAppColors.kPrimary, width: 1.w),
        borderRadius: BorderRadius.circular(30),
      ),
    ),
  );

  static final kTertiaryButton = ButtonStyle(
    textStyle: MaterialStateProperty.all(
      TextStyle(fontSize: 18.spMax, fontWeight: FontWeight.bold),
    ),
    minimumSize:
        MaterialStateProperty.all(Size(ScreenUtil().screenWidth, 54.h)),
    foregroundColor: MaterialStateProperty.all(AcnooAppColors.k06),
    backgroundColor: MaterialStateProperty.all(
      AcnooAppColors.k06.withOpacity(0.1),
    ),
    shape: MaterialStateProperty.all(
      RoundedRectangleBorder(
        side: BorderSide(
          color: AcnooAppColors.k06,
          width: 1.25,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
    ),
  );

  static final kOutlineButton = OutlinedButton.styleFrom(
    textStyle: TextStyle(
      fontSize: 16.spMax,
      fontWeight: FontWeight.w500,
    ),
    foregroundColor: AcnooAppColors.kParagraphColor,
    minimumSize: Size(ScreenUtil().screenWidth, 54.h),
    shape: RoundedRectangleBorder(
      side: BorderSide(color: AcnooAppColors.kLine, width: 1.w),
      borderRadius: BorderRadius.circular(30),
    ),
  );
}

//Logo responsive resizing widget
class AcnooLogo {
  RxDouble logoHeight = 140.0.obs;
  RxDouble spacing = 100.0.obs;

  late StreamSubscription<bool> keyboardVisible;
  late KeyboardVisibilityController keyboardVisibilityController;
  void changeSize() {
    keyboardVisibilityController = KeyboardVisibilityController();
    //Update Keyboard Visibility Status
    keyboardVisible = keyboardVisibilityController.onChange.listen(
      (bool visible) {
        if (visible) {
          logoHeight.value = logoHeight.value * 0.70;
          spacing.value = 40;
        } else {
          logoHeight.value = 124;
          spacing.value = 100;
        }
      },
    );
  }
}

// Common Utils
class AcnooUtils {
  static final _box = Get.find<AcnooLocalStorageService>();
  static final _storageKeys = AcnooLocalStorageKeys();
  static String numberFormatter({
    String locale = "en_US",
    required num inputNumber,
    int decimalPlaces = 2, // Default to 2 decimal places
  }) {
    if (decimalPlaces < 0) {
      throw ArgumentError("Decimal places cannot be negative");
    }

    if (inputNumber <= 0) {
      return "0";
    }

    String pattern = "###,###";
    if (decimalPlaces > 0) {
      if (inputNumber % 1 == 0) {
        // If the number is an integer, don't show decimal places
        return NumberFormat(pattern, locale).format(inputNumber.toInt());
      } else {
        pattern += "." + "0" * decimalPlaces;
      }
    }

    return NumberFormat(pattern, locale).format(inputNumber);
  }

  //Handle converting image to base64 string
  static Future<String?> imageToBase64(File? image) async {
    if (image == null) return null;

    List<int> imageBytes = await image.readAsBytes();
    String base64Image = base64Encode(imageBytes);
    String fileExtension = path.extension(image.path).split('.').join();
    return "data:image/$fileExtension;base64," + base64Image;
  }

  static String? getNextInvoice(String? previousInvoice) {
    if (previousInvoice != null && previousInvoice.length >= 2) {
      var lastTwoChars = previousInvoice.substring(previousInvoice.length - 2);
      var d = int.tryParse(lastTwoChars);

      if (d != null) {
        // Increment the value of d by 1
        d = (d + 1) % 100; // Ensure it stays within two digits

        // Replace the last two digits in the previous invoice number
        var newInvoiceNumber =
            '${previousInvoice.substring(0, previousInvoice.length - 2)}${d.toString().padLeft(2, '0')}';
        return newInvoiceNumber;
      }
    }

    return null;
  }

  static void clearIfZero(TextEditingController targetController) {
    num? _value = num.tryParse(targetController.text);
    if (_value != null) {
      if (_value <= 0) {
        targetController.clear();
        return;
      }
    }
    return;
  }

  static String get businessCurrency {
    final _data = _box.readData(_storageKeys.businessCurrency);
    if (_data != null && _data is String) {
      final _currency = jsonDecode(_data);
      return (_currency?['symbol'] as String?) ?? '';
    }
    return '';
  }

  static String getPartyType(String? partyType) {
    return switch (partyType) {
      "1" => "Supplier",
      "2" => "Dealer",
      "3" => "Retailer",
      "4" => "Wholesaler",
      _ => "N/A"
    };
  }

  static Color getPartyRoleColor(String? role) {
    return switch (role) {
      'Supplier' || '1' => AcnooAppColors.kPrimary,
      'Dealer' || '2' => AcnooAppColors.k07,
      'Retailer' || '3' => AcnooAppColors.k09,
      'Wholesaler' || '4' => AcnooAppColors.k06,
      _ => Colors.black,
    };
  }

  static String getPaymentType(dynamic id) {
    return switch (id.toString().trim()) {
      "1" => "Cash",
      "2" => "Bank",
      "3" => "Cheque",
      "4" => "Mobile Banking",
      "5" => "Loan",
      "6" => "Due",
      "7" => "Wallet",
      "8" => "Credit",
      _ => id.toString().trim().toTitleCase,
    };
  }

  static void changeDeviceOrientation(
    BuildContext context, [
    DeviceOrientation orientation = DeviceOrientation.portraitUp,
  ]) async {
    final _mq = MediaQuery.of(context);

    if (_mq.orientation == Orientation.landscape) {
      return await SystemChrome.setPreferredOrientations([orientation]);
    }
  }
}

// Global Spacing
class AcnooGlobalSpacing {
  static final double screeXPadding = 12.0;
  static final double screeYPadding = 16.0;
}

// Dropdown Decoration
class AcnooDropdownStyle {
  // Button Style
  static final ButtonStyleData buttonStyle = ButtonStyleData(width: 0);

  // Dropdown Style
  static final DropdownStyleData dropdownStyle = DropdownStyleData(
    maxHeight: 300,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
  );

  // Icon Style
  static final IconStyleData iconStyle = IconStyleData(
    icon: Icon(UniconsLine.angle_down),
  );

  // Menu Style
  static final MenuItemStyleData menuItemStyle = MenuItemStyleData(
    selectedMenuItemBuilder: (context, child) => DecoratedBox(
      decoration: BoxDecoration(
        color: AcnooAppColors.kPrimary.withOpacity(0.125),
      ),
      child: child,
    ),
  );

  // Text Style
  static final textStyle = AcnooTextStyle.kSubtitleText.copyWith(
    fontSize: 16,
    color: AcnooAppColors.k02,
  );

  //
  static DropdownMenuItem<T> firstItem<T>({
    required String title,
    required String actionTitle,
    void Function()? onTap,
    dynamic value = null,
    bool enabled = false,
  }) {
    return DropdownMenuItem(
      value: value,
      enabled: enabled,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16,
              color: AcnooAppColors.k03,
            ),
          ),
          Text.rich(
            TextSpan(
              text: actionTitle,
              recognizer: TapGestureRecognizer()..onTap = onTap,
            ),
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 14,
              color: AcnooAppColors.kPrimary,
            ),
          )
        ],
      ),
    );
  }
}
