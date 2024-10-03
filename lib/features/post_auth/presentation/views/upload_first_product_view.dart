
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsUploadFirstProductScreen extends ConsumerWidget {
  const MealTripsUploadFirstProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final bizDetailsState = ref.watch(businesDetailsProvider);
    final isLoading = bizDetailsState is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      bgColor: MealTripsColors.uploadProductBgColor,
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          backgroundColor: MealTripsColors.uploadProductBgColor,
          body: SafeArea(
            child: MealTripsAbsorbPointerWidget(
              shouldAbsorb: isLoading,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, kToolbarHeight, 15, 40),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [                             
                      Text(
                        maxLines: 3,
                        MealTripsOtherStrings.UPLOAD_UR_1ST_PRODUCT,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                
                      Gap(10.h),
                
                      Text(
                        maxLines: 5,
                        MealTripsOtherStrings.HIT_D_GROUND_RUNNING,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.black
                        ),
                      ),
                      Gap(20.h),
                      
                      const MealTripsImageLoaderWidget(
                        imagePath: MealTripsImageStrings.FOOD_GRID,
                      ),
                      Gap(150.h),
                      MealTripsElevatedButtonWidget(
                        showLoading: isLoading,
                        onPressed: () async{

                          final response = await ref.read(businesDetailsProvider.notifier).getProductCategories();
                          if(context.mounted && !response.isSuccessful!){
                            await showSuccessOrFailureNotification(context: context, response: response);
                          }
                          if(response.isSuccessful!){
                            final businessType = await ref.read(robinStorageProvider).get(
                              MealTripsOtherStrings.BIZ_TYPE,
                            ) as String;
                            if(context.mounted){
                              context.pushNamed(MealTripsRoutes.UPLOAD_PRODUCT, extra: businessType);
                            }
                          }
                        },
                        buttonTitle: MealTripsOtherStrings.UPLOAD_PRODUCT,
                      ),

                      MealTripsOutlinedButtonWidget(
                        onPressed: () => context.goNamed(MealTripsRoutes.HOME),
                        borderColor: MealTripsColors.darkGreenBgColor,
                        buttonTitle: MealTripsOtherStrings.DO_LATER,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}