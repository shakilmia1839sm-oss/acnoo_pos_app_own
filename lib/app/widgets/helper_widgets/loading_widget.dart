import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../constants.dart';

class AcnooLoadingWidget extends StatelessWidget {
  const AcnooLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.inkDrop(
        color: AcnooAppColors.kPrimary,
        size: 50,
      ),
    );
  }
}
