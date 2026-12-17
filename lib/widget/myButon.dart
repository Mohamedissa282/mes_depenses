import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';

class Mybuton extends StatelessWidget {
  
  final void Function()? onTap;
  final Widget? child;
  const new({super.key, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    double screenWith = MediaQuery.of(context).size.width;
    double screenHeigth = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: onTap,
      child: Container(
        height: screenHeigth * 0.066,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child:child
        ),
      ),
    );
  }
}
