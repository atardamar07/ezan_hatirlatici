import 'package:flutter/material.dart';

/// "SS:DD" saatini telefonun 12/24 saat ayarına göre yazar ("17:05" → "5:05 PM").
/// Rakamlar ve düzen her dilde aynı kalsın diye yalnızca ÖÖ/ÖS kısaltması yerelleştirilir.
String clockText(BuildContext context, String hhmm) {
  final match = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(hhmm);
  if (match == null || MediaQuery.alwaysUse24HourFormatOf(context)) return hhmm;

  final hour = int.parse(match[1]!);
  final loc = MaterialLocalizations.of(context);
  final period = hour < 12 ? loc.anteMeridiemAbbreviation : loc.postMeridiemAbbreviation;
  return '${hour % 12 == 0 ? 12 : hour % 12}:${match[2]} $period';
}
