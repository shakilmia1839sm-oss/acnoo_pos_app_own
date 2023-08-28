import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/constants.dart';

class TransactionInfoWidget extends StatelessWidget {
  const TransactionInfoWidget({
    Key? key,
    required this.status,
  }) : super(key: key);

  final String status;

  @override
  Widget build(BuildContext context) {
    List<String> popupButtonActions = [
      "Received ",
      "Return ",
      "Edit",
      "Delete",
    ];
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AcnooAppColors.kLine,
            width: 1.2,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Payment Status
              Container(
                padding: REdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: switch (status) {
                    'Paid' => AcnooAppColors.k09.withOpacity(0.1),
                    'Unpaid' || 'Due' => AcnooAppColors.k06.withOpacity(0.1),
                    'Return' => AcnooAppColors.k07.withOpacity(0.1),
                    _ => AcnooAppColors.k09.withOpacity(0.1)
                  },
                ),
                child: Text(
                  status,
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 10.spMax,
                    color: switch (status) {
                      'Paid' => AcnooAppColors.k09,
                      'Unpaid' || 'Due' => AcnooAppColors.k06,
                      'Return' => AcnooAppColors.k07,
                      _ => AcnooAppColors.k09
                    },
                  ),
                ),
              ),
              RSizedBox(height: 8),

              Text(
                'Total : \$2000',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
              RSizedBox(height: 4),
              Text(
                'Paid : \$1500',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
              RSizedBox(height: 4),
              Text(
                status == 'Return' ? 'Return: \$500' : 'Due: \$500',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                  fontWeight: FontWeight.w500,
                  color: status == "Return"
                      ? AcnooAppColors.k06
                      : AcnooAppColors.k05,
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '#21546',
                style:
                    AcnooTextStyle.kSubtitleText.copyWith(fontSize: 13.spMax),
              ),
              RSizedBox(height: 8),
              Text(
                '30 Oct 2023\n12:00 PM',
                textAlign: TextAlign.end,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
              RSizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.print,
                    size: 24.spMax,
                    color: AcnooAppColors.k03,
                  ),
                  RSizedBox(width: 20),
                  Icon(
                    MdiIcons.share,
                    size: 24.spMax,
                    color: AcnooAppColors.k03,
                  ),
                  RSizedBox(width: 16),
                  PopupMenuButton(
                    child: Icon(MdiIcons.dotsVertical,
                        color: AcnooAppColors.k03, size: 24.spMax),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4)),
                    itemBuilder: (context) => popupButtonActions
                        .map(
                          (e) => PopupMenuItem(
                            child: Text(e),
                          ),
                        )
                        .toList(),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
