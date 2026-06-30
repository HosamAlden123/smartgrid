import 'package:easy_localization/easy_localization.dart';

String fmt(double v, [int digits = 1]) =>
    NumberFormat.decimalPatternDigits(locale: 'ar', decimalDigits: digits)
        .format(v);
String fmtInt(num v) => NumberFormat.decimalPattern('ar').format(v);
