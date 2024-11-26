
import 'package:mealtrips_vendor_v2/global_export.dart';

Future<String?> showGetVendorLocationDialog(BuildContext context) async {

  return await showModalBottomSheet<String?>(
    context: context,
    backgroundColor: MealTripsColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(32).r,
        topRight: const Radius.circular(32).r,
      ),
    ),
    isScrollControlled: true,
    builder: (_) {
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(15.h, 20, 15.h, (MediaQuery.viewInsetsOf(context).bottom + 20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.center,
              child: MealTripsCustomContainer(
                color: MealTripsColors.uploadProductBgColor,
                radius: 10, width: 60.w, height: 6.h,
                child: const SizedBox.shrink(),
              ),
            ),
            Gap(40.h),
            Text(
              MealTripsOtherStrings.REQUEST_DISPATCHER.toUpperCase(),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: MealTripsColors.lightBlack
              )
            ),
            Gap(25.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.UR_LOCATION),
            MealTripsTextFieldWidget(
              controller: TextEditingController(),
              hintText: MealTripsOtherStrings.ENTER_SEARCH_KEYWORD,
              onChanged: (text){
                MealTripsHelperFunctions.callDebouncer(
                  1,
                  () async{
                    final ref = MealTripsHelperFunctions.getRef(context);
                    await ref.read(orderDetailProvider.notifier).fetchGooglePlaces(text ?? '');
                  },
                );
              },
            ),

            Gap(30.h),


            Align(
              alignment: Alignment.center,
              child: Consumer(
                builder: (_, ref, __){
                  final isLoading = ref.watch(orderDetailProvider) is AsyncLoading;
                  final googlePlaces = ref.read(orderDetailProvider.notifier).googlePlaces;
              
                  if(isLoading){
                    return MealTripsLoadingIndicatorWidget(color: MealTripsColors.brandGreen);
                  }

                  if(googlePlaces == null){
                    return const SizedBox.shrink();
                  }
              
                  if((googlePlaces.predictions ?? []).isEmpty){
                    return MealTripsEmptyStateWidget(
                      title: MealTripsOtherStrings.NO_RESULTS,
                      subtitle: '', height: 100.h,
                      imagePath: MealTripsImageStrings.EMPTY_ORDERS_ICON,
                    );
                  }
              
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: (googlePlaces.predictions ?? []).map(
                      (prediction){
                        return MealTripsCustomContainer(
                          onTap: () => context.pop(prediction.placeId),
                          radius: 5.r,
                          border: Border.all(
                            color: MealTripsColors.brandGreen,
                            width: 0.3
                          ),
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                          child: Text(
                            maxLines: 5,
                            prediction.description ?? '',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: MealTripsColors.brandGreen
                            ),
                          ),
                        );
                      }
                    ).toList()
                  );
                }
              ),
            ),
          ],
        )
      );
    },
  );
}
