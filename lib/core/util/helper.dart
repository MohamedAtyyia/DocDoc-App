import 'package:docdoc_app/core/util/enum.dart';

List<String> getHoursBetween(String startTime, String endTime) {
  List<String> hours = [];
  startTime = startTime.replaceAll("AM", "").replaceAll("PM", "").trim();
  endTime = endTime.replaceAll("AM", "").replaceAll("PM", "").trim();

  int startHour = int.parse(startTime.split(":")[0]);
  int endHour = int.parse(endTime.split(":")[0]);

  for (int i = startHour; i <= endHour; i++) {
    String period = i >= 12 ? "PM" : "AM";
    String hour = "${i.toString().padLeft(2, '0')}:00 $period";
    hours.add(hour);
  }
  return hours;
}

String formatTime(String time) {
  String clean = time.replaceAll("AM", "").replaceAll("PM", "").trim();
  int hour = int.parse(clean.split(":")[0]);
  String period = hour >= 12 ? "PM" : "AM";
  int hour12 = hour % 12 == 0 ? 12 : hour % 12;

  return "${hour12.toString().padLeft(2, '0')}:00 $period";
}

String formatDate(DateTime date) =>
    "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";

String detrminAppointment(AppointmentType appointmentType) {
  switch (appointmentType) {
    case AppointmentType.inPerson:
      return "In Person";
    case AppointmentType.video:
      return "Vido Call";
    default:
      return "Phone Call";
  }
}
String getDayNameEnglish(DateTime date) {
  switch (date.weekday) {
    case 1: return "Monday";
    case 2: return "Tuesday";
    case 3: return "Wednesday";
    case 4: return "Thursday";
    case 5: return "Friday";
    case 6: return "Saturday";
    case 7: return "Sunday";
    default: return "";
  }
}

