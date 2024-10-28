import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNavigationBarWidget extends StatelessWidget {
  const MealTripsNavigationBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
      child: Row(
        children: listOfIconsAndNames.asMap().entries.map(
          (item){
            final index = item.key;
            return MealTripsButtomNavBarItem(
              icon: item.value.last as IconData,
              label: item.value.first as String,
              onNavbarItemChanged: (_){},
              index: index
            );
          }
        ).toList()
      ),
    );
  }
}



class MealTripsButtomNavBarItem extends ConsumerWidget {
  const MealTripsButtomNavBarItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onNavbarItemChanged,
    required this.index
  });

  final IconData icon;
  final String label;
  final int index;
  final void Function(int) onNavbarItemChanged;

  @override
  Widget build(context, ref) {
    final currentPageIndex = ref.watch(globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR));
    final isSelected = currentPageIndex == index;

    return Expanded(
      flex: isSelected ? 5 : 3,
      child: GestureDetector(
        onTap: (){
          //if the user taps on a nav bar item, update the provider handling the index
          //to be the index of the tapped item.
          MealTripsHelperFunctions.setAProvider(
            provider: globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR),
            value: index, widgetRef: ref,
          );
          onNavbarItemChanged(index);
        },
        child: MealTripsCustomContainer(
          curve: Curves.fastLinearToSlowEaseIn,
          height: isSelected ? 43 : null,
          radius: 100,
          color: isSelected ? MealTripsColors.brandOrange : MealTripsColors.transparent,
          child: isSelected ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: MealTripsColors.white, size: 22),
              const Gap(5),
              Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size12,
                ),
              )
            ],
          ) : Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: MealTripsColors.lightBlack, size: 22),
              const Gap(5),
              Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size12,
                  color: MealTripsColors.lightBlack
                ),
              )
            ],
          )
        ),
      ),
    );
  }
}
