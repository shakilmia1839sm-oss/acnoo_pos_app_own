import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';

class AddedItemWidget extends StatefulWidget {
  const AddedItemWidget({
    super.key,
    this.onTap,
    required this.serialNo,
    required this.productName,
    required this.salePrice,
    required this.selectedQty,
    required this.productUnit,
    required this.freeQty,
    required this.discount,
    this.discountInPercent = 0,
    this.tax = 0,
    this.taxInPercent = 0,
    this.warehouseName,
    this.variation,
    this.fromReturn = false,
    this.prefixIcon,
    this.suffixIcon,
    this.onPrefixTap,
    this.onSuffixTap,
    this.onReturnChange,

    // Return Props
    this.onSerialTap,
    this.hasSerialNo = false,
    this.returnQTY = 0,

    //Visible Settings
    required this.showItemName,
    required this.showItemPrice,
    required this.showItemQty,
    required this.showFreeQty,
    required this.showItemDiscount,
    required this.showItemTax,
  });

  //Product Property
  final void Function()? onTap;
  final int serialNo;
  final String productName;
  final num salePrice;
  final int selectedQty;
  final String? productUnit;
  final int freeQty;
  final num discount;
  final num discountInPercent;
  final num tax;
  final num taxInPercent;
  final String? warehouseName;
  final bool fromReturn;
  final List<String?>? variation;
  final Icon? suffixIcon;
  final Icon? prefixIcon;
  final bool hasSerialNo;

  final Future<int> Function()? onSerialTap;
  final void Function(int value)? onSuffixTap;
  final void Function(int value)? onPrefixTap;
  final void Function(int value)? onReturnChange;
  final int returnQTY;

  //Visible Settings
  final bool showItemName;
  final bool showItemPrice;
  final bool showItemQty;
  final bool showFreeQty;
  final bool showItemDiscount;
  final bool showItemTax;

  @override
  State<AddedItemWidget> createState() => _AddedItemWidgetState();
}

class _AddedItemWidgetState extends State<AddedItemWidget> {
  late final _returnQTYCtrl = TextEditingController();
  int _returnqty = 0;

  void setQty() => setState(() => _returnQTYCtrl.text = _returnqty.toString());

  @override
  void initState() {
    _returnqty = widget.returnQTY;
    if (mounted) setQty();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // final _size = constraints.biggest;

        return InkWell(
          onTap: widget.onTap,
          child: Container(
            padding: REdgeInsets.all(8),
            color: AcnooAppColors.kbg,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Item Name, Variation & Subtotal
                Flexible(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        flex: 8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Item name & sl number
                            Text.rich(
                              TextSpan(
                                text: "#${widget.serialNo}  ",
                                children: [
                                  TextSpan(
                                    text: widget.productName,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                        ),
                                  ),
                                ],
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ),

                            // Variation
                            Visibility(
                              visible:
                                  (widget.variation?.any((_) => _ != null) ??
                                          false) ||
                                      widget.showFreeQty,
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    if (widget.variation
                                            ?.any((_) => _ != null) ??
                                        false)
                                      TextSpan(
                                        text:
                                            "(${widget.variation?.where((_v) => _v != null).join(', ')}) ",
                                      ),
                                    if (widget.showFreeQty)
                                      TextSpan(
                                        text:
                                            '${LangKeys.free.tr} : ${widget.freeQty.addCommaSeparator}',
                                      )
                                  ],
                                ),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 14.sp,
                                      color: AcnooAppColors.k03,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Item Subtotal
                      Flexible(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              LangKeys.total.tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: 14.sp,
                                    color: AcnooAppColors.k02,
                                  ),
                            ),
                            Text(
                              '${(widget.fromReturn ? widget.selectedQty - _returnqty : widget.selectedQty).addCommaSeparator}${widget.productUnit != null ? " ${widget.productUnit}" : ''} x ${(widget.salePrice).addCommaSeparator} = ${AcnooUtils.businessCurrency}${num.tryParse(((widget.fromReturn ? (widget.selectedQty - _returnqty) : widget.selectedQty) * widget.salePrice).toStringAsFixed(2))?.addCommaSeparator ?? 0}',
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.sp,
                                color: AcnooAppColors.k03,
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),

                //Return QTY
                Visibility(
                  visible: widget.fromReturn,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LangKeys.returnQuantity.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.sp,
                          color: AcnooAppColors.k03,
                        ),
                      ),
                      Row(
                        children: [
                          Visibility(
                            visible: widget.hasSerialNo,
                            child: Text.rich(
                              TextSpan(
                                text: LangKeys.selectSerialNumber.tr,
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    final _result =
                                        await widget.onSerialTap?.call();

                                    setState(
                                      () => _returnQTYCtrl.text =
                                          (_result ?? 0).addCommaSeparator,
                                    );
                                  },
                              ),
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 15,
                                color: AcnooAppColors.kPrimary,
                              ),
                            ).marginOnly(right: 10),
                          ),

                          // QTY Field
                          TextFormField(
                            keyboardType: TextInputType.number,
                            controller: _returnQTYCtrl,
                            readOnly: widget.hasSerialNo,
                            decoration: AcnooInputDecoration.kUnstyledTextField
                                .copyWith(
                              hintText: '0',
                              constraints: BoxConstraints.tight(
                                Size(92, 30),
                              ),
                              prefixIcon: InkWell(
                                onTap: widget.hasSerialNo
                                    ? widget.onSerialTap
                                    : () => setState(() {
                                          if (!(_returnqty <= 0)) _returnqty--;
                                          widget.onPrefixTap != null
                                              ? widget.onPrefixTap!(_returnqty)
                                              : null;
                                          setQty();
                                        }),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: AcnooAppColors.kPrimary,
                                    borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(6),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.remove,
                                    color: _returnqty <= 0 || widget.hasSerialNo
                                        ? Colors.grey[400]
                                        : Colors.white,
                                  ),
                                ),
                              ),
                              suffixIcon: InkWell(
                                onTap: widget.hasSerialNo
                                    ? widget.onSerialTap
                                    : () => setState(() {
                                          if (!(widget.selectedQty <=
                                              _returnqty)) _returnqty++;
                                          widget.onSuffixTap != null
                                              ? widget.onSuffixTap!(_returnqty)
                                              : null;
                                          setQty();
                                        }),
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: AcnooAppColors.kPrimary,
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.add,
                                    color: widget.selectedQty == _returnqty ||
                                            widget.hasSerialNo
                                        ? Colors.grey[400]
                                        : Colors.white,
                                  ),
                                ),
                              ),
                              prefixIconConstraints: BoxConstraints.tight(
                                Size(24, 30),
                              ),
                              suffixIconConstraints: BoxConstraints.tight(
                                Size(24, 30),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: AcnooAppColors.kPrimary,
                                  width: 1.75,
                                ),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: AcnooAppColors.kPrimary,
                                  width: 1.75,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: AcnooAppColors.kPrimary,
                                  width: 1.75,
                                ),
                              ),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            textAlign: TextAlign.center,
                            onChanged: (value) {
                              int _enteredQty = int.tryParse(value) ?? 0;

                              if (widget.selectedQty < _enteredQty) {
                                _returnQTYCtrl.clear();
                                return showScaffoldToast(
                                  context: context,
                                  message: LangKeys.invalidReturnQuantity.tr,
                                );
                              } else {
                                widget.onReturnChange != null
                                    ? widget.onReturnChange!(_enteredQty)
                                    : null;

                                _returnqty = _enteredQty;

                                setQty();
                              }
                            },
                            onEditingComplete: () =>
                                FocusManager.instance.primaryFocus?.unfocus(),
                            onTap: () => AcnooUtils.clearIfZero(
                              _returnQTYCtrl,
                            ),
                          ),
                        ],
                      )
                    ],
                  ).marginOnly(bottom: 8),
                ),

                //Discount
                Visibility(
                  visible: widget.showItemDiscount,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${LangKeys.discount.tr} (${widget.discountInPercent.addCommaSeparator}%)',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.sp,
                              color: AcnooAppColors.k05,
                            ),
                          ),
                          Text(
                            '${AcnooUtils.businessCurrency}${widget.discount.addCommaSeparator}',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.sp,
                              color: AcnooAppColors.k05,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),

                //Tax
                Visibility(
                  visible: widget.showItemTax,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${LangKeys.tax.tr}: ${widget.taxInPercent}%',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.sp,
                          color: AcnooAppColors.k03,
                        ),
                      ),
                      Text(
                        '${AcnooUtils.businessCurrency}${widget.tax.addCommaSeparator}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.sp,
                          color: AcnooAppColors.k03,
                        ),
                      )
                    ],
                  ),
                ),

                // Warehouse
                Visibility(
                  visible: widget.warehouseName != null,
                  child: Text.rich(
                    TextSpan(
                      text: '${LangKeys.wareHouse.tr} : ',
                      children: [TextSpan(text: widget.warehouseName ?? 'N/A')],
                    ),
                    textAlign: TextAlign.start,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  ).marginOnly(top: 8.h),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
