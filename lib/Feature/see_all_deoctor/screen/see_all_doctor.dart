import 'package:docdoc_app/Feature/booking/screens/widget/custom_app_bar.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_doctor.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';
String title = 'See All Doctors';
class SeeAllDoctorScreen extends StatelessWidget {
  const SeeAllDoctorScreen({super.key, required this.allDoctor});
  final List<Doctor> allDoctor;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: title),
      body: ListView.builder(
      physics: BouncingScrollPhysics(),
      itemCount: allDoctor.length,
      itemBuilder: (context, index) => ShowItemDoctor(
        doctorModel: allDoctor[index],
        onTap: () => context.pushNamed(
          AppRoutName.detailsDoctorScreen,
          arguments: allDoctor[index],
        ),
      ),
    ),
    );
  }
}





