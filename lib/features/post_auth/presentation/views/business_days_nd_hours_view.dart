import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessDaysAndHoursScreen extends ConsumerWidget {
  const MealTripsBusinessDaysAndHoursScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    final bizDetailsState = ref.watch(businesDetailsProvider);
    final isLoading = bizDetailsState is AsyncLoading;

    final formKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsBusinessDetailsAppbar(),
        
        body: MealTripsAbsorbPointerWidget(
          shouldAbsorb: isLoading,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 3,
                      MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),

                    Gap(10.h),

                    Text(
                      MealTripsOtherStrings.OPEN_ND_CLOSE_PERIODS,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),

                    Gap(40.h),
                    
                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.ALL_DAY,
                      isTheChief: true,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.ALL_DAY,
                    ),
                    Gap(20.h),

                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.SUNDAY,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.SUNDAY,
                    ),
                    Gap(20.h),

                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.MONDAY,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.MONDAY,
                    ),
                    Gap(20.h),

                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.TUESDAY,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.TUESDAY,
                    ),
                    Gap(20.h),

                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.WEDNESSDAY,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.WEDNESSDAY,
                    ),
                    Gap(20.h),

                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.THURSDAY,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.THURSDAY,
                    ),
                    Gap(20.h),

                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.FRIDAY,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.FRIDAY,
                    ),
                    Gap(20.h),

                    const MealTripsBusinessDayHeader(
                      dayOfWeek: MealTripsOtherStrings.SATURDAY,
                    ),
                    const MealTripsRowOfBusinessHoursModel(
                      dayOfWeek: MealTripsOtherStrings.SATURDAY,
                    ),
                    const Gap(kBottomNavigationBarHeight)
                  ],
                ),
              ),
            ),
          ),
        ),

        bottomSheet: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
          child: MealTripsElevatedButtonWidget(
            showLoading: isLoading,
            onPressed: () async{
              if(MealTripsHelperFunctions.userMadeAtLeastASelection(context)){
                if(MealTripsHelperFunctions.openingAndClosingFieldAreNotTheSame(context)){
                  final response = await ref.read(businesDetailsProvider.notifier).getBanks();
          
                  if(context.mounted && !response.isSuccessful!){
                    await showSuccessOrFailureNotification(context: context, response: response);
                  }
                  else if(context.mounted && response.isSuccessful!){
                    context.pushNamed(MealTripsRoutes.ACCT_DETAILS);
                  }
                }
          
                else{
                  await showSuccessOrFailureNotification(
                    context: context,
                    response: GenericResponseModel(
                      isSuccessful: false,
                      responseMessage: MealTripsOtherStrings.ENSURE_FIELDS_NOT_EQUAL
                    ) 
                  );
                }
              }
              else{
                await showSuccessOrFailureNotification(
                  context: context,
                  response: GenericResponseModel(
                    isSuccessful: false,
                    responseMessage: MealTripsOtherStrings.MAKE_SELECTION_2_PROCEED
                  ) 
                );
              }
              //context.pushNamed(MealTripsRouteStrings.ACCT_DETAILS);
              // if(MealTripsHelperFunctions.formIsValidated(formKey)){
              //   await ref.read(loginProvider.notifier).loginUser(
              //     email: bizNameController.text.trim(),
              //     password: passwrdController.text.trim(),
              //     context: context
              //   );
              // }
            },
            buttonTitle: MealTripsOtherStrings.CONTINUE,
          ),
        ),
      ),
    );
  }
}
