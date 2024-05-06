import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../widgets/common_widgets.dart';
import '../controllers/terms_conditions_controller.dart';

class TermsConditionsView extends StatelessWidget {
  const TermsConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TermsConditionsController>(
      init: TermsConditionsController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;
          return Scaffold(
            appBar: AppBar(title: const Text('Terms & Conditions')),
            body: AcnooScaffoldContainer(
              child: controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: EdgeInsets.all(20.fWidth(_size)),
                      child: Html(
                        data: controller.htmlData,
                        onLinkTap: (url, attributes, element) =>
                            controller.launchURL(url),
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
