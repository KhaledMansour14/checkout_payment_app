import 'package:checkout_payment_app/core/utils/styles.dart';
import 'package:flutter/material.dart';

class PaymentItemInfo extends StatelessWidget {
  const PaymentItemInfo({
    super.key,
    required this.title,
    required this.value,
    this.isBold = false,
  });

  final String title;
  final String value;
  final bool isBold;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: isBold ? Styles.style24SemiBold : Styles.style18),
        Text(
          value,
          style: isBold ? Styles.style24SemiBold : Styles.style18SemiBold,
        ),
      ],
    );
  }
}
