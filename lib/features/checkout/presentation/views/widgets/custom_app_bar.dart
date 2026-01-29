import 'package:checkout_payment_app/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

AppBar CustomAppBar(final String? title, final BuildContext context) {
  return AppBar(
    leading: GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Center(
        child: SvgPicture.asset(
          'assets/icons/back_icon.svg',
          width: 24,
          height: 24,
        ),
      ),
    ),
    elevation: 0,
    centerTitle: true,
    backgroundColor: Colors.transparent,
    title: Text(title ?? '', style: Styles.style24SemiBold),
  );
}
