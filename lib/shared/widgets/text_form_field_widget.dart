import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/constants/colors.dart';

class MealTripsTextFieldWidget extends StatelessWidget {
  final String? hintText;
  final TextEditingController controller;
  final Widget? prefixIcon, suffixIcon;
  final Color? fillColor, hintColor;
  final bool? filled, hideBorder;
  
  const MealTripsTextFieldWidget({
    super.key,
    this.hintText,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.fillColor,
    this.filled,
    this.hideBorder,
    this.hintColor
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(0.5).r,
      height: 45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6).r,
      ),
      child: TextFormField(        
        cursorColor: hintColor ?? MealTripsColors.brandBlack,
        controller: controller,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: MealTripsColors.brandBlack,
        ),
        decoration: InputDecoration(
          suffixIconConstraints: const BoxConstraints(
            maxWidth: 30,
          ),
          fillColor: fillColor ?? MealTripsColors.dimWhite,
          filled: filled ?? true,
          prefixIconConstraints: BoxConstraints(
            maxWidth: 150.w,
            maxHeight: 50
          ),
          hintText: hintText,
          hintStyle: Theme.of(context).textTheme.bodySmall,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          enabledBorder: hideBorder ?? false ? null : const OutlineInputBorder().copyWith(
            borderRadius: BorderRadius.circular(6).r,
            borderSide: BorderSide(
              color: MealTripsColors.lightBlack,
              width: 0.2
            )
          ),
          focusedBorder: const OutlineInputBorder().copyWith(
            borderRadius: BorderRadius.circular(6).r,
            borderSide: BorderSide(
              color: MealTripsColors.lightBlack,
              width: 0.2
            ),
          ),
        ),
      ),
    );
  }
}