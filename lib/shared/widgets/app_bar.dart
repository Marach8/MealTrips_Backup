import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAppBarWithBackArrow extends StatelessWidget implements PreferredSizeWidget{
  final List<Widget>? actions;
  final Widget? title, flexibleSpace, leading;
  final bool? centerTitle;
  final PreferredSizeWidget? bottom;
  final Color? backgroundColor;
  final double? leadingWidth;
  final TextStyle? style;
  final String? titleText;
  final VoidCallback? additionalTask;


  const MealTripsAppBarWithBackArrow({
    super.key,
    this.actions,
    this.title,
    this.centerTitle,
    this.bottom,
    this.leading,
    this.flexibleSpace,
    this.backgroundColor,
    this.leadingWidth,
    this.style,
    this.titleText,
    this.additionalTask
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
        leading: leading ?? MealTripsBackArrowWidget(additionalTask: additionalTask),
        leadingWidth: leadingWidth ?? 20,
        title: title ?? Text(titleText ?? MealTripsOtherStrings.EMPTY_STRING),
        titleTextStyle: style ?? Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: MealTripsColors.brandBlack
        ),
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
  final TextStyle? style;
  final String? titleText;


  const MealTripsAppBar({
    super.key,
    this.actions,
    this.title,
    this.centerTitle,
    this.bottom,
    this.leading,
    this.flexibleSpace,
    this.backgroundColor,
    this.leadingWidth,
    this.style,
    this.titleText,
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
        title: title ?? Text(titleText ?? MealTripsOtherStrings.EMPTY_STRING),
        titleTextStyle: style ?? Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: MealTripsColors.brandBlack
        ),
        actions: actions,
        bottom: bottom,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); 
}
