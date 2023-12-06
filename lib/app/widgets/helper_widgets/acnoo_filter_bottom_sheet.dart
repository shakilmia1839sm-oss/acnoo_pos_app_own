import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../constants.dart';

class AcnooFilterBottomSheet extends StatefulWidget {
  const AcnooFilterBottomSheet({
    super.key,
    required this.filters,
    this.selectedValue,
    required this.onChanged,
  });

  final List<AcnooCustomFilters> filters;

  final String? selectedValue;
  final ValueChanged<List<AcnooCustomFilters>?> onChanged;

  @override
  State<AcnooFilterBottomSheet> createState() => __FilterBottomSheetState();
}

class __FilterBottomSheetState extends State<AcnooFilterBottomSheet> {
  List<AcnooCustomFilters> _filters = [];

  @override
  void initState() {
    super.initState();
    _filters.clear();

    // widget.filters.forEach((element) {
    //   _filters.add(element);
    // });

    _filters.addAll(widget.filters);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    print('Dispose Called');
    _filters.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: REdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filter'),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.close),
              )
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              children: [
                ...List.generate(
                  _filters.length,
                  (filterCount) {
                    final _filter = _filters[filterCount];

                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: filterCount + 1 == _filters.length ? 0 : 24,
                      ),
                      child: DropdownButtonFormField2(
                        buttonStyleData: ButtonStyleData(width: 0),
                        decoration: InputDecoration(
                          labelText: _filter.title,
                        ),
                        items: List.generate(_filter.filters.length, (mIndex) {
                          final _dropdownItem =
                              _filter.filters.entries.toList()[mIndex];
                          return DropdownMenuItem(
                            child: Text(_dropdownItem.key),
                            value: _dropdownItem.value,
                          );
                        }),
                        value: _filter.selectedValue,
                        onChanged: (value) {
                          for (var e in _filters) {
                            if (e.title == _filter.title) {
                              e.selectedValue = value;
                              break;
                            }
                          }

                          // _filters.forEach((element) {
                          //   if (element.title == _filter.title) {
                          //     element.selectedValue = value;
                          //     return;
                          //   }
                          // });
                          // var _item = _filters.firstWhere(
                          //   (element) => element.title == _filter.title,
                          // );
                          // _item.selectedValue = value;
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),

        //Action Buttons
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              //Cancel Button
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: AcnooButtonStyle.kTertiaryButton,
                  child: Text('Cancel'),
                ),
              ),
              const Gap(18),

              //Apply Button
              Expanded(
                child: TextButton(
                  onPressed: () {
                    widget.onChanged(_filters);
                    Navigator.pop(context);
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Apply'),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}

class AcnooCustomFilters {
  final String title;
  final Map<String, dynamic> filters;
  dynamic selectedValue;

  AcnooCustomFilters({
    required this.title,
    required this.filters,
    this.selectedValue,
  });
}
