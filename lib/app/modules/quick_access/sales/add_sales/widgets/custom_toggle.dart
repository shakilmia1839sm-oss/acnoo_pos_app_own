import 'package:flutter/material.dart';

import '../../../../../widgets/constants.dart';

class AcnooCustomToggle extends StatefulWidget {
  const AcnooCustomToggle({
    super.key,
    required this.values,
    required this.selectedValue,
    required this.onChanged,
  });
  final List<String> values;
  final String selectedValue;
  final void Function(String value) onChanged;

  @override
  State<AcnooCustomToggle> createState() => _AcnooCustomToggleState();
}

class _AcnooCustomToggleState extends State<AcnooCustomToggle> {
  String _selectedValue = '';

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mounted ? setState(() => _selectedValue = widget.selectedValue) : null;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return DecoratedBox(
          decoration: BoxDecoration(
            color: AcnooAppColors.kWhite,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AcnooAppColors.kLine,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: widget.values
                  .map(
                    (value) => Expanded(
                      child: InkWell(
                        onTap: () {
                          setState(() => _selectedValue = value);
                          widget.onChanged(_selectedValue);
                        },
                        child: Container(
                          height: _size.height,
                          width: (_size.width - 8) / 2,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: _selectedValue == value
                                ? AcnooAppColors.kPrimary
                                : null,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            value,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: _selectedValue == value
                                      ? AcnooAppColors.kWhite
                                      : Color(0xff7D7D7D),
                                ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        );
      },
    );
  }
}
