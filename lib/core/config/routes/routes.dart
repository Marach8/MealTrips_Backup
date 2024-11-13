import 'package:mealtrips_vendor_v2/global_export.dart';

final GoRouter goRouter = GoRouter(
  redirectLimit: 1,
  redirect: (context, _) async{
    final ref = MealTripsHelperFunctions.getRef(context);
    final bool? isLoggedIn = await ref.read(robinStorageProvider)
      .getObject(MealTripsOtherStrings.USER_LOGGED_IN_STATUS);

    final bool? shouldRedirect = await ref.read(robinStorageProvider)
      .getObject(MealTripsOtherStrings.SHOULD_REDIRECT);

    if(shouldRedirect ?? true){
      await ref.read(robinStorageProvider).saveObject(
        MealTripsOtherStrings.SHOULD_REDIRECT, false
      );
      if(isLoggedIn == null){
        return MealTripsRoutes.VERIFY_LOCATION.addStartingSlash;
      }
      else if(isLoggedIn){
        final businessType = await ref.read(robinStorageProvider).get(
          MealTripsOtherStrings.BIZ_TYPE,
        ) as String?;
        if(context.mounted && businessType != null){
          MealTripsHelperFunctions.setAProvider(
            provider: globalStringProvider(MealTripsOtherStrings.HOME),
            value: businessType, context: context
          );
        }
        return MealTripsRoutes.HOME.addStartingSlash;
      }
      else{
        return MealTripsRoutes.SIGN_IN.addStartingSlash;
      }
    }

    else{
      return null;
    }
  },
  
  //initialLocation: MealTripsRoutes.VERIFY_LOCATION.addStartingSlash,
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
      name: MealTripsRoutes.SIGN_IN,
      path: MealTripsRoutes.SIGN_IN.addStartingSlash,
      builder: (_, __) => const MealTripsSignInScreen(),
      routes: [
        GoRoute(
          name: MealTripsRoutes.SIGN_UP,
          path: MealTripsRoutes.SIGN_UP,
          builder: (_, __) => const MealTripsSignUpScreen()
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
          name: MealTripsRoutes.UPLOAD_PRODUCT,
          path: MealTripsRoutes.UPLOAD_PRODUCT,
          builder: (_, state) {
            final businessType = state.extra as String;
            return MealTripsUploadProductScreen(businessType: businessType);
          }
        ),
        GoRoute(
          name: MealTripsRoutes.VENDOR_TOPPINGS,
          path: MealTripsRoutes.VENDOR_TOPPINGS,
          builder: (_, state){
            final toppings = state.extra as ToppingsResponseModel;
            return MealTripsToppingsScreen(toppings: toppings);
          }
        ),
      ]
    ),


    //MAIN APPLICATION
    GoRoute(
      name: MealTripsRoutes.HOME,
      path: MealTripsRoutes.HOME.addStartingSlash,
      builder: (context, state) {
        final ref = MealTripsHelperFunctions.getRef(context);
        String? bizType = state.extra as String?;
        bizType ??= ref.read(globalStringProvider(MealTripsOtherStrings.HOME));
        return MealTripsHomeScreen(bizType: bizType ?? '');
      },
      routes: [
        GoRoute(
          name: MealTripsRoutes.FULL_ORDER_REQUEST,
          path: MealTripsRoutes.FULL_ORDER_REQUEST,
          builder: (_, state){
            final pendingOrder = state.extra as Order;
            return MealTripsFullOrderRequestScreen(order: pendingOrder);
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
          name: MealTripsRoutes.NOTIFICATIONS,
          path: MealTripsRoutes.NOTIFICATIONS,
          builder: (_, __) => const MealTripsNotificationsScreen()
        ),

        GoRoute(
          name: MealTripsRoutes.FULL_NOTIFICATION,
          path: MealTripsRoutes.FULL_NOTIFICATION,
          builder: (_, state) => MealTripsNotificationFullScreen(item: state.extra as NotificationItem)
        ),
        
        GoRoute(
          name: MealTripsRoutes.EDIT_PROFILE,
          path: MealTripsRoutes.EDIT_PROFILE,
          builder: (_, __) => const MealTripsEditProfileAndBusinessScreen()
        ),

        GoRoute(
          name: MealTripsRoutes.WALLET,
          path: MealTripsRoutes.WALLET,
          builder: (_, __) => const MealTripsWalletScreen()
        ),

        GoRoute(
          name: MealTripsRoutes.REFERRAL_SCREEN,
          path: MealTripsRoutes.REFERRAL_SCREEN,
          builder: (_, __) => const MealTripsReferralScreen()
        ),

        GoRoute(
          name: MealTripsRoutes.HELP_SUPPORT,
          path: MealTripsRoutes.HELP_SUPPORT,
          builder: (_, __) => const MealTripsHelpAndSupportScreen()
        ),

        GoRoute(
          name: MealTripsRoutes.MANAGE_VOUCHER,
          path: MealTripsRoutes.MANAGE_VOUCHER,
          builder: (_, __) => const MealTripsManageVoucherScreen()
        ),

        GoRoute(
          name: MealTripsRoutes.EDIT_PRODUCT,
          path: MealTripsRoutes.EDIT_PRODUCT,
          builder: (_, state){
            final product = state.extra as ProductModel;
            return MealTripsEditProductScreen(productModel: product);
          }
        ),

        GoRoute(
          name: MealTripsRoutes.EDIT_TOPPINGS,
          path: MealTripsRoutes.EDIT_TOPPINGS,
          builder: (_, state){
            final topping = state.extra as ToppingModel;
            return MealTripsEditToppingsScreen(toppingModel: topping);
          }
        ),

        GoRoute(
          name: MealTripsRoutes.CREATE_VOUCHER,
          path: MealTripsRoutes.CREATE_VOUCHER,
          builder: (_, __) => const MealTripsCreateNewVoucherScreen()
        ),

        GoRoute(
          name: MealTripsRoutes.EDIT_VOUCHER,
          path: MealTripsRoutes.EDIT_VOUCHER,
          builder: (_, state){
            final voucher = state.extra as CouponData;
            return MealTripsEditVoucherScreen(voucher: voucher);
          }
        ),

        GoRoute(
          name: MealTripsRoutes.VOUCHER_SUCCESS,
          path: MealTripsRoutes.VOUCHER_SUCCESS,
          builder: (_, __) => const MealTripsVoucherCreatedSuccessScreen()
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
