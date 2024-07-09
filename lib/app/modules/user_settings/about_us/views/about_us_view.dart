import 'package:flutter/material.dart';

import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/about_us_controller.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<AboutUsController>(
      init: AboutUsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: const Text('About Us')),
        body: AcnooScaffoldContainer(
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: REdgeInsets.symmetric(
                    horizontal: _screenXPadding,
                    vertical: _screenYPadding,
                  ),
                  child: Html(
                    onLinkTap: (url, attributes, element) =>
                        controller.launchURL(url),
                    data: controller.htmlData,
                  ),
                ),
        ),
      ),
    );
  }
}
