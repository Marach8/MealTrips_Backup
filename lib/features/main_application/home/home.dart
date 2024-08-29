import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeScreen extends StatelessWidget {
  const MealTripsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: Container(color: Colors.yellow),
      ),
    );
  }
}