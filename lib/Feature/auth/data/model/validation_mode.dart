class ValidationModel {
  List<String>? email;
  List<String>? phone;

  ValidationModel({this.email, this.phone});

  factory ValidationModel.fromJson(Map<String, dynamic> json) {
    return ValidationModel(
      email:
          (json['email'] as List<dynamic>?)?.map((e) => e as String).toList(),
      phone:
          (json['phone'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );
  }
  Map<String, dynamic> toJson() => {
        'email': email,
        'phone': phone,
      };
}