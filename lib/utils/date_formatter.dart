String formatDate(DateTime date, String languageCode) {
  return "${date.day} ${_monthName(date.month, languageCode)} ${date.year} – ${_two(date.hour)}:${_two(date.minute)}";
}

String _monthName(int m, String languageCode) {
  const monthsFr = [
    "janv.",
    "févr.",
    "mars",
    "avr.",
    "mai",
    "juin",
    "juil.",
    "août",
    "sept.",
    "oct.",
    "nov.",
    "déc."
  ];

  const monthsEn = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];

  return languageCode == 'en'
      ? monthsEn[m - 1]
      : monthsFr[m - 1];
}

String _two(int n) => n.toString().padLeft(2, '0');