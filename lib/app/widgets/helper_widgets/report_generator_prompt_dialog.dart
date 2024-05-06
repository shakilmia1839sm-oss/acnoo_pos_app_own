import 'package:flutter/material.dart';

import '../constants.dart';

class ReportGenPromptDialog extends StatelessWidget {
  const ReportGenPromptDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return AlertDialog(
          actionsOverflowDirection: VerticalDirection.down,
          actions: [
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: AcnooButtonStyle.kTertiaryButton,
                    child: Text('Cancel'),
                  ),
                ),
                SizedBox(width: _size.width * 0.025),
                Expanded(
                  child: TextButton(
                    onPressed: () {},
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Confirm'),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }
}
