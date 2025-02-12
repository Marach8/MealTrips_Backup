// ignore_for_file: use_build_context_synchronously

import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/widget_themes/text_theme.dart';

class MealTripsHomeViewWidget extends StatefulWidget {
  const MealTripsHomeViewWidget({
    super.key,
  });

  @override
  State<MealTripsHomeViewWidget> createState() =>
      _MealTripsHomeViewWidgetState();
}

class _MealTripsHomeViewWidgetState extends State<MealTripsHomeViewWidget> {
  @override
  void initState() {
    super.initState();
    if (!OneSignal.Notifications.permission) {
      // _promptNotificationPermission();
    }
  }

  void _promptNotificationPermission() async {
    await Future.delayed(Durations.medium4);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    color: MealTripsColors.brandPurple,
                    height: 133,
                    padding: const EdgeInsets.all(16),
                    child: Icon(
                      Icons.notifications_active_rounded,
                      color: MealTripsColors.white,
                      size: 50,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    color: MealTripsColors.white,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Gap(20),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'We need to send you notifications to keep you updated on your orders.',
                            style: context.bodyMedium.copyWith(
                              color: MealTripsColors.blackLow,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.visible,
                          ),
                        ),
                        Divider(
                          color: MealTripsColors.blackLow.withOpacity(.5),
                          height: 0,
                        ),
                        MealTripsOutlinedButtonWidget(
                          onPressed: () async {
                            await OneSignal.Notifications.requestPermission(
                                true);
                            if (OneSignal.Notifications.permission) {
                              context.pop();
                              showSuccessOrFailureNotification(
                                response: GenericResponseModel(
                                    isSuccessful: true,
                                    responseMessage:
                                        'Notification granted sucessfully'),
                              );
                            } else {
                              showSuccessOrFailureNotification(
                                response: GenericResponseModel(
                                    isSuccessful: false,
                                    responseMessage:
                                        'You need to allow notifications to continue'),
                              );
                            }
                          },
                          buttonTitle: 'Allow Access',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Padding(
            padding:
                EdgeInsets.fromLTRB(15.w, kToolbarHeight * 0.3, 15.w, 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer(builder: (_, ref, __) {
                  final isLoading = ref.watch(
                      globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
                  final vendorData =
                      ref.read(homeDetailsProvider.notifier).getVendorProfile;

                  if (isLoading ?? false) {
                    return MealTripsLoadingIndicatorWidget(
                        color: MealTripsColors.vendorSideBgColor);
                  }

                  if (vendorData == null) {
                    return MealTripsRefreshWidget(onRefresh: () async {
                      final response = await ref
                          .read(homeDetailsProvider.notifier)
                          .fetchVendorProfile();
                      if (!response.isSuccessful!) {
                        showSuccessOrFailureNotification(response: response);
                      }
                    });
                  }

                  final bizName = vendorData.data?.profile?.businessName;
                  return Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          MealTripsOtherStrings.WELCOME,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(color: MealTripsColors.brandGreen),
                        ),
                        Text(
                          bizName ?? bizName ?? MealTripsOtherStrings.NEW_USER,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  color: MealTripsColors.brandGreen,
                                  fontWeight: MealTripsFontWeights.black),
                        )
                      ],
                    ),
                  );
                }),
                Gap(10.w),
                const MealTripsNotificationWidget()
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsContainerWithVendorBalance(),
          ),
          Gap(40.h),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsPendingOrdersInTheHomeViewWidget(),
          ),
          Gap(40.h),
          const MealTripsTopSalesPageViewWidget(),
        ],
      ),
    );
  }
}
