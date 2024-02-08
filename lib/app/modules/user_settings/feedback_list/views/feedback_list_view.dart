import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/feedback_list_controller.dart';

class FeedbackListView extends StatelessWidget {
  const FeedbackListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<FeedbackListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Feedback List'),
        ),
        body: AcnooScaffoldContainer(
          child: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: 10,
            itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Material(
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) => __FeedbackDetailsDialog(),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: AcnooAppColors.kLine),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          child: Text(
                            "Magnam eius distinctio delectus delectus sint tempora a facilis id. In aut ad officiis. Iusto dignissimos amet sed odit.",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        const Gap(8),

                        // Provided Images
                        Visibility(
                          visible: index % 3 == 0,
                          child: Wrap(
                            children: List.generate(
                              2,
                              (index) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: Container(
                                  height: 44,
                                  width: 44,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: AcnooAppColors.kLine),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Time & Action
                        const Gap(8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                '25 Nov 2024 - 10:30PM',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            Flexible(
                              child: Text.rich(
                                TextSpan(text: 'View Reply'),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: AcnooAppColors.kPrimary),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () => Get.toNamed('/add-new-feedback'),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Add New Feedback'),
          ),
        ),
      ),
    );
  }
}

class __FeedbackDetailsDialog extends StatelessWidget {
  const __FeedbackDetailsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dialog Header
              Container(
                padding: const EdgeInsets.only(bottom: 5),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AcnooAppColors.kLine),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'View Details',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    InkResponse(
                      onTap: () => Navigator.pop(context),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: AcnooAppColors.kbg,
                        foregroundColor: AcnooAppColors.k02,
                        child: Icon(Icons.close, size: 20),
                      ),
                    )
                  ],
                ),
              ),

              //---------------------Content---------------------//
              // Date

              __buildInfoSection(
                context,
                title: "Date",
                value: "25 Nov 2024 - 10:30PM",
              ),
              const Gap(16),

              // Description
              __buildInfoSection(
                context,
                title: "Description",
                value:
                    "Please help me, how to add product with Procut variation color, size, and others",
              ),
              const Gap(16),

              // Reply
              __buildInfoSection(
                context,
                title: "Reply",
                value: "Your can see our YouTube Video ",
              ),
              const Gap(16),

              // Image
              Flexible(
                child: Text(
                  "Image",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
              ),
              const Gap(2),

              Flexible(
                child: Wrap(
                  children: List.generate(
                    2,
                    (index) => Wrap(
                      children: List.generate(
                        2,
                        (index) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Container(
                            height: 44,
                            width: 44,
                            decoration: BoxDecoration(
                              border: Border.all(color: AcnooAppColors.kLine),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget __buildInfoSection(
    BuildContext context, {
    required String title,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AcnooAppColors.kParagraphColor,
                ),
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }
}
