import 'package:mealtrips_vendor_v2/global_export.dart';

final onboardingMenu = [
  MealTripsOtherStrings.GROW_UR_PROFIT,
  MealTripsOtherStrings.FAST_DELIVERY,
  MealTripsOtherStrings.TRACK_SALES,
  MealTripsOtherStrings.NO_HIDDEN_CHARGES
];


final listOfBizTypes = [
  MealTripsOtherStrings.RESTAURANT,
  MealTripsOtherStrings.SUPERMARKET,
  MealTripsOtherStrings.PHARMACY
];


final listOfIconsAndNames = [
  [MealTripsOtherStrings.HOME, Iconsax.home],
  [MealTripsOtherStrings.ORDERS, Icons.menu],
  [MealTripsOtherStrings.ACTIONS, Iconsax.heart],
  [MealTripsOtherStrings.MENU, Icons.menu],
  [MealTripsOtherStrings.ACCT, Iconsax.user]
];


final listOfWeekDays = [
  MealTripsOtherStrings.SUNDAY,
  MealTripsOtherStrings.MONDAY,
  MealTripsOtherStrings.TUESDAY,
  MealTripsOtherStrings.WEDNESSDAY,
  MealTripsOtherStrings.THURSDAY,
  MealTripsOtherStrings.FRIDAY,
  MealTripsOtherStrings.SATURDAY
];


final listOfPendingOrders = [
  MealTripsPendingOrderModel(
    customerName: 'Adimchi',
    timeOfOrder: '12 mins ago',
    mapOfOrders: {
      0: List.generate(
        3,
        (_) => const MealTripsEachProductOrderDetails(
          nameOfProduct: 'Garri',
          numberOfNeeded: '4',
          price: '2000'
        )
      ),
      1: List.generate(
        1,
        (_) => const MealTripsEachProductOrderDetails(
          nameOfProduct: 'Garri',
          numberOfNeeded: '4',
          price: '452000'
        )
      )
    }
  ),

  MealTripsPendingOrderModel(
    customerName: 'Emmanuel',
    timeOfOrder: '17 mins ago',
    mapOfOrders: {
      0: List.generate(
        5,
        (_) => const MealTripsEachProductOrderDetails(
          nameOfProduct: 'Garri',
          numberOfNeeded: '4',
          price: '2000'
        )
      ),
    }
  ),

  MealTripsPendingOrderModel(
    customerName: 'Sandra',
    timeOfOrder: '2 mins ago',
    mapOfOrders: {
      0: List.generate(
        3,
        (_) => const MealTripsEachProductOrderDetails(
          nameOfProduct: 'Garri',
          numberOfNeeded: '4',
          price: '2000'
        )
      ),
      1: List.generate(
        1,
        (_) => const MealTripsEachProductOrderDetails(
          nameOfProduct: 'Garri',
          numberOfNeeded: '4',
          price: '2000'
        )
      ),
      2: List.generate(
        4,
        (_) => const MealTripsEachProductOrderDetails(
          nameOfProduct: 'Garri',
          numberOfNeeded: '4',
          price: '2000'
        )
      )
    }
  ),
];


//All the providers in this list will be invalidated when ever the
//back button is pressed
final listOfProviders = [
  globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS),
  globalIntProvider(MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS),
  globalBooleanProvider(MealTripsOtherStrings.EXECUTE),
  globalBooleanProvider(MealTripsOtherStrings.STATE),
  globalBooleanProvider(MealTripsOtherStrings.LGA),
  globalObjectProvider(MealTripsOtherStrings.SELECT_LGA),
  globalObjectProvider(MealTripsOtherStrings.SELECT_COUNTRY),
  globalObjectProvider(MealTripsOtherStrings.SELECT_STATE),
  globalStringProvider(MealTripsOtherStrings.SELECT_LGA),
  globalStringProvider(MealTripsOtherStrings.SELECT_STATE),
  globalStringProvider(MealTripsOtherStrings.SELECT_COUNTRY),
];