import 'package:docdoc_app/Feature/home/data/model/gocernrate_mode.dart';

class City {
  final int id;
  final String name;
  final Governrate governrate;

  City({
    required this.id,
    required this.name,
    required this.governrate,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      governrate: Governrate.fromJson(json['governrate']),
    );
  }
}

