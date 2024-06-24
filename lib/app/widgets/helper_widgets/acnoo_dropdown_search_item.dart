import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:searchfield/searchfield.dart';

import '../constants.dart';

class AcnooDropdownSearchItem<T> {
  static SearchFieldListItem<T> firstItem<T>(
      {required String title, String? subTitle, void Function()? onTap}) {
    return SearchFieldListItem<T>(
      '',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Title
            Text(
              title,
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.k02,
              ),
            ),

            // Sub Title & Action
            InkWell(
              onTap: onTap,
              child: Row(
                children: [
                  Icon(
                    Icons.add_circle,
                    color: AcnooAppColors.kPrimary,
                    size: 20,
                  ),
                  const Gap(4),
                  Text(
                    subTitle ?? '',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AcnooAppColors.kPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      item: null,
    );
  }

  static SearchFieldListItem<T> otherItems<T>({
    required String searchKey,
    required Text leadingTitle,
    Text? leadingSubtitle,
    Text? tralingTitle,
    Text? tralingSubtitle,
    T? item,
  }) {
    return SearchFieldListItem<T>(
      searchKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Leading
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Leading Title
                leadingTitle,
                const Gap(4),
                // Leading Sub Title
                leadingSubtitle ?? SizedBox.shrink(),
              ],
            ),

            // Traling
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Traling Title
                tralingTitle ?? SizedBox.shrink(),
                const Gap(4),

                // Traling Sub Title
                tralingSubtitle ?? SizedBox.shrink(),
              ],
            )
          ],
        ),
      ),
      item: item,
    );
  }

  static SearchFieldListItem<T> lastItem<T>() {
    return SearchFieldListItem<T>(
      '',
    );
  }

  static Widget emptyItem({
    required String notFoundText,
    void Function()? onTrailingTap,
    String? trailingText,
    bool showAddNew = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            notFoundText,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AcnooAppColors.k02,
            ),
          ),
          if (showAddNew)
            InkWell(
              onTap: onTrailingTap,
              child: Row(
                children: [
                  Icon(
                    Icons.add_circle,
                    color: AcnooAppColors.kPrimary,
                    size: 20,
                  ),
                  SizedBox(width: 4),
                  Text(
                    trailingText ?? 'Add New',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AcnooAppColors.kPrimary,
                    ),
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }

  static SearchFieldListItem<T> productItems<T>({
    required String searchKey,
    required Text productName,
    String? color,
    String? size,
    String? weight,
    String? capacity,
    String? productType,
    Text? stockQuantity,
    String? purchasePrice,
    String? salePrice,
    T? item,
  }) {
    return SearchFieldListItem<T>(
      searchKey,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;
          return Padding(
            padding: REdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(flex: 8, child: productName),
                    Flexible(flex: 4, child: stockQuantity ?? SizedBox.shrink())
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: {
                    'Purchase': "${AcnooUtils.businessCurrency}$purchasePrice",
                    'Sale': "${AcnooUtils.businessCurrency}$salePrice",
                  }
                      .entries
                      .map(
                        (e) => Flexible(
                          child: Text.rich(
                            TextSpan(
                              text: e.key + " : ",
                              children: [TextSpan(text: e.value)],
                            ),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 13,
                                  color: AcnooAppColors.k02,
                                ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                Expanded(
                  child: Wrap(
                    children: [
                      ...{
                        'Color': color,
                        'Size': size,
                        'Weight': weight,
                        'Capacity': capacity,
                        'Type': productType,
                      }.entries.map(
                            (v) => v.value == null
                                ? SizedBox.shrink()
                                : SizedBox(
                                    width: (_size.width / 3) -
                                        (_size.width * 0.024),
                                    child: Text.rich(
                                      TextSpan(
                                        text: '${v.key} : ',
                                        children: [
                                          TextSpan(
                                            text: v.value ?? 'N/A',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontSize: 13,
                                                  color: AcnooAppColors.k02,
                                                ),
                                          ),
                                        ],
                                      ),
                                      maxLines: 1,
                                      textAlign: TextAlign.start,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontSize: 13,
                                            color:
                                                AcnooAppColors.kParagraphColor,
                                          ),
                                    ),
                                  ),
                          ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
      item: item,
    );
  }
}
