import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';

// class AppointmentResponse {
//   final AppointmentData data;

//   AppointmentResponse({
//     required this.data,
//   });

//   factory AppointmentResponse.fromJson(Map<String, dynamic> json) {
//     return AppointmentResponse(
//       data: AppointmentData.fromJson(json['data']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'data': data.toJson(),
//     };
//   }
// }

class AppointmentResponse {
  final int id;
  final Doctor doctor;
  final Patient patient;
  final String appointmentTime;
  final String appointmentEndTime;
  final String status;
  final String notes;
  final int appointmentPrice;

  AppointmentResponse({
    required this.id,
    required this.doctor,
    required this.patient,
    required this.appointmentTime,
    required this.appointmentEndTime,
    required this.status,
    required this.notes,
    required this.appointmentPrice,
  });

  factory AppointmentResponse.fromJson(Map<String, dynamic> json) {
    return AppointmentResponse(
      id: json['id'],
      doctor: Doctor.fromJson(json['doctor']),
      patient: Patient.fromJson(json['patient']),
      appointmentTime: json['appointment_time'],
      appointmentEndTime: json['appointment_end_time'],
      status: json['status'],
      notes: json['notes'],
      appointmentPrice: json['appointment_price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      // 'doctor': doctor.toJson(),
      'patient': patient.toJson(),
      'appointment_time': appointmentTime,
      'appointment_end_time': appointmentEndTime,
      'status': status,
      'notes': notes,
      'appointment_price': appointmentPrice,
    };
  }
}



class Patient {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String gender;

  Patient({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'gender': gender,
    };
  }
}
