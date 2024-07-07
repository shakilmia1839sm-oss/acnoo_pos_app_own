import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../services/language/lang_keys.dart';
import '../constants.dart';

class AcnooFilterBottomSheet<T> extends StatefulWidget {
  const AcnooFilterBottomSheet({
    super.key,
    required this.filters,
    this.selectedValues,
    required this.onChanged,
  });

  final List<AcnooCustomFilters<T>> filters;
  final Map<String, dynamic>? selectedValues;

  final ValueChanged<Map<String, dynamic>?> onChanged;

  @override
  State<AcnooFilterBottomSheet> createState() =>
      _AcnooFilterBottomSheetState<T>();
}

class _AcnooFilterBottomSheetState<T> extends State<AcnooFilterBottomSheet> {
  Map<String, dynamic> _selectedValue = {};

  void _addfFilterValues(List<AcnooCustomFilters<T>> items) {
    for (var _fFilter in items) {
      if (!_selectedValue.containsKey(_fFilter.keyName)) {
        _selectedValue.addEntries([MapEntry(_fFilter.keyName, null)]);
      }
    }
  }

  @override
  void initState() {
    _addfFilterValues(widget.filters as List<AcnooCustomFilters<T>>);

    if (widget.selectedValues != null) {
      _selectedValue.addAll(widget.selectedValues!);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext bsContext) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return Column(
      children: [
        // Bottom Sheet Header
        Container(
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AcnooAppColors.kLine,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(bsContext),
                icon: Icon(Icons.close),
                visualDensity: const VisualDensity(
                  horizontal: -4,
                  vertical: -4,
                ),
              )
            ],
          ),
        ),

        // Filters
        Expanded(
          child: Padding(
            padding: REdgeInsets.fromLTRB(
              _screenXPadding,
              20,
              _screenXPadding,
              12,
            ),
            child: widget.filters.isEmpty
                ? Center(
                    child: Text(
                      LangKeys.noFilterAdded.tr,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 18.sp,
                      ),
                    ),
                  )
                : Column(
                    children: List.generate(
                      widget.filters.length,
                      (filtersIndex) {
                        final filters = widget.filters[filtersIndex];

                        return Padding(
                          padding: REdgeInsets.only(
                            bottom: filtersIndex + 1 == widget.filters.length
                                ? 0
                                : 16,
                          ),
                          child: DropdownButtonFormField2<T>(
                            style: AcnooDropdownStyle.textStyle,
                            iconStyleData: AcnooDropdownStyle.iconStyle,
                            buttonStyleData: AcnooDropdownStyle.buttonStyle,
                            dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                            menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                            decoration: InputDecoration(
                              labelText: filters.title,
                            ),
                            hint: filters.hintText != null
                                ? Text(filters.hintText!)
                                : null,
                            value: _selectedValue[filters.keyName],
                            items: List.generate(
                              filters.filterItems.length,
                              (index) {
                                final DropdownMenuItem<T> _item = filters
                                    .filterItems[index] as DropdownMenuItem<T>;
                                return _item;
                              },
                            ),
                            onChanged: (value) => setState(
                              () => _selectedValue[filters.keyName] = value,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ),

        //Action Buttons
        Padding(
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: _screenYPadding,
          ),
          child: Row(
            children: [
              //Cancel Button
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: AcnooButtonStyle.kTertiaryButton,
                  child: Text(LangKeys.cancel.tr),
                ),
              ),
              const RSizedBox(width: 18),

              //Apply Button
              Expanded(
                child: TextButton(
                  onPressed: () {
                    widget.onChanged(_selectedValue);
                    Navigator.pop(context);
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text(LangKeys.apply.tr),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}

class AcnooCustomFilters<T> {
  final String? title;
  final String? hintText;
  final String keyName;
  final List<DropdownMenuItem<T>> filterItems;
  AcnooCustomFilters({
    required this.title,
    this.hintText,
    required this.keyName,
    required this.filterItems,
  });
}
