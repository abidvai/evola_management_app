enum PaymentMethod { stripe, paypal }

class PaymentListModel {
  final String title;
  final String paymentId;
  final PaymentMethod method;
  final int amount;

  const PaymentListModel({
    required this.title,
    required this.paymentId,
    required this.method,
    required this.amount,
  });
}
