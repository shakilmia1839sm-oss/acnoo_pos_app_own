import 'package:flutter/widgets.dart';

import '../helpers/extensions.dart';

class AcnooCalculation {
  num handleFlatPercent(
    TextEditingController cashController,
    TextEditingController percentController, {
    bool isPercent = true,
    bool hasPercentLimit = false,
    required num baseAmount,
  }) {
    if (baseAmount == 0) {
      cashController.clear();
      percentController.clear();
      return 0;
    }

    num _cash = num.tryParse(cashController.text.removeComma) ?? 0;
    num _percent = num.tryParse(percentController.text.removeComma) ?? 0;

    if (!hasPercentLimit &&
        (_cash > baseAmount || _percent > 100 || _percent < 0)) {
      cashController.clear();
      percentController.clear();
      return 0;
    }

    if (isPercent) {
      num _cashAmount = (_percent * baseAmount) / 100;
      cashController.text = _cashAmount.addCommaSeparator;
      return _cashAmount;
    } else {
      num _percentAmount = (_cash / baseAmount) * 100;
      percentController.text = _percentAmount.addCommaSeparator;
      return _cash;
    }
  }
}
