import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

import '../../../../../../widgets/constants.dart';

class CustomTable extends StatelessWidget {
  const CustomTable({
    super.key,
    this.productNames,
    this.quantities,
    this.unitPrices,
  });
  final List<String?>? productNames;
  final List<num>? quantities;
  final List<num>? unitPrices;

  @override
  Widget build(BuildContext context) {
    int itemCount = productNames?.length ?? 2;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        //Serial No
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              'SL',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Gap(8),
            ...List.generate(
              itemCount,
              (index) => Text(
                "${index + 1}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12,
                ),
              ),
            )
          ],
        ),

        //Product Name
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              'Product Name',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Gap(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                productNames?[index] ?? "Pen",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12,
                ),
              ),
            )
          ],
        ),

        //Quantity
        Column(
          children: [
            //Title
            Text(
              'QTY',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Gap(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                "${quantities?[index] ?? '0'}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12,
                ),
              ),
            )
          ],
        ),

        //Unit Price
        Column(
          children: [
            //Title
            Text(
              'U. PRICE',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Gap(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                '${AcnooUtils.businessCurrency}${unitPrices?[index].toStringAsFixed(2) ?? "0"}',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
            )
          ],
        ),

        //Total Price
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            //Title
            Text(
              'TOTAL',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Gap(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                '${AcnooUtils.businessCurrency}${((unitPrices?[index] ?? 0) * (quantities?[index] ?? 0)).toStringAsFixed(2)}',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}
