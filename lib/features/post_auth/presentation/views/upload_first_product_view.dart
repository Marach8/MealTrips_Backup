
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
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(10.h),
                      Align(
                        alignment: Alignment.centerRight,
                        child: MealTripsCustomContainer(
                          width: 40,
                          height: 40,
                          color: MealTripsColors.white,
                          border: Border.all(width: 0.61, color: MealTripsColors.black),
                          boxShape: BoxShape.circle,
                          child: Icon(Icons.close, color: MealTripsColors.black),
                        ),
                      ),
        
                      Gap(40.h),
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
                        padding: EdgeInsets.zero,
                        showLoading: isLoading,
                        onPressed: () async{
                          // context.pushNamed(MealTripsRouteStrings.UPLOAD_MEAL);
                          final response = await ref.read(businesDetailsProvider.notifier).getProductCategories();
                          if(context.mounted && !response.isSuccessful!){
                            await showSuccessOrFailureNotification(context: context, response: response);
                          }
                          if(context.mounted && response.isSuccessful!){
                            context.pushNamed(MealTripsRouteStrings.UPLOAD_MEAL);
                          }
                        },
                        buttonTitle: MealTripsOtherStrings.UPLOAD_PRODUCT,
                      ),
                      const Gap(10),
                      MealTripsOutlinedButtonWidget(
                        onPressed: () => context.goNamed(MealTripsRouteStrings.HOME),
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