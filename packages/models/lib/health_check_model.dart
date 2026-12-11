class HealthCheckModel {
  const HealthCheckModel({
    required this.id,
    required this.status,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String status;
  final String message;
  final DateTime createdAt;

  factory HealthCheckModel.fromJson(Map<String, dynamic> json) {
    return HealthCheckModel(
      id: json['id']?.toString() ?? '',
      status: json['status']?.toString() ?? 'unknown',
      message: json['message']?.toString() ?? '',
      createdAt:
          DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'status': status,
    'message': message,
    'created_at': createdAt.toIso8601String(),
  };
}
