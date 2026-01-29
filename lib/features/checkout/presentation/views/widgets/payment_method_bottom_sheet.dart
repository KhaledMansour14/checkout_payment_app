import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/cart_button.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/payment_methods_list_view.dart';
import 'package:flutter/material.dart';

class PaymentMethodBottomSheet extends StatelessWidget {
  const PaymentMethodBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: const Column(
        children: [
          SizedBox(height: 16),

          Center(child: PaymentMethodsListView()),
          SizedBox(height: 32),
          CustomButton(text: 'Continue'),
        ],
      ),
    );
  }
}
