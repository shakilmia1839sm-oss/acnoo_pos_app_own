import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class CustomVariationFields extends StatelessWidget {
  const CustomVariationFields({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField2(
            items: [],
          ),
        ),
      ],
    );
  }
}
