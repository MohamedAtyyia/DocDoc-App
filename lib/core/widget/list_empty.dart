import 'package:docdoc_app/core/util/assets.dart';
import 'package:flutter/material.dart';

class ListIsEmptyWidget extends StatelessWidget {
  const ListIsEmptyWidget({super.key, });
  @override
  Widget build(BuildContext context) {
    return Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(Assets.listIsEmpty),
                    ),
                  );
  }
}
