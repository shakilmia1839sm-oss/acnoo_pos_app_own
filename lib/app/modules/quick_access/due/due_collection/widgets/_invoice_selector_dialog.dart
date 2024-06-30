part of '../views/due_collection_view.dart';

class __InvoiceSelectorDialog extends StatefulWidget {
  const __InvoiceSelectorDialog({
    super.key,
    required this.dueList,
    required this.onSave,
    required this.selectedList,
  });
  final List<dd.DueData?> dueList;
  final List<dd.DueData?> selectedList;
  final void Function(List<dd.DueData?> selectedList) onSave;

  @override
  State<__InvoiceSelectorDialog> createState() =>
      __InvoiceSelectorDialogState();
}

class __InvoiceSelectorDialogState extends State<__InvoiceSelectorDialog> {
  late final _scrollController = ScrollController();
  bool _foundInvoice = false;
  late final _searchController = TextEditingController();

  List<dd.DueData?> _selectedInvoice = [];

  void _selectInvoice(dd.DueData? invoice) {
    _selectedInvoice.contains(invoice)
        ? _selectedInvoice.remove(invoice)
        : _selectedInvoice.add(invoice);
    setState(() => _selectedInvoice);
  }

  @override
  void initState() {
    if (mounted) {
      setState(
        () => _selectedInvoice.addAll(widget.selectedList),
      );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final _mq = MediaQuery.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        insetPadding: REdgeInsets.all(20),
        titlePadding: EdgeInsets.zero,
        title: Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 10),
          margin: REdgeInsets.only(bottom: 16),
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
                    'Due Invoice',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Total ${widget.dueList.length}/${_selectedInvoice.length} Selected",
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.close),
                color: AcnooAppColors.k03,
              )
            ],
          ),
        ),
        contentPadding: REdgeInsets.fromLTRB(20, 0, 20, 24),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Search Field
            TextFormField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search here...',
                suffixIcon: Icon(FeatherIcons.search, size: 24.sp),
              ),
              onChanged: (value) => setState(() => _foundInvoice),
            ),
            const RSizedBox(height: 8),

            Flexible(
              child: Container(
                constraints: _mq.viewInsets.bottom != 0
                    ? BoxConstraints.tight(
                        Size(double.infinity, _mq.size.height * 0.296),
                      )
                    : null,
                decoration: BoxDecoration(
                  border: Border.all(color: AcnooAppColors.kLine),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: widget.dueList.isEmpty
                    ? Center(child: Text('No Due Invoice Found'))
                    : RawScrollbar(
                        controller: _scrollController,
                        radius: Radius.circular(16.r),
                        thumbVisibility: true,
                        trackVisibility: true,
                        trackColor: AcnooAppColors.kLine,
                        thumbColor: AcnooAppColors.kWhite,
                        crossAxisMargin: 2,
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              widget.dueList.length,
                              (index) {
                                final _invoice = widget.dueList[index];
                                final _foundSerial = widget.dueList.any(
                                  (element) =>
                                      element?.invoiceNumber
                                          ?.contains(_searchController.text) ??
                                      false,
                                );
                                if (!_foundSerial) return SizedBox.shrink();

                                return _buildSerialNoWidget(
                                  invoiceNumber:
                                      _invoice?.invoiceNumber ?? 'N/A',
                                  invoiceDue: _invoice?.currentDueAmount ?? 0,
                                  isChecked: _selectedInvoice.contains(
                                    _invoice,
                                  ),
                                  onCheck: (value) => _selectInvoice(_invoice),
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
                  onPressed: () => Navigator.pop(context),
                  style: AcnooButtonStyle.kTertiaryButton,
                  child: Text('Close'),
                ),
              ),
              const Gap(20),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    widget.onSave.call(_selectedInvoice);
                    Navigator.pop(context, _selectedInvoice.length);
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
    required String invoiceNumber,
    required num invoiceDue,
    bool? isChecked = false,
    void Function(bool? value)? onCheck,
  }) {
    return InkWell(
      onTap: () => onCheck?.call(isChecked),
      child: Container(
        padding: REdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: Text(invoiceNumber)),
                  Flexible(
                    child: Text(
                      "${AcnooUtils.businessCurrency}${invoiceDue.addCommaSeparator}",
                    ),
                  ),
                ],
              ),
            ),
            Checkbox(
              value: isChecked,
              onChanged: onCheck,
              visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
            )
          ],
        ),
      ),
    );
  }
}
