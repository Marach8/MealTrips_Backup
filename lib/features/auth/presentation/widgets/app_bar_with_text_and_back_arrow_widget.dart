import 'package:flutter/material.dart';
import '../../../../shared/utils/constants/colors.dart';
import '../../../../shared/widgets/app_bar.dart';

class MealTripsAppBarWithBackArrowAndTextOnly extends StatelessWidget implements PreferredSizeWidget{
  final String text;
  const MealTripsAppBarWithBackArrowAndTextOnly({
    super.key,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsAppBarWithBackArrow(
      title: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: MealTripsColors.brandBlack
        ),
      )
    );
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}