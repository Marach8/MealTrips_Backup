import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mealtrips_vendor_v2/shared/shared_export.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/widget_themes/text_theme.dart';

class OrderProgressIndicator extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool isDone;
  final IconData icon;

  const OrderProgressIndicator({
    super.key,
    required this.title,
    this.subtitle,
    required this.isDone,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: isDone
              ? MealTripsColors.brandGreen
              : MealTripsColors.brandGreen.withAlpha(90),
          radius: 12,
          child: Icon(
            icon,
            color: isDone ? MealTripsColors.white : MealTripsColors.brandGreen,
            size: 14,
          ),
        ),
        const Gap(18),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.bodyLarge.copyWith(
                fontSize: 14,
                color: isDone
                    ? MealTripsColors.brandGreen
                    : MealTripsColors.blackLow,
              ),
            ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: context.bodyMedium.copyWith(
                  fontSize: 12,
                  color: isDone ? null : MealTripsColors.blackLow,
                ),
              ),
          ],
        )
      ],
    );
  }
}
