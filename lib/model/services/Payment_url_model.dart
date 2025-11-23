

class PaymentUrlModel {
  final String checkoutUrl;

  PaymentUrlModel({
    required this.checkoutUrl,
  });

  PaymentUrlModel copyWith({
    String? checkoutUrl,
  }) =>
      PaymentUrlModel(
        checkoutUrl: checkoutUrl ?? this.checkoutUrl,
      );

  factory PaymentUrlModel.fromJson(Map<String, dynamic> json) => PaymentUrlModel(
    checkoutUrl: json["checkout_url"],
  );

  Map<String, dynamic> toJson() => {
    "checkout_url": checkoutUrl,
  };
}
