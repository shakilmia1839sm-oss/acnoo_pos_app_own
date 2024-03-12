import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';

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
  final Icon? suffixIcon;
  final Icon? prefixIcon;
  final bool hasSerialNo;

  final void Function()? onSerialTap;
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
  late TextEditingController? _returnQTYCtrl;
  int _returnqty = 0;

  void setQty() =>
      _returnQTYCtrl = TextEditingController(text: _returnqty.toString());

  @override
  void initState() {
    setQty();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _returnqty = widget.returnQTY;
    setQty();
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        padding: REdgeInsets.all(8),
        color: AcnooAppColors.kbg,
        child: Column(
          children: [
            //Item Title & Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      // padding: REdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        // color: AcnooAppColors.kWhite,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '#${widget.serialNo}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.sp, fontWeight: FontWeight.w500),
                      ),
                    ),
                    RSizedBox(width: 4),
                    Visibility(
                      visible: widget.showItemName,
                      child: Text(
                        '${widget.productName}',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 18.sp),
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: widget.showItemPrice,
                  child: Text(
                    '\$${(widget.salePrice).addCommaSeparator}',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              ],
            ),
            RSizedBox(height: 8),

            //Item Subtotal
            Visibility(
              visible: widget.showItemQty,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Text(
                      'Item Subtotal',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.sp,
                        color: AcnooAppColors.k03,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      '${(widget.fromReturn ? widget.selectedQty - _returnqty : widget.selectedQty).addCommaSeparator}${widget.productUnit != null ? " ${widget.productUnit}" : ''} x ${(widget.salePrice).addCommaSeparator} = \$${num.tryParse(((widget.fromReturn ? (widget.selectedQty - _returnqty) : widget.selectedQty) * widget.salePrice).toStringAsFixed(2))?.addCommaSeparator ?? 0}',
                      textAlign: TextAlign.end,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.sp,
                        color: AcnooAppColors.k03,
                      ),
                    ),
                  )
                ],
              ).marginOnly(bottom: 8.h),
            ),

            //Return QTY
            Visibility(
              visible: widget.fromReturn,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Return QTY',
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
                            text: 'Select Serial No.',
                            recognizer: TapGestureRecognizer()
                              ..onTap = widget.onSerialTap,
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
                        decoration:
                            AcnooInputDecoration.kUnstyledTextField.copyWith(
                          hintText: '0',
                          constraints: BoxConstraints.tight(Size(92, 30)),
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
                                      if (!(widget.selectedQty <= _returnqty))
                                        _returnqty++;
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
                            showScaffoldToast(
                              context: context,
                              message: 'Invalid return quantity',
                            );
                            return;
                          } else {
                            widget.onReturnChange != null
                                ? widget.onReturnChange!(_enteredQty)
                                : null;

                            _returnqty = _enteredQty;

                            setQty();
                          }
                        },
                        onEditingComplete: () {
                          setState(() => FocusScope.of(context).unfocus());
                        },
                        onTap: () => AcnooUtils.clearIfZero(_returnQTYCtrl!),
                      ),
                    ],
                  )
                ],
              ).marginOnly(bottom: 8),
            ),

            //Item Free Qty
            Visibility(
              visible: widget.showFreeQty,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Free Qty',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  ),
                  Text(
                    '${widget.freeQty.addCommaSeparator} ${widget.productUnit != null ? " ${widget.productUnit}" : ''}',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  )
                ],
              ).marginOnly(bottom: 8.h),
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
                        'Discount (%) ${widget.discountInPercent.toStringAsFixed(2)}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.sp,
                          color: AcnooAppColors.k05,
                        ),
                      ),
                      Text(
                        '\$${widget.discount.addCommaSeparator}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.sp,
                          color: AcnooAppColors.k05,
                        ),
                      )
                    ],
                  ),
                  RSizedBox(height: 8),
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
                    'Tax: ${widget.taxInPercent}%',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  ),
                  Text(
                    '\$${widget.tax.addCommaSeparator}',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  )
                ],
              ).marginOnly(bottom: 8),
            ),

            // Warehouse
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Warehouse : ',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.sp,
                    color: AcnooAppColors.k03,
                  ),
                ),
                Text(
                  '${widget.warehouseName ?? 'N/A'}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.sp,
                    color: AcnooAppColors.k03,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
