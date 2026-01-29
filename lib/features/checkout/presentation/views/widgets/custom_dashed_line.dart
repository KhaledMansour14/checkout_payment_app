
import 'package:flutter/material.dart';

class CustomDashedLine extends StatelessWidget {
  const CustomDashedLine({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(height: 2, width: 4, color: Color(0xFFB8B8B8)),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              children: List.generate(
                30,
                (index) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Container(
                      height: 2,
                      width: 7,
                      color: Color(0xFFB8B8B8),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(height: 2, width: 4, color: Color(0xFFB8B8B8)),
      ],
    );
  }
}
