import 'package:flutter/material.dart';

String formatDate2(DateTime date, BuildContext context) {
  return "${date.day} ${_monthName(date.month, context)} ${date.year}";
}

String _monthName(int m, BuildContext context) {
  final locale = Localizations.localeOf(context).languageCode;

  if (locale == 'en') {
    const months = [
      "jan", "feb", "mar", "apr", "may", "jun",
      "jul", "aug", "sep", "oct", "nov", "dec"
    ];
    return months[m - 1];
  }

  const months = [
    "janv.", "févr.", "mars", "avr.", "mai", "juin",
    "juil.", "août", "sept.", "oct.", "nov.", "déc."
  ];

  return months[m - 1];
}
