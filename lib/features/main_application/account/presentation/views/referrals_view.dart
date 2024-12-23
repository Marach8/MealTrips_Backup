import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:share_plus/share_plus.dart';

class MealTripsReferralScreen extends StatelessWidget {
  const MealTripsReferralScreen({super.key});

  @override
  Widget build(context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(
          titleText: MealTripsOtherStrings.REFERAL_PROGRAM            
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              MealTripsCustomContainer(
                color: MealTripsColors.uploadProductBgColor,
                radius: 5, height: 45.h,
                padding: const EdgeInsets.all(4),
                child: LayoutBuilder(
                  builder: (_, constraints) {
                    return Consumer(
                      builder: (_, ref, __) {
                        final selectedIndex = ref.watch(globalIntProvider(MealTripsOtherStrings.REFERAL_PROGRAM));
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [MealTripsOtherStrings.ACTIVE_PROGRAM, MealTripsOtherStrings.EARN_REWARD]
                            .asMap().entries.map(
                              (entry){
                                final isTapped = selectedIndex == entry.key;
                                return MealTripsCustomContainer(
                                  onTap: () => MealTripsHelperFunctions.setAProvider(
                                    provider: globalIntProvider(MealTripsOtherStrings.REFERAL_PROGRAM),
                                    value: entry.key, widgetRef: ref
                                  ),
                                  duration: 50,
                                  height: 40.h, radius: 5,
                                  alignment: Alignment.center,
                                  width: constraints.maxWidth * 0.5,
                                  color: isTapped ? MealTripsColors.white : MealTripsColors.transparent,
                                  child: Text(
                                    entry.value,
                                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                      fontSize: MealTripsFontSizes.size14
                                    ),
                                  ),
                                );
                              }
                            ).toList()
                        );
                      }
                    );
                  }
                )
              ),

              Gap(20.h),
              Consumer(
                builder: (_, ref, __) {
                  final selectedIndex = ref.watch(globalIntProvider(MealTripsOtherStrings.REFERAL_PROGRAM));

                  return IndexedStack(
                    index: selectedIndex,
                    children: [
                      Consumer(
                        builder: (_, ref, __) {
                          int index = 0;
                          const text = MealTripsOtherStrings.REFERAL_PROGRAM + MealTripsOtherStrings.MY_EARNINGS;
                          final isLoading = ref.watch(globalBooleanProvider(text)) ?? false;
                          final activePrograms = ref.read(accountProvider.notifier).getActivePrograms;
                          final program = activePrograms?.data?.data?.firstOrNull;
                          final date = DateFormat('MMMM dd, yyyy').format(DateTime.tryParse(program?.endDate ?? '') ?? DateTime.now());

                          if(isLoading){index = 1;}
                          else if(activePrograms == null || program == null){index = 2;}

                          return MealTripsMultipleWidgetsAnimatedSwitcher(
                            child: index == 1 ? MealTripsCustomContainer(
                              key: const ValueKey(1),
                              margin: EdgeInsets.only(top: 200.h),
                              child: MealTripsLoadingIndicatorWidget(
                                color: MealTripsColors.brandPurple,
                              ),
                            ) : index == 2 ? Padding(
                              padding: const EdgeInsets.only(top: 100),
                              child: MealTripsEmptyStateWidget(
                                key: const ValueKey(2),
                                subtitle: MealTripsOtherStrings.DATA_NOT_AVAILABLE,
                                onTap: () async{
                                  final response = await ref.read(accountProvider.notifier).getMyProgramsAndMyEarnings();
                                  if(!response.isSuccessful!){
                                    showSuccessOrFailureNotification(response: response);
                                  }
                                }
                              ),
                            ) : Column(
                              key: const ValueKey(3),
                              children: [
                                 MealTripsReferralWidget(
                                  title: program?.name ?? '',
                                  subtitle: program?.description ?? '',
                                  validUntil: date,
                                  function: () => ref.read(accountProvider.notifier).getMyReferrals()
                                ),
                            
                                Gap(40.h),
                            
                                MealTripsCustomContainer(
                                  radius: 5,
                                  padding: const EdgeInsets.all(4),
                                  color: MealTripsColors.uploadProductBgColor,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          program?.link ?? '',
                                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                            fontSize: MealTripsFontSizes.size14
                                          ),
                                        ),
                                      ),
                                      MealTripsCustomContainer(
                                        onTap: () => Clipboard.setData(ClipboardData(text: program?.link ?? '')).then(
                                          (_) async{
                                            if(context.mounted){
                                              showSuccessOrFailureNotification(
                                                response: GenericResponseModel(
                                                  isSuccessful: true,
                                                  responseMessage: MealTripsOtherStrings.REFERRAL_LINK_COPIED
                                                )
                                              );
                                            }
                                          }
                                        ),
                                        radius: 5,
                                        padding: const EdgeInsets.all(5),
                                        color: MealTripsColors.vendorSideBgColor,
                                        child: Icon(Iconsax.copy, color: MealTripsColors.white)
                                      ),
                                      const Gap(5),
                                      MealTripsCustomContainer(
                                        onTap: () async => await Share.share(
                                          program?.link ?? '',
                                          subject: MealTripsOtherStrings.MY_REFERRAL_LINK
                                        ),
                                        radius: 5,
                                        padding: const EdgeInsets.all(5),
                                        color: MealTripsColors.vendorSideBgColor,
                                        child: Icon(Icons.share_outlined, color: MealTripsColors.white)
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          );
                        }
                      ),

                      Consumer(
                        builder: (_, ref, __) {
                          int index = 0;
                          const text = MealTripsOtherStrings.REFERAL_PROGRAM + MealTripsOtherStrings.MY_EARNINGS;
                          final isLoading = ref.watch(globalBooleanProvider(text)) ?? false;
                          final earnings = ref.read(accountProvider.notifier).getMyEarnings;
                          final endDate = earnings?.data?.program?.endDate;
                          final date = DateFormat('MMMM dd, yyyy').format(DateTime.tryParse(endDate ?? '') ?? DateTime.now());

                          if(isLoading){index = 1;}
                          else if(earnings == null){index = 2;}
                          
                          return MealTripsMultipleWidgetsAnimatedSwitcher(
                            child: index == 1 ? MealTripsCustomContainer(
                              key: const ValueKey(1),
                              margin: EdgeInsets.only(top: 200.h),
                              child: MealTripsLoadingIndicatorWidget(
                                color: MealTripsColors.brandPurple,
                              ),
                            ) : index == 2 ? Padding(
                              padding: const EdgeInsets.only(top: 100),
                              child: MealTripsEmptyStateWidget(
                                key: const ValueKey(2),
                                subtitle: MealTripsOtherStrings.DATA_NOT_AVAILABLE,
                                onTap: () async{
                                  final response = await ref.read(accountProvider.notifier).getMyProgramsAndMyEarnings();
                                  if(!response.isSuccessful!){
                                    showSuccessOrFailureNotification(response: response);
                                  }
                                }
                              ),
                            ) : MealTripsReferralWidget(
                              key: const ValueKey(3),
                              title: earnings?.data?.program?.name ?? '',
                              subtitle: earnings?.data?.message ?? '',
                              validUntil: date,
                            ),
                          );
                        }
                      ),
                    ],
                  );
                }
              ),
            ],
          ),
        ),
      ),
    );
  }
}