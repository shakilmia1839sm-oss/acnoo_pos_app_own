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
  late final _searchController = TextEditingController();

  List<dd.DueData?> _searchableInvoice = [];
  void _handleSearch(String query) {
    final _mainList = widget.dueList;
    final _strippedQuery = query.trim().toLowerCase();
    _searchableInvoice.clear();

    if (query.isEmpty) {
      _searchableInvoice.addAll(_mainList);
      return setState(() => _searchableInvoice);
    }

    final _foundList = _mainList.where((dueData) {
      final _foundByInvoiceNumber =
          dueData?.invoiceNumber?.toLowerCase().contains(
                _strippedQuery,
              );

      return _foundByInvoiceNumber ?? false;
    }).toList();

    setState(() => _searchableInvoice.addAll(_foundList));
  }

  bool _allChecked = false;
  void _handleCheckAll(bool value) {
    if (value) {
      _selectedInvoice.clear();
      _selectedInvoice.addAll(widget.dueList);
    } else {
      _selectedInvoice.clear();
    }

    setState(() => _allChecked = value);
  }

  List<dd.DueData?> _selectedInvoice = [];
  void _selectInvoice(dd.DueData? invoice) {
    _selectedInvoice.contains(invoice)
        ? _selectedInvoice.remove(invoice)
        : _selectedInvoice.add(invoice);
    setState(() {
      _allChecked = (_selectedInvoice.length == widget.dueList.length);
    });
  }

  @override
  void initState() {
    if (mounted) {
      setState(() {
        _searchableInvoice.addAll(widget.dueList);
        _selectedInvoice.addAll(widget.selectedList);
        _allChecked = widget.dueList.length == _selectedInvoice.length;
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    final _mq = MediaQuery.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        insetPadding: REdgeInsets.all(_screenXPadding),
        titlePadding: EdgeInsets.zero,
        title: Container(
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: 10,
          ),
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
        contentPadding: REdgeInsets.fromLTRB(
          _screenXPadding,
          0,
          _screenXPadding,
          _screenYPadding,
        ),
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
              onChanged: _handleSearch,
            ),
            const RSizedBox(height: 8),

            // Select All Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Select All'),
                Checkbox(
                  value: _allChecked,
                  onChanged: (value) => _handleCheckAll(value!),
                )
              ],
            ).marginOnly(right: 14.w),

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
                        crossAxisMargin: 0,
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              _searchableInvoice.length,
                              (index) {
                                final _invoice = _searchableInvoice[index];

                                return _buildSerialNoWidget(
                                  invoiceNumber:
                                      _invoice?.invoiceNumber ?? 'N/A',
                                  invoiceDue: _invoice?.currentDueAmount ?? 0,
                                  isChecked: _selectedInvoice.contains(
                                    _invoice,
                                  ),
                                  onCheck: (value) => _selectInvoice(_invoice),
                                ).marginOnly(right: 16.w);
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
              const RSizedBox(width: 16),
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
              flex: 10,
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
            const RSizedBox(width: 8),
            Flexible(
              flex: 1,
              child: Checkbox(
                value: isChecked,
                onChanged: onCheck,
                visualDensity: const VisualDensity(
                  horizontal: -4,
                  vertical: -4,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
