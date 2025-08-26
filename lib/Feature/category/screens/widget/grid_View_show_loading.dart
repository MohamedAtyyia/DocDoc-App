import 'package:docdoc_app/Feature/category/screens/widget/item_all_category.dart';
import 'package:flutter/material.dart';

class GridViewToShowLoading extends StatelessWidget {
  const GridViewToShowLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) =>
                      ItemAllCategory(enable: true),
                );
  }
}