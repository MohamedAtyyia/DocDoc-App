import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.title, });
    final String? title ; 
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      title: Text(
        title??
        'Book Appointment',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      
      leading: Container(
        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 12),
      
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: BoxBorder.all(color: Color(0xffEDEDED)),
        ),
        child: Icon(FontAwesomeIcons.chevronLeft,size: 18,),
      ),
    );
  }
    @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  
  // 
  
}
