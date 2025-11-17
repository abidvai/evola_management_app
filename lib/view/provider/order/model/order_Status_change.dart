
class OrderStatusChange {
  final int id;
  final String? status;
  final bool? success;
  final String? message;

  OrderStatusChange({
    required this.id,
    this.status,
    this.success,
    this.message,
  });

  OrderStatusChange copyWith({
    int? id,
    String? status,
    bool? success,
    String? message,
  }) =>
      OrderStatusChange(
        id: id ?? this.id,
        status: status ?? this.status,
        success: success ?? this.success,
        message: message ?? this.message,
      );

  factory OrderStatusChange.fromJson(Map<String, dynamic> json) => OrderStatusChange(
    id: json["id"],
    status: json["status"],
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "status": status,
    "success": success,
    "message": message,
  };
}
