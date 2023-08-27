import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../controllers/category_list_controller.dart';

class CategoryListView extends GetView<CategoryListController> {
  const CategoryListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Category List')),
      body: AcnooScaffoldContainer(
        topBar: Padding(
          padding: REdgeInsets.all(24),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(FeatherIcons.search),
                    hintText: 'Search here...',
                  ),
                ),
              ),
              RSizedBox(width: 16),
              InkWell(
                onTap: () => Get.toNamed('/add-new-category'),
                child: Container(
                  height: 50.h,
                  width: 50.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: AcnooAppColors.kPrimary,
                    ),
                  ),
                  child: Icon(
                    Icons.add,
                    color: AcnooAppColors.kPrimary,
                  ),
                ),
              )
            ],
          ),
        ),
        child: Column(),
      ),
    );
  }
}
