class AuthModel {
  final String token;
  final String userName;

  AuthModel({
    required this.token,
    required this.userName,
  });

  /// Factory constructor to create an AuthModel from JSON
  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      token: json['token'] ?? '',
      userName: json['username'] ?? '',
    );
  }

  /// Convert AuthModel to JSON (useful for sending data back to API)
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'userName': userName,
    };
  }
}
