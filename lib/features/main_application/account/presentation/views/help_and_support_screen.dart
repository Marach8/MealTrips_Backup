import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsHelpAndSupportScreen extends ConsumerWidget {
  const MealTripsHelpAndSupportScreen({super.key});

  @override
  Widget build(context, ref) {
    final callLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CALL)) ?? false;
    final chatLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CHAT)) ?? false;

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: callLoading || chatLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrow(),
        
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                Gap(20.h),
                ListTile(
                  onTap: ()async => ref.read(accountProvider.notifier).getPhoneCallNumber().then(
                    (response)async{
                      //await Future.delayed(const Duration(milliseconds: 300));
                      marach.log(response.responseMessage ?? '');
                      if(context.mounted && !response.isSuccessful!){
                        showSuccessOrFailureNotification(response: response);
                      }
                      else{
                        await ref.read(accountProvider.notifier).callSupport(response.responseMessage ?? '');
                      }
                    }
                  ),
                  tileColor: MealTripsColors.darkGreenBgColor.withOpacity(0.05),
                  title: Text(
                    MealTripsOtherStrings.CALL,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  subtitle: Text(
                    MealTripsOtherStrings.PLACE_A_CALL,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  trailing: MealTripsCustomContainer(
                    height: 45, width: 45, boxShape: BoxShape.circle,
                    color: MealTripsColors.darkGreenBgColor,
                    child: MealTripsTwoWidgetsScalingAnimatedSwitcher(
                      condition: callLoading,
                      secondChild: const MealTripsLoadingIndicatorWidget(),
                      firstChild: Icon(Iconsax.call, color: MealTripsColors.white)
                    ),
                  ),
                ),
                Gap(10.h),
                
                ListTile(
                  onTap: ()async => ref.read(accountProvider.notifier).getWhatsAppChatNumber().then(
                    (response)async{
                      // await Future.delayed(const Duration(milliseconds: 300));
                      if(context.mounted && !response.isSuccessful!){
                        showSuccessOrFailureNotification(response: response);
                      }
                      else{
                        await ref.read(accountProvider.notifier).chatWithSupport(response.responseMessage ?? '');
                      }
                    }
                  ),
                  tileColor: MealTripsColors.darkGreenBgColor.withOpacity(0.05),
                  title: Text(
                    MealTripsOtherStrings.CHAT,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  subtitle: Text(
                    MealTripsOtherStrings.CHAT_WITH_REPS,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  trailing: MealTripsCustomContainer(
                    alignment: Alignment.center,
                    height: 45, width: 45, boxShape: BoxShape.circle,
                    color: MealTripsColors.darkGreenBgColor,
                    child: MealTripsTwoWidgetsScalingAnimatedSwitcher(
                      condition: chatLoading,
                      secondChild: const MealTripsLoadingIndicatorWidget(),
                      firstChild: FaIcon(FontAwesomeIcons.whatsapp, color: MealTripsColors.white)
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}