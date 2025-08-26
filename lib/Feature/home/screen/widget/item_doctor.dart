import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/widget/show_image_network.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShowItemDoctor extends StatelessWidget {
  const ShowItemDoctor({super.key, this.onTap, this.doctorModel});
  final VoidCallback? onTap;
  final Doctor? doctorModel;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
        child: Row(
          spacing: 24,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ShowImageNerwork(
              urlImage:
                  //  doctorModel.photo!,
                  'https://tse1.mm.bing.net/th/id/OIP.4GcAiEgbQue28cWN1vQdGgHaLH?w=1333&h=2000&rs=1&pid=ImgDetMain&o=7&rm=3',
              width: 80.h,
              height: 110.h,
            ),
            Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctorModel?.name ?? "nullnullnullnull",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Text(
                  doctorModel?.description ?? "nullnullnullnullnullnull",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff757575),
                  ),
                ),
                SizedBox(
                  width: context.width * .5,
                  child: Text(
                    doctorModel?.address ?? 'null',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff757575),
                    ),
                  ),
                ),
                Text(
                  doctorModel?.startTime ?? 'nullnullnullnull',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff757575),
                  ),
                ),
             
              ],
            ),
          ],
        ),
      ),
    );
  }
}
