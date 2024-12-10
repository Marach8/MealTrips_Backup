import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsManageCategoriesView extends StatelessWidget {
  const MealTripsManageCategoriesView({super.key});

  @override
  Widget build(context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(
          titleText: MealTripsOtherStrings.CATEGORIES,
        ),
        body: Consumer(
          builder: (_, ref, __){
            final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.FETCH_CATS)) ?? false;
            final cats = ref.read(businesDetailsProvider.notifier).getCategories;

            int index = 0;
            
            if(isLoading){index = 1;}
            else if((cats ?? []).isEmpty){index = 2;}
            else {index = 3;}

            return MealTripsMultipleWidgetsAnimatedSwitcher(
              child: index == 1 ? Center(
                key: const ValueKey(1),
                child: MealTripsLoadingIndicatorWidget(
                  color: MealTripsColors.brandPurple,
                )
              )  : index == 2 ? MealTripsEmptyStateWidget(
                key: const ValueKey(2),
                title: MealTripsOtherStrings.NTHG_HERE,
                subtitle: MealTripsOtherStrings.DATA_NOT_AVAILABLE,
                onTap: () async{
                  final response = await ref.read(businesDetailsProvider.notifier).fetchProductCategories();
                  if(!response.isSuccessful!){
                    showSuccessOrFailureNotification(response: response);
                  }
                },
              ) : SingleChildScrollView(
                key: const ValueKey(3),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 5, 15, 10),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                MealTripsOtherStrings.CATEGORIES,
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: MealTripsFontWeights.bold,
                                  color: MealTripsColors.darkGreen
                                ),
                              ),
                              Gap(5.h),
                              Text(
                                MealTripsOtherStrings.MY_CATS_DESC,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: MealTripsColors.veryLightWhite
                                ),
                              ),
                            ],
                          ),
                          Gap(20.w),
                          Expanded(
                            child: MealTripsElevatedButtonWidget(
                              onPressed: () => context.pushNamed(MealTripsRoutes.ADD_OR_EDIT_CATS),
                              buttonTitle: MealTripsOtherStrings.ADD_CAT
                            ),
                          )
                        ],
                      ),
                    ),

                    Gap(20.h),

                    ...(cats ?? []).map(
                      (cat){
                        final isChecked = cat.isActive ?? false;

                        return Consumer(
                          builder: (_, ref, __) {
                            final identity = MealTripsOtherStrings.CAT_NAME + (cat.uuid ?? '');
                            final shouldHide = ref.watch(globalBooleanProvider(identity));

                            return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                              condition: shouldHide ?? false,
                              secondChild: const SizedBox.shrink(),
                              firstChild: Column(
                                children: [
                                  Gap(12.h),
                                  Row(
                                    children: [
                                      Consumer(
                                        builder: (_, ref, __) {
                                          final newIdentity = MealTripsOtherStrings.CATEGORIES + (cat.uuid ?? '');
                                          final isLoading = ref.watch(globalBooleanProvider(newIdentity));
                                          final isActive = ref.read(globalBooleanProvider(cat.uuid ?? '')) ?? isChecked;
                              
                                          return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                                            condition: isLoading ?? false,
                                            secondChild: Padding(
                                              padding: const EdgeInsets.only(left: 15),
                                              child: MealTripsLoadingIndicatorWidget(
                                                size: 16, color: MealTripsColors.brandPurple,
                                              ),
                                            ),
                                            firstChild: MealTripsCustomContainer(
                                              onTap: ()async{
                                                GenericResponseModel response;
                                                response = isActive 
                                                  ? await ref.read(activateDeactivateCatNotifier.notifier).deActivateACategory(cat.uuid ?? '')
                                                  : await ref.read(activateDeactivateCatNotifier.notifier).activateACategory(cat.uuid ?? '');
                                                if(!response.isSuccessful!){
                                                  showSuccessOrFailureNotification(response: response);
                                                }
                                              },
                                              margin: const EdgeInsets.only(left: 15),
                                              color: isActive ? MealTripsColors.vendorSideBgColor : MealTripsColors.transparent,
                                              height: 18, width: 18, radius: 3,
                                              border: Border.all(width: 0.5, color: MealTripsColors.lightBlack),
                                              child: isActive ? FittedBox(
                                                fit: BoxFit.scaleDown,
                                                child: Icon(
                                                  Icons.check,
                                                  color: isActive ? MealTripsColors.white : null,
                                                )
                                              ) : const SizedBox.shrink()
                                            ),
                                          );
                                        }
                                      ),
                                      const Gap(15),
                                      Expanded(
                                        child: Text(
                                          cat.categoryName ?? '',
                                          style: Theme.of(context).textTheme.bodySmall
                                        ),
                                      ),

                                      MealTripsCustomContainer(
                                        onTap: () => context.pushNamed(
                                          MealTripsRoutes.ADD_OR_EDIT_CATS,
                                          extra: cat
                                        ),
                                        height: 26.h, width: 72.w, radius: 15,
                                        border: Border.all(color: MealTripsColors.grey),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            const Icon(Iconsax.edit_2, size: 14),
                                            Gap(2.h),
                                            Text(
                                              MealTripsOtherStrings.EDIT,
                                              style: Theme.of(context).textTheme.bodySmall
                                            ),
                                          ],
                                        ),
                                      ),
                                      Gap(5.w),
                                      
                                      MealTripsCustomContainer(
                                        onTap: ()async{
                                          final shouldDelete = await showConfirmDeletionDialog(context: context, itemToDelete: cat.categoryName ?? '');
                                          if(shouldDelete ?? false){
                                            final response = await ref.read(activateDeactivateCatNotifier.notifier).deleteACategory(cat.uuid ?? '');
                                            if(!response.isSuccessful!){
                                              showSuccessOrFailureNotification(response: response);
                                            }
                                          }
                                        },
                                        margin: const EdgeInsets.only(right: 15),
                                        height: 26.h, width: 72.w, radius: 15,
                                        border: Border.all(color: MealTripsColors.grey),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Consumer(
                                              builder: (_, ref, __) {
                                                final identity = MealTripsOtherStrings.DELETE + (cat.uuid ?? '');
                                                final isLoading = ref.watch(globalBooleanProvider(identity));
                              
                                                return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                                                  condition: isLoading ?? false,
                                                  secondChild: MealTripsLoadingIndicatorWidget(
                                                    size: 12, color: MealTripsColors.brandPurple, strokeWidth: 1,
                                                  ),
                                                  firstChild: const Icon(Iconsax.trash, size: 14)
                                                );
                                              }
                                            ),
                                            Gap(2.h),
                                            Text(
                                              MealTripsOtherStrings.DELETE,
                                              style: Theme.of(context).textTheme.bodySmall
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                              
                                  Gap(12.h),
                                  
                                  MealTripsCustomContainer(   
                                    height: 1, color: MealTripsColors.grey,                         
                                    width: MealTripsHelperFunctions.getScreenWidth(context),
                                    child: const SizedBox.shrink(),
                                  )
                                ],
                              ),
                            );
                          }
                        );
                      }
                    )
                  ],
                ),
              )
            );
          },
        ),
      ),
    );
  }
}