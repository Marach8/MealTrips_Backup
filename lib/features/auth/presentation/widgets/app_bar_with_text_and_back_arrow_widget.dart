import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAppBarWithBackArrowAndTextOnly extends StatelessWidget implements PreferredSizeWidget{
  final String text;
  final Widget? leading;
  const MealTripsAppBarWithBackArrowAndTextOnly({
    super.key,
    this.leading,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsAppBarWithBackArrow(
      centerTitle: true,
      leading: leading,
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