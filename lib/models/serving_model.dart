class ServingModel {
  final String serves;
  final int totalItems;

  ServingModel({required this.serves, required this.totalItems});

  factory ServingModel.fromJson(Map<String, dynamic> json) {
    return ServingModel(
      serves: json['serves'] ?? '',
      totalItems: json['total_items'] ?? 0,
    );
  }
}