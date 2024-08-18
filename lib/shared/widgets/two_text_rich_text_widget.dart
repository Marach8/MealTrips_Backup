import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';


class MealTripsTwoTextRichTextWidget extends StatelessWidget {
  final String text1, text2;
  final VoidCallback? text2OnTap;
  final TextStyle? textStyle1, textStyle2;

  const MealTripsTwoTextRichTextWidget({
    super.key,
    required this.text1,
    required this.text2,
    required this.text2OnTap,
    required this.textStyle1,
    required this.textStyle2
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: text1,
            style: textStyle1
          ),
          TextSpan(
            text: text2,
            style: textStyle2,
            recognizer: TapGestureRecognizer()..onTap = text2OnTap
          )
        ]
      )
    );
  }
}