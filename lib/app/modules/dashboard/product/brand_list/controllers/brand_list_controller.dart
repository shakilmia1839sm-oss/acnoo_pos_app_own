import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandListController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController searchController = TextEditingController();

  RxList<String> brandList = <String>[].obs;
}
