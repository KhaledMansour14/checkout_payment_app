import 'package:checkout_payment_app/features/checkout/presentation/views/payment_details_view.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/cart_button.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/cart_info_item.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/cart_total_price.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/payment_method_bottom_sheet.dart';
import 'package:flutter/material.dart';

class MyCartViewBody extends StatelessWidget {
  const MyCartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Expanded(child: Image.asset('assets/basket_image.png')),
          const SizedBox(height: 20),
          const OrderInfoItem(title: 'Order Subtotal', value: r'$120.50'),
          const SizedBox(height: 3),
          const OrderInfoItem(title: 'Shipping', value: r'$10'),
          const SizedBox(height: 3),
          const OrderInfoItem(title: 'Tax', value: r'$12'),
          const Divider(thickness: 2, color: Color(0xffC7C7C7), height: 34),
          const TotalPrice(title: 'Total', value: r'$142.50'),
          SizedBox(height: 16),
          CustomButton(
            text: 'Complete Payment',
            onTap: () {
              showModalBottomSheet(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                context: context,
                builder: (context) {
                  return PaymentMethodBottomSheet();
                },
              );
            },
          ),
          SizedBox(height: 12),
        ],
      ),
    );
  }
}
