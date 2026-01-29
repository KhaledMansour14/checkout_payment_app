import 'package:checkout_payment_app/core/utils/styles.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/card_info_widget.dart';
import 'package:checkout_payment_app/features/checkout/presentation/views/widgets/payment_info_item.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ThankYouContainer extends StatelessWidget {
  const ThankYouContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 46),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFFEDEDED),
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(top: 50 + 16, left: 16, right: 16),
          child: Column(
            children: [
              Text('Thank You!', style: Styles.style25),
              Text('Your transaction was successful', style: Styles.style20),
              SizedBox(height: 42),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    PaymentItemInfo(title: 'Date', value: '1/24/2023'),
                    SizedBox(height: 20),
                    PaymentItemInfo(title: 'Time', value: '10:15 AM'),
                    SizedBox(height: 20),
                    PaymentItemInfo(title: 'To', value: 'Sam Louis'),
                  ],
                ),
              ),

              SizedBox(height: 30),
              Divider(thickness: 2, color: Color(0xffC7C7C7)),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    PaymentItemInfo(
                      title: 'Total ',
                      value: '\$250.00',
                      isBold: true,
                    ),
                    SizedBox(height: 30),
                    CardInfoWidget(),
                  ],
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(FontAwesomeIcons.barcode),
                  SizedBox(width: 8),
                  Container(
                    width: 120,
                    height: 58,
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff34A853), width: 2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        'PAID',
                        style: Styles.style24SemiBold.copyWith(
                          color: Color(0xff34A853),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.25 / 2 - 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
