import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOnboardingScreen extends StatefulWidget {
  const MealTripsOnboardingScreen({super.key});

  @override
  State<MealTripsOnboardingScreen> createState() => _MealTripsOnboardingScreenState();
}

class _MealTripsOnboardingScreenState extends State<MealTripsOnboardingScreen> {
  late PageController pageController;

  @override 
  void initState(){
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose(){
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: Stack(
          alignment: Alignment.center,
          children: [
            PageView(
              controller: pageController,
              onPageChanged: (pageIndex){
                final ref = ProviderScope.containerOf(context, listen: false);
                ref.read(globalIntProvider(MealTripsOtherStrings.ALL_YOUR_FAV).notifier).state = pageIndex;
              },
              children: onboardingPageDetails.entries.map(
                (pageDetail) => Padding(
                  padding: const EdgeInsets.fromLTRB(15, kToolbarHeight, 15, 0),
                  child: Column(
                    children: [
                      MealTripsImageLoaderWidget(
                        imagePath: pageDetail.value.elementAt(0)
                      ),
                      Gap(30.h),
                      Text(
                        textAlign: TextAlign.center,
                        maxLines: 5,
                        pageDetail.value.elementAt(1),
                        style: Theme.of(context).textTheme.displayLarge
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        maxLines: 5,
                        pageDetail.value.elementAt(2),
                        style: Theme.of(context).textTheme.bodyMedium
                      )
                    ],
                  ),
                ),
              ).toList(),
            ),

            Positioned(
              bottom: kBottomNavigationBarHeight,
              child: MealTripsOnboardingIndicatorAndButtonsWidget(pageController: pageController),
            )
          ],
        ),
      ),
    );
  }
}
