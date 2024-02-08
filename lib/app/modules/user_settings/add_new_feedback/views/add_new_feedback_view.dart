import 'package:dotted_border/dotted_border.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';

import '../controllers/add_new_feedback_controller.dart';
import '../../../../widgets/common_widgets.dart';

class AddNewFeedbackView extends StatelessWidget {
  const AddNewFeedbackView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewFeedbackController>(
      init: AddNewFeedbackController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Add New Feedback'),
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Description',
                        hintText: 'Enter description',
                      ),
                      maxLines: 3,
                    ),
                    const Gap(20),
                    Text.rich(
                      TextSpan(
                        text: 'Document ',
                        children: [
                          TextSpan(
                            text: '(Upload jpg, png, pdf)',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AcnooAppColors.kParagraphColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                          )
                        ],
                      ),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AcnooAppColors.k02,
                          ),
                    ),
                    const Gap(12),
                    DottedBorder(
                      radius: Radius.circular(4),
                      color: AcnooAppColors.kLine,
                      child: Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Icon(
                          FeatherIcons.camera,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            color: AcnooAppColors.kWhite,
            child: TextButton(
              onPressed: () {},
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Send'),
            ),
          ),
        ),
      ),
    );
  }
}
