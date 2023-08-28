import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UnitListController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  RxList<String> unitList = <String>[].obs;
}
