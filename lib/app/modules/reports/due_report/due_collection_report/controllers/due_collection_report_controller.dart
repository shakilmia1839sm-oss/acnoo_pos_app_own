import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DueCollectionReportController extends GetxController {
  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate;
  String? toDate;
  String? selectedFilter;
  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    "All Parties": null,
    "Supplier": "1",
    "Dealer": "2",
    "Retailer": "3",
    "Wholesaler": "4",
  };
  //------------Sales List Filter Properties------------//
}
