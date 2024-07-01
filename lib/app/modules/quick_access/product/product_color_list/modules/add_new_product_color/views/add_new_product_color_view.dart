import 'package:colornames/colornames.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../controllers/add_new_product_color_controller.dart';

class AddNewProductColorView extends StatelessWidget {
  const AddNewProductColorView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductColorController>(
      init: AddNewProductColorController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? LangKeys.editColor.tr : LangKeys.addNewColor.tr),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(24),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  // Color Name Field
                  TextFormField(
                    controller: controller.colorNameController,
                    decoration: InputDecoration(
                      labelText: LangKeys.colorName.tr,
                      hintText: LangKeys.enterColorName.tr,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return LangKeys.pleaseEnterColorName.tr;
                      }
                      return null;
                    },
                  ),
                  const RSizedBox(height: 20),

                  // Hex Code Field
                  TextFormField(
                    controller: controller.hexCodeController,
                    decoration: InputDecoration(
                      labelText: LangKeys.hexCode.tr,
                      hintText: LangKeys.enterHexCode.tr,
                      suffixIcon: IconButton(
                        onPressed: () {
                          FocusManager.instance.primaryFocus?.unfocus();
                          showDialog(
                            context: context,
                            builder: (popupContext) {
                              final _hexColor = int.tryParse(
                                controller.hexCodeController.text.trim(),
                                radix: 16,
                              );
                              final _selectedColor = Color(
                                0xff000000 + (_hexColor ?? 0),
                              );
                              return __buildPickerDialog(
                                popupContext,
                                selectedColor: _selectedColor,
                                onColorChanged: (value) {
                                  controller.colorNameController.text =
                                      value.colorName;
                                  controller.hexCodeController.text = value.hex;
                                },
                              );
                            },
                          );
                        },
                        icon: Icon(MdiIcons.eyedropper),
                        visualDensity: VisualDensity(
                          horizontal: -4,
                          vertical: -4,
                        ),
                      ),
                    ),
                  ),
                  const RSizedBox(height: 30),

                  // Submit Button
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();
                        !controller.isEditMode
                            ? controller.addColor()
                            : controller.editColor();
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text(controller.isEditMode ? LangKeys.update.tr : LangKeys.save.tr),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget __buildPickerDialog(
    BuildContext popupContext, {
    Color? selectedColor,
    required void Function(Color value) onColorChanged,
  }) {
    Color _tempColor = Colors.blue;
    return AlertDialog(
      insetPadding: REdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: EdgeInsets.zero,
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ColorPicker(
              pickersEnabled: const <ColorPickerType, bool>{
                ColorPickerType.both: true,
                ColorPickerType.primary: false,
                ColorPickerType.accent: false,
                ColorPickerType.wheel: true,
              },
              pickerTypeLabels: const <ColorPickerType, String>{
                ColorPickerType.wheel: 'Custom',
              },
              color: selectedColor ?? _tempColor,
              onColorChanged: (value) => _tempColor = value,
            ),
          ],
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () => Navigator.pop(popupContext),
                child: Text('Cancel'),
                style: AcnooButtonStyle.kTertiaryButton,
              ),
            ),
            const RSizedBox(width: 16),
            Expanded(
              child: TextButton(
                onPressed: () {
                  onColorChanged.call(_tempColor);
                  Navigator.pop(popupContext);
                },
                child: Text('Save'),
                style: AcnooButtonStyle.kPrimaryTextButton,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
