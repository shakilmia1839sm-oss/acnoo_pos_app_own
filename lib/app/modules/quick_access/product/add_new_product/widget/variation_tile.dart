// import 'package:feather_icons/feather_icons.dart';

// import '../controllers/add_new_product_controller.dart';
// import 'package:electronics_pos/app/widgets/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

// class CustomVariationFields extends StatefulWidget {
//   const CustomVariationFields({super.key, required this.index});

//   final int index;

//   @override
//   State<CustomVariationFields> createState() => _CustomVariationFieldsState();
// }

// class _CustomVariationFieldsState extends State<CustomVariationFields> {
//   @override
//   Widget build(BuildContext context) {
//     final controller =
//         Get.put<AddNewProductController>(AddNewProductController());
//     return Row(
//       children: [
//         //Color Dropdown
//         Expanded(
//           flex: 5,
//           child: DropdownButtonFormField2(
//             buttonStyleData: ButtonStyleData(width: 100.w),
//             decoration: InputDecoration(
//               enabledBorder: OutlineInputBorder(
//                 borderSide: BorderSide(
//                   color: !controller.variationIndex.contains(widget.index)
//                       ? Color(0xffD7D9DE)
//                       : Colors.red,
//                 ),
//               ),
//             ),
//             onMenuStateChange: (isOpen) {
//               controller.validateVariation();
//             },
//             dropdownStyleData: DropdownStyleData(maxHeight: 300.h),
//             selectedItemBuilder: (context) => List.generate(
//               controller.productColorRepo.productColor.length,
//               (index) => DropdownMenuItem(
//                 child: RSizedBox(
//                   width: 60,
//                   child: Text(
//                     controller.productColorRepo.productColor[index].name,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 value: controller.productColorRepo.productColor[index].id,
//               ),
//             )..insert(
//                 0,
//                 DropdownMenuItem(child: Text('None'), value: null),
//               ),
//             items: [
//               DropdownMenuItem(
//                 value: null,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       '#',
//                       style: AcnooTextStyle.kSubtitleText
//                           .copyWith(fontSize: 14.spMax),
//                     ),
//                     InkWell(
//                       onTap: () async =>
//                           await Get.offNamed('/product-color-list')!.then(
//                         (value) => controller.update(),
//                       ),
//                       child: Text(
//                         '+ Add',
//                         style: AcnooTextStyle.kSubtitleText.copyWith(
//                           fontSize: 14.spMax,
//                           color: AcnooAppColors.kPrimary,
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//               ...List.generate(
//                 controller.productColorRepo.productColor.length,
//                 (index) => DropdownMenuItem(
//                   child: Text(
//                       controller.productColorRepo.productColor[index].name),
//                   value: controller.productColorRepo.productColor[index].id,
//                 ),
//               )
//             ],
//             onChanged: (value) {
//               controller.dataList[widget.index].colorID = value;
//             },
//           ),
//         ),
//         RSizedBox(width: 6),

//         //Size Dropdown
//         Expanded(
//           flex: 5,
//           child: DropdownButtonFormField2(
//             buttonStyleData: ButtonStyleData(width: 100.w),
//             decoration: InputDecoration(
//               enabledBorder: OutlineInputBorder(
//                 borderSide: BorderSide(
//                   color: !controller.variationIndex.contains(widget.index)
//                       ? Color(0xffD7D9DE)
//                       : Colors.red,
//                 ),
//               ),
//             ),
//             dropdownStyleData: DropdownStyleData(maxHeight: 300.h),
//             selectedItemBuilder: (context) => List.generate(
//               controller.productSizeRepo.productSizes.length,
//               (index) => DropdownMenuItem(
//                 child: Text(
//                     controller.productSizeRepo.productSizes[index].name ??
//                         'N/A'),
//                 value: controller.productSizeRepo.productSizes[index].id,
//               ),
//             )..insert(
//                 0,
//                 DropdownMenuItem(
//                   child: Text("None"),
//                   value: null,
//                 ),
//               ),
//             items: [
//               DropdownMenuItem(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       '#',
//                       style: AcnooTextStyle.kSubtitleText
//                           .copyWith(fontSize: 14.spMax),
//                     ),
//                     InkWell(
//                       onTap: () async =>
//                           await Get.offNamed('/product-size-list')!.then(
//                         (value) => controller.update(),
//                       ),
//                       child: Text(
//                         '+ Add',
//                         style: AcnooTextStyle.kSubtitleText.copyWith(
//                           fontSize: 14.spMax,
//                           color: AcnooAppColors.kPrimary,
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//               ...List.generate(
//                 controller.productSizeRepo.productSizes.length,
//                 (index) => DropdownMenuItem(
//                   child: Text(
//                     controller.productSizeRepo.productSizes[index].name ??
//                         'N/A',
//                   ),
//                   value: controller.productSizeRepo.productSizes[index].id,
//                 ),
//               )
//             ],
//             onChanged: (value) {},
//           ),
//         ),
//         RSizedBox(width: 6),

//         //Quantity TextField
//         Expanded(
//           flex: 3,
//           child: TextFormField(
//             keyboardType: TextInputType.number,
//             onChanged: (value) {
//               controller.dataList[widget.index].quantity =
//                   int.parse(value.isEmpty ? '0' : value);
//             },
//             decoration: InputDecoration(
//               enabledBorder: OutlineInputBorder(
//                 borderSide: BorderSide(
//                   color: !controller.variationIndex.contains(widget.index)
//                       ? Color(0xffD7D9DE)
//                       : Colors.red,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         RSizedBox(width: 6),

//         //Add / Delete Button
//         InkWell(
//           onTap: () {
//             controller.dataList.removeAt(widget.index);
//             controller.update();
//           },
//           child: Icon(
//             MdiIcons.trashCanOutline,
//             color: AcnooAppColors.k06,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class CustomVariationTile extends StatefulWidget {
//   const CustomVariationTile({
//     super.key,
//     this.hasColor = true,
//     this.hasSize = true,
//     this.hasWeight = true,
//     this.hasCapacity = true,
//     this.hasType = true,
//     this.hasQuantity = true,
//   });

//   final bool hasColor;
//   final bool hasSize;
//   final bool hasWeight;
//   final bool hasCapacity;
//   final bool hasType;
//   final bool hasQuantity;

//   @override
//   State<CustomVariationTile> createState() => _CustomVariationTileState();
// }

// class _CustomVariationTileState extends State<CustomVariationTile> {
//   //---------Dropdown Customization Props-----------//
//   final _isExpanded = true;
//   final _commonButtonStyle = ButtonStyleData(width: 0);

//   final _commonIconStyle = IconStyleData(
//     icon: Icon(FeatherIcons.chevronDown),
//     iconSize: 16,
//   );

//   final _commonTextStyle = AcnooTextStyle.kSubtitleText.copyWith(
//     fontSize: 16.sp,
//     color: AcnooAppColors.k02,
//   );

//   final OutlineInputBorder _commonEnabledBorder = OutlineInputBorder(
//     borderRadius: BorderRadius.circular(0),
//     borderSide: BorderSide(color: AcnooAppColors.kLine),
//   );
//   final OutlineInputBorder _commonFocusedBorder = OutlineInputBorder(
//     borderRadius: BorderRadius.circular(0),
//     borderSide: BorderSide(
//       color: AcnooAppColors.kPrimary,
//       width: 1.5,
//     ),
//   );
//   final OutlineInputBorder _commonErrorBorder = OutlineInputBorder(
//     borderRadius: BorderRadius.circular(0),
//     borderSide: BorderSide(
//       color: AcnooAppColors.k06,
//       width: 1.5,
//     ),
//   );
//   final OutlineInputBorder _commonFocusedErrorBorder = OutlineInputBorder(
//     borderRadius: BorderRadius.circular(0),
//     borderSide: BorderSide(
//       color: AcnooAppColors.kPrimary,
//       width: 1.5,
//     ),
//   );
//   //---------Dropdown Customization Props-----------//

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final windowSize = Size.fromWidth(constraints.maxWidth);

//         return Wrap(
//           children: [
//             //-------Color Dropdown-------//
//             widget.hasColor
//                 ? SizedBox(
//                     width: windowSize.width / 3,
//                     child: DropdownButtonFormField2(
//                       buttonStyleData: _commonButtonStyle,
//                       iconStyleData: _commonIconStyle,
//                       isExpanded: _isExpanded,
//                       style: _commonTextStyle,
//                       decoration: InputDecoration(
//                         hintText: 'Color',
//                         enabledBorder: _commonEnabledBorder,
//                         focusedBorder: _commonFocusedBorder,
//                         errorBorder: _commonErrorBorder,
//                         focusedErrorBorder: _commonFocusedErrorBorder,
//                       ),

//                       // TODO: Replace this list with Color list from API @devprinxe
//                       items: List.generate(
//                         5,
//                         (index) => DropdownMenuItem(
//                             child: Text('Black ${index + 1}'), value: index),
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   )
//                 : SizedBox.shrink(),

//             //-------Size Dropdown-------//
//             widget.hasSize
//                 ? SizedBox(
//                     width: windowSize.width / 3,
//                     child: DropdownButtonFormField2(
//                       buttonStyleData: _commonButtonStyle,
//                       iconStyleData: _commonIconStyle,
//                       isExpanded: _isExpanded,
//                       style: _commonTextStyle,
//                       decoration: InputDecoration(
//                         hintText: 'Size',
//                         enabledBorder: _commonEnabledBorder,
//                         focusedBorder: _commonFocusedBorder,
//                         errorBorder: _commonErrorBorder,
//                         focusedErrorBorder: _commonFocusedErrorBorder,
//                       ),
//                       // TODO: Replace this list with Size list from API @devprinxe
//                       items: List.generate(
//                         5,
//                         (index) => DropdownMenuItem(
//                             child: Text('Size ${index + 1}'), value: index),
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   )
//                 : SizedBox.fromSize(),

//             //-------Weight Dropdown-------//
//             widget.hasWeight
//                 ? SizedBox(
//                     width: windowSize.width / 3,
//                     child: DropdownButtonFormField2(
//                       buttonStyleData: _commonButtonStyle,
//                       iconStyleData: _commonIconStyle,
//                       isExpanded: _isExpanded,
//                       style: _commonTextStyle,
//                       decoration: InputDecoration(
//                         hintText: 'Weight',
//                         enabledBorder: _commonEnabledBorder,
//                         focusedBorder: _commonFocusedBorder,
//                         errorBorder: _commonErrorBorder,
//                         focusedErrorBorder: _commonFocusedErrorBorder,
//                       ),
//                       // TODO: Replace this list with Weight list from API @devprinxe
//                       items: List.generate(
//                         5,
//                         (index) => DropdownMenuItem(
//                             child: Text('Weight ${index + 1}'), value: index),
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   )
//                 : SizedBox.shrink(),

//             //-------Capacity Dropdown-------//
//             widget.hasCapacity
//                 ? SizedBox(
//                     width: windowSize.width / 3,
//                     child: DropdownButtonFormField2(
//                       buttonStyleData: _commonButtonStyle,
//                       iconStyleData: _commonIconStyle,
//                       isExpanded: _isExpanded,
//                       style: _commonTextStyle,
//                       decoration: InputDecoration(
//                         hintText: 'Capacity',
//                         enabledBorder: _commonEnabledBorder,
//                         focusedBorder: _commonFocusedBorder,
//                         errorBorder: _commonErrorBorder,
//                         focusedErrorBorder: _commonFocusedErrorBorder,
//                       ),
//                       // TODO: Replace this list with Capacity list from API @devprinxe
//                       items: List.generate(
//                         5,
//                         (index) => DropdownMenuItem(
//                             child: Text('Capacity ${index + 1}'), value: index),
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   )
//                 : SizedBox.shrink(),

//             //-------Type Dropdown-------//
//             widget.hasType
//                 ? SizedBox(
//                     width: windowSize.width / 3,
//                     child: DropdownButtonFormField2(
//                       buttonStyleData: _commonButtonStyle,
//                       iconStyleData: _commonIconStyle,
//                       isExpanded: _isExpanded,
//                       style: _commonTextStyle,
//                       decoration: InputDecoration(
//                         hintText: 'Type',
//                         enabledBorder: _commonEnabledBorder,
//                         focusedBorder: _commonFocusedBorder,
//                         errorBorder: _commonErrorBorder,
//                         focusedErrorBorder: _commonFocusedErrorBorder,
//                       ),

//                       // TODO: Replace this list with Type list from API @devprinxe
//                       items: List.generate(
//                         5,
//                         (index) => DropdownMenuItem(
//                             child: Text('Type ${index + 1}'), value: index),
//                       ),
//                       onChanged: (value) {},
//                     ),
//                   )
//                 : SizedBox.shrink(),

//             //-------Quantity Field-------//
//             widget.hasQuantity
//                 ? SizedBox(
//                     width: windowSize.width / 3,
//                     child: TextFormField(
//                       decoration: InputDecoration(
//                         hintText: 'QTY',
//                         enabledBorder: _commonEnabledBorder,
//                         focusedBorder: _commonFocusedBorder,
//                         errorBorder: _commonErrorBorder,
//                         focusedErrorBorder: _commonFocusedErrorBorder,
//                       ),
//                     ),
//                   )
//                 : SizedBox.shrink()
//           ],
//         );
//       },
//     );
//   }
// }
