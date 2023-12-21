import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../constants.dart';

class AcnooLoadingWidget extends StatelessWidget {
  const AcnooLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LoadingAnimationWidget.flickr(
            leftDotColor: AcnooAppColors.kPrimary,
            rightDotColor: AcnooAppColors.k05,
            size: 60,
          ),
          Text(
            "Loading...",
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16,
              color: AcnooAppColors.kWhite,
            ),
          ),
        ],
      ),
    );
  }
}
