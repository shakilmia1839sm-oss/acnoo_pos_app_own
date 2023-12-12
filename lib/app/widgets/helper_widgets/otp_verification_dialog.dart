import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:pinput/pinput.dart';

import '../constants.dart';

class AcnooOTPVerificationDialog extends StatefulWidget {
  const AcnooOTPVerificationDialog({
    super.key,
    required this.userIdentifier,
    this.onResend,
    required this.onVerify,
  });
  final String userIdentifier;

  final void Function()? onResend;
  final Future<String?> Function(String otpCode) onVerify;

  @override
  State<AcnooOTPVerificationDialog> createState() =>
      _AcnooOTPVerificationDialogState();
}

class _AcnooOTPVerificationDialogState
    extends State<AcnooOTPVerificationDialog> {
  //--------User Identifier Grabber--------//
  String _getIdentifier(String identifier) {
    if (identifier.isEmail) {
      return 'Email Address: $identifier';
    } else {
      return 'Phone Number: $identifier';
    }
  }
  //--------User Identifier Grabber--------//

  //--------OTP Form Props--------//
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _pinController = TextEditingController();
  //--------OTP Form Props--------//

  //--------Pin Input Field Theme--------//
  final _defaultPinTheme = PinTheme(
    height: 56,
    width: 46,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: AcnooAppColors.kWhite,
    ),
    textStyle: AcnooTextStyle.kSubtitleText.copyWith(
      fontSize: 18.spMax,
      fontWeight: FontWeight.w600,
      color: AcnooAppColors.kWhite,
    ),
  );
  //--------Pin Input Field Theme--------//

  //--------OTP Count Down--------//
  late Timer timer;
  int remainingSeconds = 180;
  void updateRemainingTime() {
    timer = Timer.periodic(
      Duration(seconds: 1),
      (timer) {
        if (remainingSeconds > 0) {
          remainingSeconds--;
          setState(() {});
        } else {
          timer.cancel();
        }
      },
    );
  }
  //--------OTP Count Down--------//

  String? _errorText;

  @override
  void initState() {
    updateRemainingTime();
    super.initState();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Dialog(
          backgroundColor: AcnooAppColors.kPrimary,
          insetPadding: const EdgeInsets.all(20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //-------Header------//
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Verification',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AcnooAppColors.kWhite,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close),
                      color: AcnooAppColors.kWhite,
                      visualDensity:
                          VisualDensity(horizontal: -4, vertical: -4),
                    )
                  ],
                ),
                //-------Header------//
                const Gap(10),

                //-------Body------//
                // Notify Text
                Flexible(
                  child: Text(
                    'Please enter the OTP from your registered ${_getIdentifier(widget.userIdentifier)}',
                    textAlign: TextAlign.left,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      color: AcnooAppColors.kWhite,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                const Gap(24),

                Form(
                  key: _formKey,
                  child: Align(
                    child: Pinput(
                      controller: _pinController,
                      length: 6,
                      defaultPinTheme: _defaultPinTheme,
                      errorText: _errorText,
                      forceErrorState: _errorText != null,
                      errorBuilder: (errorText, pin) => Container(
                        margin: EdgeInsets.only(top: 8 * 2),
                        padding: EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          color: AcnooAppColors.kWhite,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          errorText ?? '',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            color: AcnooAppColors.k06,
                          ),
                        ),
                      ),
                      onChanged: (value) => setState(() => _errorText = null),
                      focusedPinTheme: _defaultPinTheme.copyWith(
                        decoration: BoxDecoration(
                          color: AcnooAppColors.kStarColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      submittedPinTheme: _defaultPinTheme.copyWith(
                        decoration: BoxDecoration(
                          color: AcnooAppColors.kStarColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      errorPinTheme: _defaultPinTheme.copyWith(
                        decoration: BoxDecoration(
                          color: AcnooAppColors.kWhite,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red),
                        ),
                        textStyle: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18.spMax,
                          fontWeight: FontWeight.w600,
                          color: AcnooAppColors.k06,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter otp code";
                        } else if (value.length < 6) {
                          return "Please enter correct code";
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                const Gap(24),

                //Counter
                Flexible(
                  child: CircularPercentIndicator(
                    radius: (114 / 2),
                    lineWidth: 24 / 2,
                    percent: remainingSeconds / 180,
                    progressColor: Color(0xffED6254),
                    backgroundColor: AcnooAppColors.kWhite,
                    circularStrokeCap: CircularStrokeCap.round,
                    center: Text(
                      "${remainingSeconds}s",
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.kWhite,
                      ),
                    ),
                  ),
                ),
                //-------Body------//
                const Gap(32),

                //-------Action Button------//
                Row(
                  children: [
                    // Resend OTP / Cancel Button
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          if (remainingSeconds <= 0 &&
                              widget.onResend != null) {
                            timer.cancel();
                            remainingSeconds = 180;
                            updateRemainingTime();
                            widget.onResend?.call();
                          } else {
                            Navigator.pop(context);
                          }
                        },
                        style: AcnooButtonStyle.kOutlineButton.copyWith(
                          side: MaterialStateProperty.all<BorderSide?>(
                            BorderSide(color: AcnooAppColors.kWhite),
                          ),
                          foregroundColor: MaterialStateProperty.all<Color>(
                            AcnooAppColors.kWhite,
                          ),
                        ),
                        child: Text(
                          remainingSeconds <= 0 ? 'Resend' : 'Cancel',
                        ),
                      ),
                    ),
                    const Gap(16),

                    // Verify Button
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          FocusScope.of(context).unfocus();
                          if (_formKey.currentState!.validate()) {
                            setState(() => _errorText = null);
                            widget.onVerify.call(_pinController.text).then(
                                  (value) => setState(() => _errorText = value),
                                );
                          }
                        },
                        style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                          backgroundColor: MaterialStateProperty.all<Color>(
                            AcnooAppColors.kWhite,
                          ),
                          foregroundColor: MaterialStateProperty.all<Color>(
                            AcnooAppColors.k02,
                          ),
                        ),
                        child: Text('Verify'),
                      ),
                    ),
                  ],
                )
                //-------Action Button------//
              ],
            ),
          ),
        ),
      ),
    );
  }
}
