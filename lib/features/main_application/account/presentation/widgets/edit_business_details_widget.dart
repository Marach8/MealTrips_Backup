import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessDetailsTabView extends HookWidget {
  final GlobalKey<FormState> globalKey;
  const MealTripsBusinessDetailsTabView({super.key, required this.globalKey});

  @override
  Widget build(BuildContext context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    final vendorProfile = ref.read(homeDetailsProvider.notifier).getVendorProfile;
    final data = vendorProfile?.data;

    const bizDetails = MealTripsOtherStrings.BIZ_DETAILS;
    final validator = Validator();

    final bizNameCntrlr = useTextEditingController(text: data?.profile?.businessName);
    final adrssCntrlr = useTextEditingController(text: data?.address);
    final prepTimeCntrlr = useTextEditingController(text: data?.profile?.prepTime.toString());

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Form(
        key: globalKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              width: double.infinity,
              child: MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.ONBOARDING_RECT)
            ),
            Gap(15.h),
            
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.end,
            //   children: [
            //     Text(
            //       MealTripsOtherStrings.REMOVE,
            //       style: Theme.of(context).textTheme.bodySmall?.copyWith(
            //         color: MealTripsColors.brandBlack,
            //       ),
            //     ),
            
            //     Gap(20.w),
            
            //     MealTripsCustomContainer(
            //       padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
            //       color: MealTripsColors.vendorSideBgColor.withOpacity(0.1),
            //       radius: 5,
            //       child: Row(
            //         children: [
            //           const Icon(Icons.add_photo_alternate_outlined, size: 15,),
            //           Gap(5.h),
            //           Text(
            //             MealTripsOtherStrings.UPDATE,
            //             style: Theme.of(context).textTheme.bodySmall?.copyWith(
            //               color: MealTripsColors.vendorSideBgColor,
            //               fontWeight: MealTripsFontWeights.bold
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ],
            // ),
            
            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.BIZ_NAME),
            MealTripsTextFieldWidget(
              controller: bizNameCntrlr,
              hintText: MealTripsOtherStrings.SAMPLE_BIZ_NAME,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(bizDetails + MealTripsOtherStrings.BIZ_NAME),
                context: context, value: value
              ),
              validator: (text) => validator.validateField(textString: text),
            ),
            Gap(5.h),
                        
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                MealTripsOtherStrings.MAX_40_CHAR,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: MealTripsFontWeights.regular
                ),
              ),
            ),
        
            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.STREET_ADDRESS),
            MealTripsTextFieldWidget(
              controller: adrssCntrlr,
              hintText: MealTripsOtherStrings.SAMPLE_ADDRESS,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(bizDetails + MealTripsOtherStrings.STREET_ADDRESS),
                context: context, value: value
              ),
              validator: (text) => validator.validateField(textString: text,),
            ),
        
            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PREP_TIME),
            MealTripsTextFieldWidget(
              keyBoardType: TextInputType.number,
              controller: prepTimeCntrlr,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(bizDetails + MealTripsOtherStrings.PREP_TIME),
                context: context, value: value
              ),
              hintText: MealTripsOtherStrings.AVERAGE_TIME_TAKEN,
              validator: validator.validatePrepTime,
            ),
        
            Gap(20.h),
            Consumer(
              builder: (_, ref, __) {
                final showStateField = ref.watch(globalBooleanProvider(MealTripsOtherStrings.STATE)) ?? false;
                final statesData = ref.read(businesDetailsProvider.notifier).getStatesData ?? [];
                return MealTripsAnimatedCrossFadeWidget(
                  condition: showStateField,
                  secondChild: const SizedBox.shrink(),
                  firstChild: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.STATE),
                      MealtripsBanksAndLocationSelectionFieldWidget(
                        dropDownPopulatingData: statesData,
                        providerIdentity: MealTripsOtherStrings.SELECT_STATE,
                      ),
                    ],
                  ),
                );
              }
            ),
        
            Gap(20.h),
            Consumer(
              builder: (_, ref, __) {
                final showLGAField = ref.watch(globalBooleanProvider(MealTripsOtherStrings.LGA));
                final lGAsData = ref.read(businesDetailsProvider.notifier).getLocalGovtsData ?? [];
        
                return MealTripsAnimatedCrossFadeWidget(
                  condition: showLGAField ?? false,
                  secondChild: const SizedBox.shrink(),
                  firstChild: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.LGA),
                      MealtripsBanksAndLocationSelectionFieldWidget(
                        dropDownPopulatingData: lGAsData,
                        providerIdentity: MealTripsOtherStrings.SELECT_LGA,
                      ),
                    ],
                  ),
                );
              }
            ),
            Gap(20.h),
        
            Text(
              MealTripsOtherStrings.OPEN_ND_CLOSE_PERIODS,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
        
            Gap(20.h),
                      
            const MealTripsBusinessDayHeader(
              dayOfWeek: MealTripsOtherStrings.ALL_DAY,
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
            const Gap(2 * kBottomNavigationBarHeight)         
          ],
        ),
      ),
    );
  }
}
