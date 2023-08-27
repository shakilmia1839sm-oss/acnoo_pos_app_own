import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../controllers/category_list_controller.dart';

class AddCategoryView extends GetView<CategoryListController> {
  const AddCategoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Category'),
      ),
      body: AcnooScaffoldContainer(
        topBar: Padding(
          padding: REdgeInsets.all(24),
          child: TextFormField(
            decoration: InputDecoration(
              labelText: 'Category Name',
              hintText: 'Enter Category Name',
            ),
          ),
        ),
        child: Wrap(
          children: [],
        ),
      ),
    );
  }
}
