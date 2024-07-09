import 'package:flutter/material.dart';

import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/terms_conditions_controller.dart';

class TermsConditionsView extends StatelessWidget {
  const TermsConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<TermsConditionsController>(
      init: TermsConditionsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: const Text('Terms & Conditions')),
        body: AcnooScaffoldContainer(
          child: controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: REdgeInsets.symmetric(
                    horizontal: _screenXPadding,
                    vertical: _screenYPadding,
                  ),
                  child: Html(
                    data: controller.htmlData,
                    onLinkTap: (url, attributes, element) =>
                        controller.launchURL(url),
                  ),
                ),
        ),
      ),
    );
  }
}
