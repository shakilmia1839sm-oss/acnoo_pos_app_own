import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailsController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController purchasePriceController = TextEditingController();
  final TextEditingController salesPriceController = TextEditingController();
  Map<String, String> demoProductDetails = {
    "Category": "Man Shoes",
    "Brand": "Nike",
    "Sizes": "30, 31, 32, 35, 38, 40",
    "Colors": "Black, White, Red",
    "Unit": "Pc",
    "Purchase Price": "\$150",
    "Sales Price": "\$200",
    "In Stock": "20",
    "Free Qty": "2",
    "Stock value": "\$240.00",
  };
}
