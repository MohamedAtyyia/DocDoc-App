import 'package:docdoc_app/Feature/booking/screens/widget/custom_app_bar.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_text_booking.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_doctor.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/service/url_luncher_service.dart';
import 'package:docdoc_app/core/util/app_const.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:flutter/material.dart';

class DetailsDoctorScreen extends StatelessWidget {
  const DetailsDoctorScreen({super.key, required this.doctorModel});
  final Doctor doctorModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: doctorModel.name),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConst.paddingHorizntel,
        ),
        child: ListView(
          children: [
            Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShowItemDoctor(doctorModel: doctorModel),
                ShowTextBooking(title: 'About me'),
                ShowText(title: doctorModel.description),
                ShowTextBooking(title: 'Working Time'),
                ShowText(
                  title: '${doctorModel.startTime} to ${doctorModel.endTime}',
                ),
                ShowTextBooking(title: 'email'),
                ShowText(
                  title: doctorModel.email,
                  decoration: TextDecoration.underline,
                  onTap: () {
                    AppLauncherService.sendEmail(
                      email: 'moadd@gmail.com',
                      subject: 'DOCDOC App',
                      body: 'Hello',
                    );
                  },
                ),
                ShowTextBooking(title: 'Phone'),
                ShowText(
                  title: doctorModel.phone,
                  decoration: TextDecoration.underline,
                  onTap: () {
                    AppLauncherService.makePhoneCall(doctorModel.phone);
                  },
                ),

                ShowTextBooking(title: 'Price'),
                ShowText(title: '\$${doctorModel.appointPrice}.00'),

                ShowTextBooking(title: 'address'),
                ShowText(title: doctorModel.address),
                const SizedBox(height: 12),
                CustomBottom(
                  title: 'Make An Appointment',
                  onTap: () =>
                      context.pushNamed(AppRoutName.detrmineDateBooking,arguments: doctorModel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ShowText extends StatelessWidget {
  const ShowText({super.key, required this.title, this.decoration, this.onTap});
  final String title;
  final TextDecoration? decoration;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        title,

        style: TextStyle(
          decoration: decoration,
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: Color(0xff757575),
        ),
      ),
    );
  }
}
