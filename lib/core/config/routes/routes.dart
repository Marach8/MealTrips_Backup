import 'package:mealtrips_vendor_v2/features/main_application/home/presentation/views/sub_views/order_request_full_view.dart';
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
  initialLocation: MealTripsRouteStrings.HOME.addStartingSlash,
  routes: [
    //ONBOARDING
    GoRoute(
      name: MealTripsRouteStrings.VERIFY_LOCATION,
      path: MealTripsRouteStrings.VERIFY_LOCATION.addStartingSlash,
      builder: (_, __) => const MealTripsVerifyLocationScreen(),
      routes: [
        GoRoute(
          name: MealTripsRouteStrings.ONBOARDING,
          path: MealTripsRouteStrings.ONBOARDING,
          builder: (_, __) => const MealTripsOnboardingScreen()
        ),
      ]
    ),

    //AUTHENTICATION
    GoRoute(
      name: MealTripsRouteStrings.SIGN_UP,
      path: MealTripsRouteStrings.SIGN_UP.addStartingSlash,
      builder: (_, __) => const MealTripsSignUpScreen(),
      routes: [
        GoRoute(
          name: MealTripsRouteStrings.SIGN_IN,
          path: MealTripsRouteStrings.SIGN_IN,
          builder: (_, __) => const MealTripsSignInScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.VENDOR_SUCCESS,
          path: MealTripsRouteStrings.VENDOR_SUCCESS,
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
          name: MealTripsRouteStrings.FORGOT_PSWRD,
          path: MealTripsRouteStrings.FORGOT_PSWRD,
          builder: (_, __) => const MealTripsForgotPasswordScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.CHECK_UR_MAIL,
          path: MealTripsRouteStrings.CHECK_UR_MAIL,
          builder: (_, state){
            final userEmail = state.extra as String;
            return MealTripsCheckYourEmailScreen(userEmail: userEmail,);
          }
        ),
        GoRoute(
          name: MealTripsRouteStrings.ENTER_OTP,
          path: MealTripsRouteStrings.ENTER_OTP,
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
          name: MealTripsRouteStrings.CHANGE_PSWRD,
          path: MealTripsRouteStrings.CHANGE_PSWRD,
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
          name: MealTripsRouteStrings.RESET_PSWRD_SUCCESS,
          path: MealTripsRouteStrings.RESET_PSWRD_SUCCESS,
          builder: (_, __) => const PasswordResetSuccessScreen()
        ),
      ]
    ),

    //POST AUTHENTICATION

    GoRoute(
      name: MealTripsRouteStrings.BIZ_NAME,
      path: MealTripsRouteStrings.BIZ_NAME.addStartingSlash,
      builder: (_, __) => const MealTripsBusinessNameScreen(),
      routes: [
        GoRoute(
          name: MealTripsRouteStrings.BIZ_LOCATION,
          path: MealTripsRouteStrings.BIZ_LOCATION,
          builder: (_, __) => const MealTripsBusinessLocationScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.BIZ_HOURS,
          path: MealTripsRouteStrings.BIZ_HOURS,
          builder: (_, __) => const MealTripsBusinessDaysAndHoursScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.ACCT_DETAILS,
          path: MealTripsRouteStrings.ACCT_DETAILS,
          builder: (_, __) => const MealTripsBusinessAcctDetailsScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.UPLOAD_1ST_PRODUCT,
          path: MealTripsRouteStrings.UPLOAD_1ST_PRODUCT,
          builder: (_, __) => const MealTripsUploadFirstProductScreen()
        ),
        GoRoute(
          name: MealTripsRouteStrings.UPLOAD_MEAL,
          path: MealTripsRouteStrings.UPLOAD_MEAL,
          builder: (_, __) => const MealTripsUploadMealsScreen()
        ),
      ]
    ),


    //MAIN APPLICATION
    GoRoute(
      name: MealTripsRouteStrings.HOME,
      path: MealTripsRouteStrings.HOME.addStartingSlash,
      builder: (_, __) => const MealTripsHomeScreen(),
      routes: [
        GoRoute(
          name: MealTripsRouteStrings.FULL_ORDER_REQUEST,
          path: MealTripsRouteStrings.FULL_ORDER_REQUEST,
          builder: (_, state){
            final pendingOrder = state.extra as MealTripsPendingOrderModel;
            return MealTripsFullOrderRequestScreen(pendingOrder: pendingOrder);
          }
        ),
      ]
    ),
  ]
);
