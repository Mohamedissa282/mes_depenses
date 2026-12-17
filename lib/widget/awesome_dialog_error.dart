import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mes_depenses/generated/l10n.dart';

void ShowDialog(BuildContext context, String desc) {
  AwesomeDialog(
    context: context,
    dialogType: DialogType.error,
    animType: AnimType.rightSlide,
    descTextStyle: TextStyle(fontWeight: FontWeight.bold),
    btnOkColor: Colors.red,
    desc: desc,

    btnOkOnPress: () {},
  )..show();
}

void ShowDialogInfo(BuildContext context,String title, String desc, void Function()? btnOkOnPress, void Function()? btnCancelOnPress) {
  AwesomeDialog(
    context: context,
    dialogType: DialogType.warning,
    animType: AnimType.scale,
    title: title,
    desc: desc,
    titleTextStyle: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    descTextStyle: const TextStyle(
      fontSize: 15,
      color: Colors.black87,
      height: 1.5,
    ),
    btnCancelText: S.of(context).cancel,
    btnCancelColor: Colors.grey,
    btnCancelOnPress: btnCancelOnPress,
    btnOkText: S.of(context).delete,
    btnOkColor: Colors.red,
    btnOkOnPress: btnOkOnPress
  ).show();
}