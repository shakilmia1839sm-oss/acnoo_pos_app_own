import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:gap/gap.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';

class SaleProductSerialNoPopup extends StatefulWidget {
  const SaleProductSerialNoPopup({
    super.key,
    required this.productName,
    required this.availableSerials,
    required this.selectedSerials,
    this.freeSerials,
    this.showFreeSL = true,
    this.isEditMode = false,
    required this.onSave,
  });

  final String productName;
  final List<String> availableSerials;
  final List<String> selectedSerials;
  final List<String>? freeSerials;
  final bool showFreeSL;
  final bool isEditMode;
  final void Function(List<String> updatedSL)? onSave;

  @override
  State<SaleProductSerialNoPopup> createState() =>
      _SaleProductSerialNoPopupState();
}

class _SaleProductSerialNoPopupState extends State<SaleProductSerialNoPopup> {
  //--------------Form Fields Props--------------//
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _serialController = TextEditingController();
  bool _foundSerial = false;
  //--------------Form Fields Props--------------//
  late final ScrollController scrollController = ScrollController();

  List<String> _availableSL = [];
  List<String> _selectedSL = [];

  void _selectSerial(String sl) {
    _selectedSL.contains(sl) ? _selectedSL.remove(sl) : _selectedSL.add(sl);
    setState(() => _selectedSL);
  }

  @override
  void initState() {
    _availableSL = [
      if (widget.showFreeSL) ...[
        'Main_widget_Serial',
        ...widget.availableSerials,
        'Free_widget_Serial',
        ...(widget.freeSerials ?? [])
      ] else ...[
        ...widget.availableSerials
      ]
    ];

    _selectedSL.addAll(widget.selectedSerials);

    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    _serialController.dispose();
    super.dispose();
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
                    'Available Stock',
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
                        text:
                            "${_selectedSL.length} / ${_availableSL.length - (widget.showFreeSL ? 2 : 0)}",
                        children: [
                          TextSpan(
                            text: ' Selected',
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
                      decoration: InputDecoration(
                        labelText: 'Enter/Scan',
                        suffixIconConstraints: BoxConstraints.tight(
                          Size(65, 34),
                        ),
                      ),
                      onChanged: (value) => setState(() => _foundSerial),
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
                child: _availableSL.isEmpty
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
                              _availableSL.length,
                              (index) {
                                final _serialNo = _availableSL[index];
                                final _serialNoLower =
                                    _serialNo.trim().toLowerCase();
                                final _searchTextLower =
                                    _serialController.text.trim().toLowerCase();
                                final _foundSerial =
                                    _serialNoLower.contains(_searchTextLower);
                                final _separator =
                                    _serialNoLower.contains('_widget_');

                                if (!_foundSerial) return SizedBox.shrink();

                                if (_separator) {
                                  return Text(
                                    _serialNo.split('_widget_').join(' '),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                          decoration: TextDecoration.underline,
                                        ),
                                  );
                                }

                                return Padding(
                                  padding: const EdgeInsets.only(left: 18),
                                  child: _buildSerialNoWidget(
                                    serialNo: _serialNo,
                                    isChecked: _selectedSL.contains(_serialNo),
                                    onCheck: (value) =>
                                        _selectSerial(_serialNo),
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
                    widget.onSave?.call(_selectedSL);
                    Navigator.pop(popupContext, _selectedSL.length);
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
    bool? isChecked = false,
    void Function(bool? value)? onCheck,
  }) {
    return ListTile(
      onTap: () => onCheck?.call(isChecked),
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity(horizontal: -4, vertical: -4),
      title: Text(
        serialNo,
        style: AcnooTextStyle.kSubtitleText.copyWith(
          fontSize: 14,
        ),
      ),
      trailing: Checkbox(
        value: isChecked,
        onChanged: onCheck,
        visualDensity: const VisualDensity(
          horizontal: 4,
          vertical: 4,
        ),
      ),
    );
  }
}

class PurchaseProductSerialNoPopup extends StatefulWidget {
  const PurchaseProductSerialNoPopup({
    super.key,
    required this.productName,
    required this.checkList,
    required this.isFree,
    required this.previousSerialNumbers,
    required this.newlyAddedSerials,
    this.isEditMode = false,
    required this.onSave,
  });

  final String productName;
  final List<String> checkList;
  final bool isFree;
  final List<String> previousSerialNumbers;
  final List<String> newlyAddedSerials;
  final bool isEditMode;
  final void Function(List<String> updatedSL)? onSave;

  @override
  State<PurchaseProductSerialNoPopup> createState() =>
      _PurchaseProductSerialNoPopupState();
}

class _PurchaseProductSerialNoPopupState
    extends State<PurchaseProductSerialNoPopup> {
  //--------------Form Fields Props--------------//
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _serialController = TextEditingController();
  String? _validateSerialNo(String? value) {
    if (value?.isEmpty ?? true) {
      return 'Please enter Serial No.';
    }
    String trimmedValue = value!.trim().toLowerCase();

    if (_availableSL
        .any((element) => element.trim().toLowerCase() == trimmedValue)) {
      return 'Serial no. added previously';
    }

    if (_newSerialNo
        .any((element) => element.trim().toLowerCase() == trimmedValue)) {
      return 'Serial No. already added';
    }

    if (widget.checkList
        .any((element) => element.trim().toLowerCase() == trimmedValue)) {
      return "Serial No. already added in ${widget.isFree ? "Main Serial" : "Free Serial"}";
    }

    return null;
  }
  //--------------Form Fields Props--------------//

  late final ScrollController scrollController = ScrollController();

  List<String> _availableSL = [];
  List<String> _newSerialNo = [];

  void _addSerial(TextEditingController controller) {
    if(_newSerialNo.contains(controller.text)) {
      controller.clear();
      showScaffoldToast(
        context: context,
        message: 'Serial No. already added',
      );
      return;
    }else{
      _newSerialNo.add(controller.text);
      controller.clear();

      setState(() => _newSerialNo);
    }

  }

  @override
  void initState() {
    _availableSL.addAll(widget.previousSerialNumbers);
    _newSerialNo.addAll(widget.newlyAddedSerials);
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    _serialController.dispose();
    super.dispose();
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
                    'Available Stock',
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
                        text: "${_newSerialNo.length} ",
                        children: [
                          TextSpan(text: 'Entered'),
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
                      decoration: InputDecoration(
                        labelText: 'Enter/Scan',
                        suffixIconConstraints: BoxConstraints.tight(
                          Size(65, 34),
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildSuffixButton(
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                _addSerial(_serialController);
                              }
                            },
                          ),
                        ),
                      ),
                      validator: _validateSerialNo,
                    ),
                  ),
                ),
                const Gap(8),

                // Scan Button
                Flexible(
                  flex: 2,
                  child: AspectRatio(
                    aspectRatio: 15 / 13,
                    child: InkWell(
                      onTap: () async {
                        String barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
                            "#ff6666", "Cancel", true, ScanMode.BARCODE);
                        if (barcodeScanRes != '-1') {
                          if(_newSerialNo.contains(barcodeScanRes)) {
                            showScaffoldToast(
                              context: context,
                              message: 'Serial No. already added',
                            );
                            return;
                          } else{
                            _newSerialNo.add(barcodeScanRes);
                            setState(() => _newSerialNo);
                          }

                        }
                      },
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
                child: _newSerialNo.isEmpty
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
                              _newSerialNo.length,
                              (index) {
                                final _serialNo = _newSerialNo[index];
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    left: 18,
                                    right: 12,
                                  ),
                                  child: _buildSerialNoWidget(
                                      serialNo: _serialNo,
                                      onDelete: () {
                                        _newSerialNo.removeWhere(
                                          (element) => element == _serialNo,
                                        );

                                        setState(() => _newSerialNo);
                                      }),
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
                    widget.onSave?.call(_newSerialNo);
                    Navigator.pop(popupContext, _newSerialNo.length);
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
    void Function()? onDelete,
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
      trailing: IconButton(
        onPressed: onDelete,
        icon: Icon(Icons.close),
        iconSize: 16,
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
