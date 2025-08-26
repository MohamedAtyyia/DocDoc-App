import 'package:docdoc_app/Feature/home/data/model/specializat_data.dart';

class SpecializationsResponse {
  final List<SpecializationData> data;

  SpecializationsResponse({
    required this.data,
  });

  factory SpecializationsResponse.fromJson(Map<String, dynamic> json) {
    return SpecializationsResponse(
    
      data: (json['data'] as List)
          .map((e) => SpecializationData.fromJson(e))
          .toList(),
     
    );
  }
}

