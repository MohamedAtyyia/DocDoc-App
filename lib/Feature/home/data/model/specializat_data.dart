import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';

class SpecializationData {
  final int id;
  final String name;
  final List<Doctor> doctors;

  SpecializationData({
    required this.id,
    required this.name,
    required this.doctors,
  });

  factory SpecializationData.fromJson(Map<String, dynamic> json) {
    return SpecializationData(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      doctors: (json['doctors'] as List)
          .map((e) => Doctor.fromJson(e))
          .toList(),
    );
  }
}

