import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../controllers/about_us_controller.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../../core/helpers/extensions.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AboutUsController>(
      init: AboutUsController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(title: const Text('About Us')),
            body: AcnooScaffoldContainer(
              child: controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: EdgeInsets.all(20.fWidth(_size)),
                      child: Html(
                        onLinkTap: (url, attributes, element) =>
                            controller.launchURL(url),
                        data: controller.htmlData,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
