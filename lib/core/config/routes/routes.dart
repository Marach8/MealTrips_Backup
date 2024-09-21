
import 'package:mealtrips_vendor_v2/global_export.dart';

final GoRouter goRouter = GoRouter(
  //redirectLimit: 1,
  // redirect: (context, _) async{
  //   final ref = MealTripsHelperFunctions.getRef(context);
  //   final bool? isLoggedIn = await ref.read(robinStorageProvider)
  //     .getObject(MealTripsOtherStrings.USER_AUTH_STATUS);

  //   final bool? shouldRedirect = await ref.read(robinStorageProvider)
  //     .getObject(MealTripsOtherStrings.SHOULD_REDIRECT);

  //   if(shouldRedirect ?? true){
  //     if(isLoggedIn == null){
  //       await ref.read(robinStorageProvider).saveObject(
  //         MealTripsOtherStrings.SHOULD_REDIRECT, false
  //       );
  //       return MealTripsRouteStrings.VERIFY_LOCATION.addStartingSlash;
  //     }
  //     else if(isLoggedIn){
  //       await ref.read(robinStorageProvider).saveObject(
  //         MealTripsOtherStrings.SHOULD_REDIRECT, false
  //       );
  //       return MealTripsRouteStrings.HOME.addStartingSlash;
  //     }
  //     else{
  //       await ref.read(robinStorageProvider).saveObject(
  //         MealTripsOtherStrings.SHOULD_REDIRECT, false
  //       );
  //       return MealTripsRouteStrings.SIGN_IN.addStartingSlash;
  //     }
  //   }

  //   else{
  //     return null;
  //   }
  // },
  initialLocation: MealTripsRoutes.SIGN_UP.addStartingSlash,
  routes: [
    //ONBOARDING
    GoRoute(
      name: MealTripsRoutes.VERIFY_LOCATION,
      path: MealTripsRoutes.VERIFY_LOCATION.addStartingSlash,
      builder: (_, __) => const MealTripsVerifyLocationScreen(),
      routes: [
        GoRoute(
          name: MealTripsRoutes.ONBOARDING,
          path: MealTripsRoutes.ONBOARDING,
          builder: (_, __) => const MealTripsOnboardingScreen()
        ),
      ]
    ),

    //AUTHENTICATION
    GoRoute(
      name: MealTripsRoutes.SIGN_UP,
      path: MealTripsRoutes.SIGN_UP.addStartingSlash,
      builder: (_, __) => const MealTripsSignUpScreen(),
      routes: [
        GoRoute(
          name: MealTripsRoutes.SIGN_IN,
          path: MealTripsRoutes.SIGN_IN,
          builder: (_, __) => const MealTripsSignInScreen()
        ),
        GoRoute(
          name: MealTripsRoutes.VENDOR_SUCCESS,
          path: MealTripsRoutes.VENDOR_SUCCESS,
          builder: (_, state) {
            final params = state.extra as List;
            final title = params.first as String;
            final subtitle = params.elementAt(1) as String;
            final buttonTitle = params.elementAt(2) as String;
            final nextRoute = params.last as String;

            return MealTripVendorSuccessScreen(
              title: title,
              subtitle: subtitle,
              buttonTitle: buttonTitle,
              nextRoute: nextRoute,
            );
          }
        ),
        GoRoute(
          name: MealTripsRoutes.FORGOT_PSWRD,
          path: MealTripsRoutes.FORGOT_PSWRD,
          builder: (_, __) => const MealTripsForgotPasswordScreen()
        ),
        GoRoute(
          name: MealTripsRoutes.CHECK_UR_MAIL,
          path: MealTripsRoutes.CHECK_UR_MAIL,
          builder: (_, state){
            final userEmail = state.extra as String;
            return MealTripsCheckYourEmailScreen(userEmail: userEmail,);
          }
        ),
        GoRoute(
          name: MealTripsRoutes.ENTER_OTP,
          path: MealTripsRoutes.ENTER_OTP,
          builder: (_, state) {
            final params = state.extra as List;
            final isVerifyingNewUser = params.first as bool;
            final userEmail = params.last as String;
            return MealTripsEnterOTPScreen(
              isVerifyingNewUser: isVerifyingNewUser,
              userEmail: userEmail
            );
          }
        ),
        GoRoute(
          name: MealTripsRoutes.CHANGE_PSWRD,
          path: MealTripsRoutes.CHANGE_PSWRD,
          builder: (_, state){
            final params = state.extra as List;
            final userEmail = params.first as String;
            final code = params.last as String;
            return MealTripsChangePasswordScreen(
              userEmail: userEmail,
              code: code,
            );
          }
        ),
        GoRoute(
          name: MealTripsRoutes.RESET_PSWRD_SUCCESS,
          path: MealTripsRoutes.RESET_PSWRD_SUCCESS,
          builder: (_, __) => const PasswordResetSuccessScreen()
        ),
      ]
    ),

    //POST AUTHENTICATION

    GoRoute(
      name: MealTripsRoutes.BIZ_NAME,
      path: MealTripsRoutes.BIZ_NAME.addStartingSlash,
      builder: (_, __) => const MealTripsBusinessNameScreen(),
      routes: [
        GoRoute(
          name: MealTripsRoutes.BIZ_LOCATION,
          path: MealTripsRoutes.BIZ_LOCATION,
          builder: (_, __) => const MealTripsBusinessLocationScreen()
        ),
        GoRoute(
          name: MealTripsRoutes.BIZ_HOURS,
          path: MealTripsRoutes.BIZ_HOURS,
          builder: (_, __) => const MealTripsBusinessDaysAndHoursScreen()
        ),
        GoRoute(
          name: MealTripsRoutes.ACCT_DETAILS,
          path: MealTripsRoutes.ACCT_DETAILS,
          builder: (_, __) => const MealTripsBusinessAcctDetailsScreen()
        ),
        GoRoute(
          name: MealTripsRoutes.UPLOAD_1ST_PRODUCT,
          path: MealTripsRoutes.UPLOAD_1ST_PRODUCT,
          builder: (_, __) => const MealTripsUploadFirstProductScreen()
        ),
        GoRoute(
          name: MealTripsRoutes.UPLOAD_MEAL,
          path: MealTripsRoutes.UPLOAD_MEAL,
          builder: (_, __) => const MealTripsUploadMealsScreen()
        ),
      ]
    ),


    //MAIN APPLICATION
    GoRoute(
      name: MealTripsRoutes.HOME,
      path: MealTripsRoutes.HOME.addStartingSlash,
      builder: (_, __) => const MealTripsHomeScreen(),
      routes: [
        GoRoute(
          name: MealTripsRoutes.FULL_ORDER_REQUEST,
          path: MealTripsRoutes.FULL_ORDER_REQUEST,
          builder: (_, state){
            final pendingOrder = state.extra as Order;
            return MealTripsFullOrderRequestScreen(pendingOrder: pendingOrder);
          }
        ),
        GoRoute(
          name: MealTripsRoutes.ORDER_ACCEPTED,
          path: MealTripsRoutes.ORDER_ACCEPTED,
          builder: (_, state){
            final pendingOrder = state.extra as Order;
            return MealTripsOrderAcceptedScreen(pendingOrder: pendingOrder);
          } 
        ),
        GoRoute(
          name: MealTripsRoutes.CHOOSE_LOCATION,
          path: MealTripsRoutes.CHOOSE_LOCATION,
          builder: (_, __) => const MealTripsChooseLocationScreen()
        ),
        GoRoute(
          name: MealTripsRoutes.ORDER_DELIVERED,
          path: MealTripsRoutes.ORDER_DELIVERED,
          builder: (_, state){
            return const MealTripsOrderDeliveredSuccessScreen(
              orderAmount: '5000',
            );
          }
        ),
        GoRoute(
          name: MealTripsRoutes.ORDER_ENROUTE,
          path: MealTripsRoutes.ORDER_ENROUTE,
          builder: (_, __) => const MealTripsOrderEnroute(orderAmount: '',)
        ),
      ]
    ),
  ]
);
