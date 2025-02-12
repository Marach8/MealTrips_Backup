import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/views/track_order_view.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

final GoRouter goRouter = GoRouter(
    redirectLimit: 1,
    redirect: (context, _) async {
      final ref = MealTripsHelperFunctions.getRef(context);

      FlutterNativeSplash.remove();
      final String? vendorAppStatus = await ref
          .read(robinStorageProvider)
          .get(MealTripsOtherStrings.VENDOR_APP_STATUS);

      final bool? shouldRedirect = await ref
          .read(robinStorageProvider)
          .getObject(MealTripsOtherStrings.SHOULD_REDIRECT);

      if (shouldRedirect ?? true) {
        await ref
            .read(robinStorageProvider)
            .saveObject(MealTripsOtherStrings.SHOULD_REDIRECT, false);

        if (vendorAppStatus == null) {
          return MealTripsRoutes.VERIFY_LOCATION.addStartingSlash;
        } else if (vendorAppStatus == 1.toString()) {
          String? vendorEmail = await ref.read(robinStorageProvider).get(
                MealTripsOtherStrings.VENDOR_EMAIL,
              );

          final bool? isNewVendor = await ref
              .read(robinStorageProvider)
              .getObject(MealTripsOtherStrings.IS_NEW_VENDOR);

          if (context.mounted) {
            MealTripsHelperFunctions.setAProvider(
                provider:
                    globalStringProvider(MealTripsOtherStrings.VENDOR_EMAIL),
                value: vendorEmail,
                context: context);

            MealTripsHelperFunctions.setAProvider(
                provider:
                    globalBooleanProvider(MealTripsOtherStrings.IS_NEW_VENDOR),
                value: isNewVendor,
                context: context);
          }

          ref
              .read(globalBooleanProvider(MealTripsOtherStrings.RESEND_CODE)
                  .notifier)
              .state = true;

          return MealTripsRoutes.ENTER_OTP.addStartingSlash;
        }

        if (vendorAppStatus == 2.toString()) {
          return MealTripsRoutes.BIZ_NAME.addStartingSlash;
        } else if (vendorAppStatus == 3.toString()) {
          final businessType = await ref.read(robinStorageProvider).get(
                MealTripsOtherStrings.BIZ_TYPE,
              ) as String?;
          if (context.mounted && businessType != null) {
            MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(MealTripsOtherStrings.HOME),
                value: businessType,
                context: context);
          }
          return MealTripsRoutes.HOME.addStartingSlash;
        } else {
          return MealTripsRoutes.SIGN_IN.addStartingSlash;
        }
      } else {
        return null;
      }
    },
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
                builder: (_, __) => const MealTripsOnboardingScreen()),
          ]),

      //OTP
      GoRoute(
          name: MealTripsRoutes.ENTER_OTP,
          path: MealTripsRoutes.ENTER_OTP.addStartingSlash,
          builder: (context, state) {
            final ref = MealTripsHelperFunctions.getRef(context);

            final vendorEmail = ref
                .read(globalStringProvider(MealTripsOtherStrings.VENDOR_EMAIL));
            final isNewVendor = ref.read(
                globalBooleanProvider(MealTripsOtherStrings.IS_NEW_VENDOR));

            final params = state.extra as List?;
            bool? isVerifyingNewVendor = params?.first as bool?;
            String? email = params?.last as String?;

            email ??= vendorEmail;
            isVerifyingNewVendor ??= isNewVendor ?? false;

            return MealTripsEnterOTPScreen(
                isVerifyingNewVendor: isVerifyingNewVendor, vendorEmail: email);
          }),

      //AUTHENTICATION
      GoRoute(
          name: MealTripsRoutes.SIGN_IN,
          path: MealTripsRoutes.SIGN_IN.addStartingSlash,
          builder: (_, __) => const MealTripsSignInScreen(),
          routes: [
            GoRoute(
                name: MealTripsRoutes.SIGN_UP,
                path: MealTripsRoutes.SIGN_UP,
                builder: (_, __) => const MealTripsSignUpScreen()),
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
                }),
            GoRoute(
                name: MealTripsRoutes.FORGOT_PSWRD,
                path: MealTripsRoutes.FORGOT_PSWRD,
                builder: (_, __) => const MealTripsForgotPasswordScreen()),
            GoRoute(
                name: MealTripsRoutes.CHECK_UR_MAIL,
                path: MealTripsRoutes.CHECK_UR_MAIL,
                builder: (_, state) {
                  final userEmail = state.extra as String;
                  return MealTripsCheckYourEmailScreen(
                    userEmail: userEmail,
                  );
                }),
            GoRoute(
                name: MealTripsRoutes.CHANGE_PSWRD,
                path: MealTripsRoutes.CHANGE_PSWRD,
                builder: (_, state) {
                  final params = state.extra as List;
                  final userEmail = params.first as String;
                  final code = params.last as String;
                  return MealTripsChangePasswordScreen(
                    userEmail: userEmail,
                    code: code,
                  );
                }),
            GoRoute(
                name: MealTripsRoutes.RESET_PSWRD_SUCCESS,
                path: MealTripsRoutes.RESET_PSWRD_SUCCESS,
                builder: (_, __) => const PasswordResetSuccessScreen()),
          ]),

      //POST AUTHENTICATION

      GoRoute(
          name: MealTripsRoutes.BIZ_NAME,
          path: MealTripsRoutes.BIZ_NAME.addStartingSlash,
          builder: (_, __) => const MealTripsBusinessNameScreen(),
          routes: [
            GoRoute(
                name: MealTripsRoutes.BIZ_LOCATION,
                path: MealTripsRoutes.BIZ_LOCATION,
                builder: (_, __) => const MealTripsBusinessLocationScreen()),
            GoRoute(
                name: MealTripsRoutes.BIZ_HOURS,
                path: MealTripsRoutes.BIZ_HOURS,
                builder: (_, __) =>
                    const MealTripsBusinessDaysAndHoursScreen()),
            GoRoute(
                name: MealTripsRoutes.ACCT_DETAILS,
                path: MealTripsRoutes.ACCT_DETAILS,
                builder: (_, __) => const MealTripsBusinessAcctDetailsScreen()),
            GoRoute(
                name: MealTripsRoutes.UPLOAD_PRODUCT,
                path: MealTripsRoutes.UPLOAD_PRODUCT,
                builder: (_, state) {
                  final businessType = state.extra as String;
                  return MealTripsUploadProductScreen(
                      businessType: businessType);
                }),
            GoRoute(
                name: MealTripsRoutes.VENDOR_TOPPINGS,
                path: MealTripsRoutes.VENDOR_TOPPINGS,
                builder: (_, state) {
                  final toppings = state.extra as List<ToppingModel>?;
                  return MealTripsAddToppingsScreen(toppings: toppings);
                }),
          ]),

      //MAIN APPLICATION
      GoRoute(
          name: MealTripsRoutes.HOME,
          path: MealTripsRoutes.HOME.addStartingSlash,
          builder: (context, state) {
            final ref = MealTripsHelperFunctions.getRef(context);
            String? bizType = state.extra as String?;
            bizType ??=
                ref.read(globalStringProvider(MealTripsOtherStrings.HOME));
            return MealTripsHomeScreen(bizType: bizType ?? '');
          },
          routes: [
            GoRoute(
                name: MealTripsRoutes.FULL_ORDER_REQUEST,
                path: MealTripsRoutes.FULL_ORDER_REQUEST,
                builder: (_, state) {
                  final pendingOrder = state.extra as Order;
                  return MealTripsFullOrderRequestScreen(order: pendingOrder);
                }),
            GoRoute(
                name: MealTripsRoutes.ORDER_DELIVERED,
                path: MealTripsRoutes.ORDER_DELIVERED,
                builder: (_, state) => MealTripsOrderDeliveredSuccessScreen(
                    orderAmount: state.extra as String)),
            GoRoute(
                name: MealTripsRoutes.ORDER_ENROUTE,
                path: MealTripsRoutes.ORDER_ENROUTE,
                builder: (_, state) => MealTripsOrderEnrouteScreen(
                    priceOfOrder: state.extra as String)),
            GoRoute(
                name: MealTripsRoutes.ORDER_ACCEPTED,
                path: MealTripsRoutes.ORDER_ACCEPTED,
                builder: (_, state) {
                  final order = state.extra as Order;
                  return MealTripsOrderAcceptedScreen(order: order);
                }),
            GoRoute(
                name: MealTripsRoutes.NOTIFICATIONS,
                path: MealTripsRoutes.NOTIFICATIONS,
                builder: (_, __) => const MealTripsNotificationsScreen()),
            GoRoute(
                name: MealTripsRoutes.FULL_NOTIFICATION,
                path: MealTripsRoutes.FULL_NOTIFICATION,
                builder: (_, state) => MealTripsNotificationFullScreen(
                    item: state.extra as NotificationItem)),
            GoRoute(
                name: MealTripsRoutes.EDIT_PROFILE,
                path: MealTripsRoutes.EDIT_PROFILE,
                builder: (_, __) =>
                    const MealTripsEditProfileAndBusinessScreen()),
            GoRoute(
                name: MealTripsRoutes.WALLET,
                path: MealTripsRoutes.WALLET,
                builder: (_, __) => const MealTripsWalletScreen()),
            GoRoute(
                name: MealTripsRoutes.REFERRAL_SCREEN,
                path: MealTripsRoutes.REFERRAL_SCREEN,
                builder: (_, __) => const MealTripsReferralScreen()),
            GoRoute(
                name: MealTripsRoutes.HELP_SUPPORT,
                path: MealTripsRoutes.HELP_SUPPORT,
                builder: (_, __) => const MealTripsHelpAndSupportScreen()),
            GoRoute(
                name: MealTripsRoutes.MANAGE_VOUCHER,
                path: MealTripsRoutes.MANAGE_VOUCHER,
                builder: (_, __) => const MealTripsManageVoucherScreen()),
            GoRoute(
                name: MealTripsRoutes.EDIT_PRODUCT,
                path: MealTripsRoutes.EDIT_PRODUCT,
                builder: (_, state) {
                  final product = state.extra as ProductModel;
                  return MealTripsEditProductScreen(productModel: product);
                }),
            GoRoute(
                name: MealTripsRoutes.MANAGE_CATS,
                path: MealTripsRoutes.MANAGE_CATS,
                builder: (_, __) => const MealTripsManageCategoriesView()),
            GoRoute(
                name: MealTripsRoutes.ADD_OR_EDIT_CATS,
                path: MealTripsRoutes.ADD_OR_EDIT_CATS,
                builder: (_, state) {
                  final catData = state.extra as CategoryData?;
                  return MealTripsAddOrEditCategoryView(catData: catData);
                }),
            GoRoute(
                name: MealTripsRoutes.EDIT_TOPPINGS,
                path: MealTripsRoutes.EDIT_TOPPINGS,
                builder: (_, state) {
                  final topping = state.extra as ToppingModel;
                  return MealTripsEditToppingsScreen(toppingModel: topping);
                }),
            GoRoute(
                name: MealTripsRoutes.CREATE_VOUCHER,
                path: MealTripsRoutes.CREATE_VOUCHER,
                builder: (_, __) => const MealTripsCreateNewVoucherScreen()),
            GoRoute(
                name: MealTripsRoutes.EDIT_VOUCHER,
                path: MealTripsRoutes.EDIT_VOUCHER,
                builder: (_, state) {
                  final voucher = state.extra as CouponData;
                  return MealTripsEditVoucherScreen(voucher: voucher);
                }),
            GoRoute(
                name: MealTripsRoutes.VOUCHER_SUCCESS,
                path: MealTripsRoutes.VOUCHER_SUCCESS,
                builder: (_, __) =>
                    const MealTripsVoucherCreatedSuccessScreen()),
            GoRoute(
                name: MealTripsRoutes.TRACK_ORDER,
                path: MealTripsRoutes.TRACK_ORDER,
                builder: (_, GoRouterState state) =>
                    TrackOrder(state.extra as String)),
          ]),
    ]);
