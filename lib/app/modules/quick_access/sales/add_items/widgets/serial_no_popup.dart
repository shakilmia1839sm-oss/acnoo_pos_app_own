import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconly/iconly.dart';

class ProductSerialNoPopup extends StatefulWidget {
  const ProductSerialNoPopup({
    super.key,
    required this.productName,
    required this.productSerialNo,
    this.selectedSL,
    this.fromPurchase = false,
    this.isEditMode = false,
    this.maxLimit,
    required this.onSave,
  });
  final String productName;
  final List<String> productSerialNo;
  final List<String>? selectedSL;
  final bool fromPurchase;
  final bool isEditMode;
  final int? maxLimit;
  final void Function(List<String> updatedSL)? onSave;

  @override
  State<ProductSerialNoPopup> createState() => _ProductSerialNoPopupState();
}

class _ProductSerialNoPopupState extends State<ProductSerialNoPopup> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _serialController = TextEditingController();
  late final ScrollController scrollController = ScrollController();
  List<String> _productSerial = [];
  List<String> _newSerial = [];

  String? _validateSerialNo(String? value) {
    if (value == null || value.isEmpty) return 'Please enter Serial No.';

    // Trim whitespace from both sides for accurate comparison
    bool _alreadyAdded =
        (widget.fromPurchase ? _newSerial + _productSerial : _productSerial)
            .any((element) => element.trim() == value.trim());

    if (_alreadyAdded) {
      return 'Serial No. already added';
    }

    if (widget.maxLimit != null) {
      if ((widget.fromPurchase ? _newSerial : _productSerial).length >=
          widget.maxLimit!) {
        return 'Max Limit exceeded';
      }
    }

    return null;
  }

  void _addSerial(TextEditingController controller) {
    (widget.fromPurchase ? _newSerial : _productSerial).add(controller.text);
    controller.clear();

    setState(() => _productSerial);
  }

  bool _foundSerial = false;

  void _selectSerial(String currentSL) {
    if (_newSerial.contains(currentSL)) {
      _newSerial.removeWhere((element) => element == currentSL);
    } else {
      _newSerial.add(currentSL);
    }

    setState(() => _newSerial);
  }

  @override
  void initState() {
    _productSerial.addAll(widget.productSerialNo.reversed.toList());
    _newSerial.addAll(widget.selectedSL ?? []);

    super.initState();
  }

  @override
  Widget build(BuildContext popupContext) {
    final _mq = MediaQuery.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        insetPadding: const EdgeInsets.all(20),
        titlePadding: EdgeInsets.zero,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          margin: const EdgeInsets.only(bottom: 16),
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.fromPurchase ? 'Opening Stock' : 'Available Stock',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    widget.productName,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () => Navigator.pop(popupContext),
                icon: Icon(Icons.close),
                color: AcnooAppColors.k03,
              )
            ],
          ),
        ),
        contentPadding: EdgeInsets.fromLTRB(20, 0, 20, 24),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      'Serial Number',
                    ),
                  ),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        text: widget.maxLimit != null || widget.fromPurchase
                            ? '${_newSerial.length} '
                            : '${_newSerial.length}/${widget.productSerialNo.length} ',
                        children: [
                          TextSpan(
                            text: widget.fromPurchase ? 'Entered' : 'Selected',
                          ),
                        ],
                      ),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                  )
                ],
              ),
            ),
            const Gap(12),

            // Serial Number
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Add Serial Field
                Form(
                  key: _formKey,
                  child: Expanded(
                    flex: 10,
                    child: TextFormField(
                      controller: _serialController,
                      validator: _validateSerialNo,
                      decoration: InputDecoration(
                        labelText: 'Enter/Scan',
                        suffixIcon: widget.fromPurchase
                            ? Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: _buildSuffixButton(
                                  onTap: () {
                                    if (_formKey.currentState!.validate()) {
                                      _addSerial(_serialController);
                                    }
                                  },
                                ),
                              )
                            : null,
                        suffixIconConstraints: BoxConstraints.tight(
                          Size(65, 34),
                        ),
                      ),
                      onChanged: (value) => !widget.fromPurchase
                          ? setState(() => _foundSerial)
                          : null,
                    ),
                  ),
                ),
                const Gap(8),

                // Scan Button
                Flexible(
                  flex: 2,
                  child: AspectRatio(
                    aspectRatio: 15 / 13,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AcnooAppColors.kPrimary.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        IconlyBold.scan,
                        color: AcnooAppColors.kPrimary,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const Gap(16),

            Flexible(
              child: Container(
                constraints: _mq.viewInsets.bottom != 0
                    ? BoxConstraints.tight(
                        Size(double.infinity, _mq.size.height * 0.296),
                      )
                    : null,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AcnooAppColors.kLine,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: (widget.fromPurchase ? _newSerial : _productSerial)
                        .isEmpty
                    ? Center(child: Text('No Serial Added'))
                    : RawScrollbar(
                        controller: scrollController,
                        radius: Radius.circular(16),
                        thumbVisibility: true,
                        trackVisibility: true,
                        trackColor: AcnooAppColors.kLine,
                        thumbColor: AcnooAppColors.kWhite,
                        crossAxisMargin: 2,
                        child: SingleChildScrollView(
                          controller: scrollController,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              (widget.fromPurchase
                                      ? _newSerial
                                      : _productSerial)
                                  .length,
                              (index) {
                                final _serialNo = (widget.fromPurchase
                                    ? _newSerial
                                    : _productSerial)[index];
                                _foundSerial =
                                    _serialNo.trim().toLowerCase().contains(
                                          _serialController.text
                                              .trim()
                                              .toLowerCase(),
                                        );

                                return Visibility(
                                  visible: !widget.fromPurchase
                                      ? _foundSerial
                                      : true,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 18),
                                    child: _buildSerialNoWidget(
                                      serialNo: _serialNo,
                                      fromPurchase: widget.fromPurchase,
                                      onDelete: () => setState(
                                        () => (widget.fromPurchase
                                                ? _newSerial
                                                : _productSerial)
                                            .removeWhere(
                                          (element) => element == _serialNo,
                                        ),
                                      ),
                                      isChecked: _newSerial.contains(
                                        _productSerial[index],
                                      ),
                                      onCheck: (value) => _selectSerial(
                                        _serialNo,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
              ),
            )
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(popupContext),
                  style: AcnooButtonStyle.kTertiaryButton,
                  child: Text('Close'),
                ),
              ),
              const Gap(20),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(popupContext, _newSerial.length);
                    widget.onSave?.call(_newSerial);
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Save'),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSerialNoWidget({
    required String serialNo,
    required bool fromPurchase,
    void Function()? onDelete,
    bool isChecked = false,
    void Function(bool? value)? onCheck,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity(horizontal: -4, vertical: -4),
      title: Text(
        serialNo,
        style: AcnooTextStyle.kSubtitleText.copyWith(
          fontSize: 14,
        ),
      ),
      trailing: fromPurchase
          ? IconButton(
              onPressed: onDelete,
              icon: Icon(Icons.close),
              iconSize: 16,
            )
          : Checkbox(
              value: isChecked,
              onChanged: onCheck,
              visualDensity: VisualDensity(
                horizontal: 4,
                vertical: 4,
              ),
            ),
    );
  }

  Widget _buildSuffixButton({
    required void Function() onTap,
  }) {
    return AspectRatio(
      aspectRatio: 65 / 34,
      child: InkWell(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AcnooAppColors.kPrimary,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            'Add',
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AcnooAppColors.kWhite,
            ),
          ),
        ),
      ),
    );
  }
}
