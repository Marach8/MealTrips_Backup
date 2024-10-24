import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEditProfileAndBusinessScreen extends HookConsumerWidget {
  const MealTripsEditProfileAndBusinessScreen({super.key});

  @override
  Widget build(context, ref) {
    final isLoading1 = ref.watch(accountProvider) is AsyncLoading;
    final isLoading2 = ref.watch(businesDetailsProvider) is AsyncLoading;
    final isLoading = isLoading1 || isLoading2;

    final prsnlDetailsKey = GlobalKey<FormState>();
    final bizDetailsKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: DefaultTabController(
        length: 2,
        child: MealTripsAbsorbPointerWidget(
          shouldAbsorb: isLoading,
          child: Scaffold(
            appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.EDIT_PROFILE),
                
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TabBar(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.zero,
                  indicatorPadding: EdgeInsets.zero,
                  labelPadding: EdgeInsets.zero,
                  labelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MealTripsColors.darkGreenBgColor,
                  ),
                  unselectedLabelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MealTripsColors.lightBlack
                  ),
                  indicatorColor: MealTripsColors.darkGreenBgColor,
                  labelColor: MealTripsColors.darkGreenBgColor,
                  splashFactory: NoSplash.splashFactory,
                  dividerColor: MealTripsColors.radioBttnColor,
                  tabs: [
                    MealTripsOtherStrings.PERSONAL_DETAILS,
                    MealTripsOtherStrings.BIZ_DETAILS
                  ].map(
                    (string){
                      return Tab(
                        height: 25,
                        text: string,
                      );
                    }
                  ).toList()
                ),            
            
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
                    child: TabBarView(
                      children: [
                        MealTripsPersonalDetailsTabVIew(globalKey: prsnlDetailsKey),
                        MealTripsBusinessDetailsTabView(globalKey: bizDetailsKey)
                      ],
                    ),
                  ),
                )
              ],
            ),
            
            bottomSheet: Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
              child: Builder(
                builder: (innerContext) {
                  return MealTripsElevatedButtonWidget(
                    showLoading: isLoading,
                    onPressed: ()async{
                      final tabController = DefaultTabController.of(innerContext);
                      GenericResponseModel? response;

                      final bankData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_BANK));

                      //Personal details update
                      if(tabController.index == 0){
                        if(prsnlDetailsKey.currentState?.validate() ?? false){
                          if(bankData != null){
                            prsnlDetailsKey.currentState?.save();
                            response = await ref.read(accountProvider.notifier).updatePersonalDetails();                          
                          }

                          else{
                            await showSuccessOrFailureNotification(
                              context: context,
                              response: GenericResponseModel(
                                isSuccessful: false,
                                responseMessage: MealTripsOtherStrings.ALL_FIELDS_MUST_BE_FILLED
                              )
                            );
                          }
                        }
                      }

                      //Business details update
                      else{
                        final stateData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_STATE));
                        final lgaData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA));

                        if(bizDetailsKey.currentState?.validate() ?? false){
                          if(stateData != null && lgaData != null){
                            
                            if(MealTripsHelperFunctions.userMadeAtLeastASelection(context)){
                              if(MealTripsHelperFunctions.openingAndClosingFieldAreNotTheSame(context)){
                                bizDetailsKey.currentState?.save();
                                response = await ref.read(accountProvider.notifier).updateBusinessDetails();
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
                          }
                          else{
                            await showSuccessOrFailureNotification(
                              context: context,
                              response: GenericResponseModel(
                                isSuccessful: false,
                                responseMessage: MealTripsOtherStrings.FILL_REQUIRED_INFO
                              )
                            );
                          }
                        }                      
                      }

                      if(context.mounted && response != null){
                        await showSuccessOrFailureNotification(context: context, response: response);
                        if(response.isSuccessful! && context.mounted){
                          MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context);
                          await Future.delayed(const Duration(milliseconds: 200));
                          if(context.mounted){context.pop();}
                        }
                      }
                    },
                    buttonTitle: MealTripsOtherStrings.SAVE_CHANGES,
                  );
                }
              ),
            ),
          ),
        ),
      ),
    );
  }
}