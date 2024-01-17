import 'package:flutter/material.dart';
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
}
