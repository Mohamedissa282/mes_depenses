import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';

class ObjectifButon extends StatelessWidget {
  
  final void Function()? onTap;
  final Color? bkgColor;
  final Color? colorText;
 final Widget? child;
  const ObjectifButon({super.key, required this.child, required this.onTap, required this.bkgColor, required this.colorText});

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: onTap,
      child: Container(
        height: screenHeigth * 0.065,
        width: double.infinity,
        decoration: BoxDecoration(
          color: bkgColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: child
      ),
    );
  }
}
