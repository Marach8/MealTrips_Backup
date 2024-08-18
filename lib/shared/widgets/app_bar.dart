import 'package:flutter/material.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/colors.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/back_arrow_widget.dart';

class MealTripsAppBarWithBackArrow extends StatelessWidget implements PreferredSizeWidget{
  final List<Widget>? actions;
  final Widget? title, flexibleSpace, leading;
  final bool? centerTitle;
  final PreferredSizeWidget? bottom;
  final Color? backgroundColor;
  final double? leadingWidth;


  const MealTripsAppBarWithBackArrow({
    super.key,
    this.actions,
    this.title,
    this.centerTitle,
    this.bottom,
    this.leading,
    this.flexibleSpace,
    this.backgroundColor,
    this.leadingWidth
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: AppBar(
        elevation: 0,
        //shadowColor: MealTripsColors.transparent,
        backgroundColor: backgroundColor ?? MealTripsColors.white,
        flexibleSpace: flexibleSpace,
        automaticallyImplyLeading: false,
        centerTitle: centerTitle,
        leading: leading ?? const MealTripsBackArrowWidget(),
        leadingWidth: leadingWidth ?? 40,
        title: title,
        actions: actions,
        bottom: bottom,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); 
}




class MealTripsAppBar extends StatelessWidget implements PreferredSizeWidget{
  final List<Widget>? actions;
  final Widget? title, flexibleSpace, leading;
  final bool? centerTitle;
  final PreferredSizeWidget? bottom;
  final Color? backgroundColor;
  final double? leadingWidth;


  const MealTripsAppBar({
    super.key,
    this.actions,
    this.title,
    this.centerTitle,
    this.bottom,
    this.leading,
    this.flexibleSpace,
    this.backgroundColor,
    this.leadingWidth
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: AppBar(
        elevation: 0,
        backgroundColor: backgroundColor ?? MealTripsColors.white,
        flexibleSpace: flexibleSpace,
        automaticallyImplyLeading: false,
        centerTitle: centerTitle,
        leading: leading,
        leadingWidth: leadingWidth ?? 40,
        title: title,
        actions: actions,
        bottom: bottom,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); 
}
