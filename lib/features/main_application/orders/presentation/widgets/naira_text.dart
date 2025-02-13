import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NairaText extends StatelessWidget {
  final String text;
  final TextStyle style;

  const NairaText(
    this.text, {
    required this.style,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: "$naira ",
        style: style.copyWith(
            // fontFamily: 'Roboto',
            ),
        children: [
          TextSpan(
            text: text,
            style: style,
          ),
        ],
      ),
    );
  }
}

String naira =
    NumberFormat.simpleCurrency(locale: Platform.localeName, name: 'NGN')
        .currencySymbol;
