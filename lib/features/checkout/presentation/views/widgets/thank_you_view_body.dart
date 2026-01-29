import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/custom_check_icon.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/custom_dashed_line.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/thank_you_container.dart';
import 'package:flutter/material.dart';

class ThankYouViewBody extends StatelessWidget {
  const ThankYouViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ThankYouContainer(),
        Positioned(
          bottom: MediaQuery.of(context).size.height * 0.25 + 18,
          left: 25 + 20,
          right: 25 + 20,
          child: CustomDashedLine(),
        ),
        Positioned(
          left: 0,
          bottom: MediaQuery.of(context).size.height * 0.25,
          child: CircleAvatar(radius: 18, backgroundColor: Colors.white),
        ),

        Positioned(
          right: 0,
          bottom: MediaQuery.of(context).size.height * 0.25,
          child: CircleAvatar(radius: 18, backgroundColor: Colors.white),
        ),

        Positioned(top: 0, left: 0, right: 0, child: CustomCheckIcon()),
      ],
    );
  }
}
