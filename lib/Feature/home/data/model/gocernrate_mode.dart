class Governrate {
  final int id;
  final String name;

  Governrate({
    required this.id,
    required this.name,
  });

  factory Governrate.fromJson(Map<String, dynamic> json) {
    return Governrate(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }
}
