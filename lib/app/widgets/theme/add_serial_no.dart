import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../constants.dart';

class QtySerialPopup extends StatefulWidget {
  const QtySerialPopup({
    Key? key,
    this.productName,
    this.previousSLNo,
    required this.serialNumbers,
    required this.maxLimit,
    this.fromSales = false,
    this.saleSerialNumbers,
  }) : super(key: key);

  final String? productName;
  final List<String>? previousSLNo;

  final List<String> serialNumbers;

  final List<String>? saleSerialNumbers;
  final int maxLimit;
  final bool fromSales;

  @override
  State<QtySerialPopup> createState() => _QtySerialPopupState();
}

class _QtySerialPopupState extends State<QtySerialPopup> {
  final GlobalKey<FormState> serialFormKey = GlobalKey<FormState>();
  final TextEditingController serialNumberController = TextEditingController();
  final scrollController = ScrollController();

  List<String> tempSerialNumbers = <String>[];
  List<String> tempSaleSerialNumbers = <String>[];

  bool handleAddSerialNumber(String value) {
    bool fromPurchase = widget.previousSLNo != null;

    if (tempSerialNumbers.length < widget.maxLimit) {
      if (value.isNotEmpty) {
        if (fromPurchase) {
          if (!widget.previousSLNo!.contains(value.trim())) {
            tempSerialNumbers.add(value.trim());
            setState(() {});
            return true;
          } else {
            return false; // value is in previousSLNo, not added
          }
        } else {
          if (!tempSerialNumbers.contains(value.toLowerCase().trim())) {
            tempSerialNumbers.add(value.trim());
            setState(() {});
            return true;
          } else {
            return false; // value already exists, not added
          }
        }
      } else {
        return false; // value is empty, not added
      }
    } else {
      setState(() {});
      return false; // reached max limit
    }
  }

  @override
  void initState() {
    print(widget.previousSLNo);
    tempSerialNumbers.addAll(widget.serialNumbers);
    widget.fromSales
        ? tempSaleSerialNumbers.addAll(widget.saleSerialNumbers ?? [])
        : null;
    print(tempSerialNumbers);
    super.initState();
  }

  @override
  Widget build(BuildContext popupContext) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      insetPadding: REdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //Heading / Title
            Container(
              padding: REdgeInsets.fromLTRB(24, 11, 11, 11),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AcnooAppColors.kLine),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.fromSales
                            ? 'Available Stock - ${widget.serialNumbers.length}'
                            : 'Opening Stock - ${widget.maxLimit}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${widget.productName ?? ''}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  InkResponse(
                    onTap: () => Get.close(1),
                    child: Icon(
                      Icons.close,
                      size: 24.spMax,
                      color: AcnooAppColors.kPrimary,
                    ),
                  ).marginOnly(right: 16.w)
                ],
              ),
            ),
            Padding(
              padding: REdgeInsets.fromLTRB(22, 16, 22, 24),
              child: Column(
                children: [
                  widget.fromSales
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Serial Number',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '${tempSaleSerialNumbers.length}/${tempSerialNumbers.length} Selected',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            )
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Serial Number',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '${tempSerialNumbers.length}/${widget.maxLimit} Entered',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            )
                          ],
                        ),
                  RSizedBox(height: 6),

                  //Product Serial
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Serial Number Field
                      Expanded(
                        flex: 10,
                        child: Form(
                          key: serialFormKey,
                          child: TextFormField(
                            controller: serialNumberController,
                            enabled: !widget.fromSales,
                            decoration: InputDecoration(
                              contentPadding: REdgeInsets.fromLTRB(16, 8, 8, 8),
                              hintText: 'Enter/Scan',
                              suffixIcon: InkWell(
                                onTap: () {
                                  if (serialFormKey.currentState!.validate()) {
                                    bool isAdded = handleAddSerialNumber(
                                      serialNumberController.text,
                                    );

                                    isAdded
                                        ? serialNumberController.clear()
                                        : null;

                                    setState(() {});
                                  }
                                },
                                child: Container(
                                  width: 65.w,
                                  margin: REdgeInsets.all(5),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AcnooAppColors.kPrimary,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    'Add',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AcnooAppColors.kWhite,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            validator: (value) {
                              bool alreadyAdded = false;

                              if (widget.fromSales) {
                                return "Cannot add serial no. from sales";
                              }

                              if (value == null || value.isEmpty) {
                                return "Please Enter A Serial No";
                              }

                              for (String serial in [
                                ...widget.previousSLNo ?? [],
                                ...tempSerialNumbers
                              ]) {
                                if (serial.toLowerCase().trim() ==
                                    value.toLowerCase().trim()) {
                                  alreadyAdded = true;
                                  break;
                                }
                              }

                              if (alreadyAdded) {
                                return "Serial No. exists";
                              } else if (tempSerialNumbers.length >=
                                  widget.maxLimit) {
                                return "Maximum number reached";
                              }

                              return null;
                            },
                          ),
                        ),
                      ),
                      RSizedBox.horizontal(8),

                      //Serial Number Scanner
                      Flexible(
                        flex: 2,
                        child: AspectRatio(
                          aspectRatio: 1,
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
                    ],
                  ),
                  RSizedBox(height: 20),

                  //Serial Number's List
                  Container(
                    height: 296.h,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      // border: Border.all(
                      //   color: AcnooAppColors.kLine,
                      //   width: 2.5,
                      // ),
                    ),
                    child: tempSerialNumbers.isEmpty
                        ? Center(
                            child: Text(
                              'No Serial Numbers added',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 16.spMax),
                            ),
                          )
                        : RawScrollbar(
                            controller: scrollController,
                            radius: Radius.circular(16),
                            thumbVisibility: true,
                            trackVisibility: true,
                            trackColor: AcnooAppColors.kLine,
                            thumbColor: AcnooAppColors.kWhite,
                            crossAxisMargin: 2,
                            child: ListView.builder(
                              controller: scrollController,
                              padding: REdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              shrinkWrap: true,
                              itemCount: tempSerialNumbers.length,
                              itemBuilder: (context, index) => Padding(
                                padding: REdgeInsets.symmetric(vertical: 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${tempSerialNumbers[index]}",
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 14.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                    ),
                                    widget.fromSales
                                        ? Checkbox(
                                            visualDensity: VisualDensity(
                                                horizontal: -4, vertical: -4),
                                            value:
                                                tempSaleSerialNumbers.contains(
                                                    tempSerialNumbers[index]),
                                            onChanged: (value) {
                                              setState(() {
                                                if (tempSaleSerialNumbers
                                                    .contains(tempSerialNumbers[
                                                        index])) {
                                                  tempSaleSerialNumbers.remove(
                                                      tempSerialNumbers[index]);
                                                } else {
                                                  tempSaleSerialNumbers.add(
                                                      tempSerialNumbers[index]);
                                                }
                                              });
                                            },
                                          )

                                        //For Removing Serial No. on Purchase or Add Product
                                        : InkWell(
                                            onTap: () {
                                              print('called');
                                              tempSerialNumbers.remove(
                                                  tempSerialNumbers[index]);
                                              setState(() => tempSerialNumbers);
                                            },
                                            child: Icon(
                                              Icons.close,
                                              size: 16.spMax,
                                              color: AcnooAppColors
                                                  .kParagraphColor,
                                            ),
                                          )
                                  ],
                                ).marginOnly(right: 20),
                              ),
                            ),
                          ),
                  ),
                  RSizedBox(height: 24),

                  //Action Button
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.pop(popupContext),
                          style: AcnooButtonStyle.kTertiaryButton,
                          child: Text('Close'),
                        ),
                      ),
                      RSizedBox(width: 20),
                      Expanded(
                        child: TextButton(
                          onPressed: () => setState(
                            () {
                              if (widget.fromSales) {
                                if (widget.saleSerialNumbers != null) {
                                  widget.saleSerialNumbers?.clear();
                                  widget.saleSerialNumbers!
                                      .addAll(tempSaleSerialNumbers);
                                }
                              } else {
                                widget.serialNumbers.clear();
                                widget.serialNumbers.addAll(tempSerialNumbers);
                              }
                              Navigator.pop(popupContext);
                            },
                          ),
                          style: AcnooButtonStyle.kPrimaryTextButton,
                          child: Text('Save'),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
