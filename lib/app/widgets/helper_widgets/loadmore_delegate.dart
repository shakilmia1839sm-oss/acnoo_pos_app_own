import 'package:flutter/material.dart';
import 'package:loadmore/loadmore.dart';

class CustomLoadMoreDelegate extends LoadMoreDelegate {
  @override
  Widget buildChild(LoadMoreStatus status,
      {LoadMoreTextBuilder builder = DefaultLoadMoreTextBuilder.english}) {
    switch (status) {
      case LoadMoreStatus.loading:
        return CircularProgressIndicator();

      case LoadMoreStatus.nomore:
        return Text("No More Data");

      case LoadMoreStatus.fail:
        return Text("No More Data");

      default:
        break;
    }
    return SizedBox();
  }
}
