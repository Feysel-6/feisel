import 'package:intl/intl.dart';
import 'package:feisel/core/configs/configs.dart';

class fHelp{
  static String formatHour(){
    int hour12 = DateTime.now().hour % 12;

    if (hour12 == 0) {
      hour12 = 12;
    }

    return hour12.toString().padLeft(2, '0');
    // return DateTime.now().hour.toString().padLeft(2, '0');
  }

  static String formatMinute(){
    return DateTime.now().minute.toString().padLeft(2, '0');
  }

  static String formatDate(){
    return DateFormat(fDateFormat).format(DateTime.now());
  }
}