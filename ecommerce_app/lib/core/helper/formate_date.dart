import 'package:intl/intl.dart';

String formatDate(String inputDate) {
  DateTime dateTime =
      DateFormat("EEE, dd MMM yyyy HH:mm:ss 'GMT'").parseUtc(inputDate);
  dateTime = dateTime.toLocal();
  return DateFormat("dd MMM, hh:mm a").format(dateTime);
}
