import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessDetailsAppbar extends StatelessWidget implements PreferredSizeWidget{

  const MealTripsBusinessDetailsAppbar({super.key,});

  @override
  Widget build(BuildContext context) {
    return const MealTripsAppBarWithBackArrow(
      leadingWidth: 25,
      titleText: MealTripsOtherStrings.BIZ_DETAILS
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); 
}