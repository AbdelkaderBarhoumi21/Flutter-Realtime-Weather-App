import 'package:jiffy/jiffy.dart';

extension FormatDateTime on DateTime {
  String get datetime =>
      Jiffy.parseFromDateTime(this).format(pattern: 'yMMMMd');
}

extension DayOFWeek on DateTime {
  String get dayofweek => Jiffy.parseFromDateTime(this).format(pattern: 'EEEE');
}
