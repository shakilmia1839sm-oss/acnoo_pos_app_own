import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AcnooNoInternetDialog extends StatelessWidget {
  const AcnooNoInternetDialog({super.key, this.onRetry});

  final void Function()? onRetry;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        title: Container(
          height: 92,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/acnoo_assets/no_internet.png'),
            ),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No Internet',
              style: AcnooTextStyle.kHeadingText.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Gap(8),
            Text(
              'No Internet connection. Make sure Wi-Fi or cellular data is turned on, then try again',
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText.copyWith(
                color: Color(0xff525252),
              ),
            )
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          SizedBox.fromSize(
            size: Size(183, 48),
            child: TextButton(
              onPressed: onRetry,
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Retry'),
            ),
          ),
        ],
        actionsPadding: EdgeInsets.only(bottom: 20),
      ),
    );
  }
}
