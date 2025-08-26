import 'package:docdoc_app/Feature/home/screen/widget/custom_sliver_list.dart';
import 'package:docdoc_app/Feature/home/screen/widget/custom_sliver_to_box_adapter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [CustomSliverToBoxAdapter(), CustomSliverList()],
      ),
    );
  }
}

