import 'package:flutter/material.dart';

class CustomBanner extends StatelessWidget {
  final String msg;
  const CustomBanner({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
          color: Colors.red,
          child: Center(child: Text(msg,style: TextStyle(color: Colors.white),))),
    );
  }
}
