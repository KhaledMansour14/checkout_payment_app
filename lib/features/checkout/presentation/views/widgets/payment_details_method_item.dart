import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PaymentMethodItem extends StatelessWidget {
  const PaymentMethodItem({
    super.key,
    this.isActive = false,
    required this.path,
  });

  final bool isActive;
  final String path;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      height: 62,
      width: 103,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isActive ? Color(0xff34A853) : Colors.grey,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isActive ? Color(0xff34A853).withOpacity(0.5) : Colors.grey,
            spreadRadius: isActive ? 1 : 0,
            blurRadius: isActive ? 1 : 0,
            offset: Offset(0, 0),
          ),
        ],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(child: SvgPicture.asset(path)),
    );
  }
}
