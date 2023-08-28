import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/constants.dart';

class TransactionInfoWidget extends StatelessWidget {
  const TransactionInfoWidget({
    Key? key,
    required this.status,
    this.customerName,
  }) : super(key: key);

  final String status;
  final String? customerName;

  @override
  Widget build(BuildContext context) {
    List<String> popupButtonActions = [
      "Received ",
      "Return ",
      "Edit",
      "Delete",
    ];
    return Container(
      padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //Customer Info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Customer Name
              customerName == null
                  ? SizedBox.shrink()
                  : Text(
                      customerName ?? '',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
              RSizedBox.vertical(4),

              //Payment Status
              Container(
                padding: REdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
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
                    letterSpacing: 0.2,
                    color: switch (status) {
                      'Paid' => AcnooAppColors.k09,
                      'Unpaid' || 'Due' => AcnooAppColors.k06,
                      'Return' => AcnooAppColors.k07,
                      _ => AcnooAppColors.k09
                    },
                  ),
                ),
              ),
              RSizedBox.vertical(8),

              //Total Amount
              Text(
                'Total  : \$2,000',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
              RSizedBox.vertical(2),

              //Paid Amount
              Text(
                'Paid : \$1500',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
              RSizedBox.vertical(2),

              //Due / Return Amount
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

          //Transaction Info
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //Transaction ID
              Text(
                '#21546',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                ),
              ),
              RSizedBox.vertical(5),

              //Transaction Date & Time
              Text(
                '30 oct 2022\n12:000 PM',
                textAlign: TextAlign.end,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.spMax,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
              RSizedBox.vertical(customerName == null ? 8 : 22),

              //Action Buttons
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
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
