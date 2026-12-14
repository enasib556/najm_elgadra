import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// "الأحد 22/11" for [date], in the current locale.
String rentalDayLabel(BuildContext context, DateTime date) {
  final name = DateFormat.EEEE(Localizations.localeOf(context).toString()).format(date);
  return '$name ${date.day}/${date.month}';
}

/// Month title, e.g. "نوفمبر 2026".
String rentalMonthLabel(BuildContext context, DateTime month) =>
    DateFormat.yMMMM(Localizations.localeOf(context).toString()).format(month);
