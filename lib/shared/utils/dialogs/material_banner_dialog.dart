import 'package:mealtrips_vendor_v2/global_export.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

Future<void> showSuccessOrFailureNotification({
  required GenericResponseModel response,
  int? duration
}) async{
  Completer<void> completer = Completer<void>();

  scaffoldMessengerKey.currentState?.showMaterialBanner(
    MaterialBanner(
      backgroundColor: MealTripsColors.white,
      elevation: 0,
      onVisible: () async => await Future.delayed(
        Duration(seconds: duration ?? 3)
      ).then(
        (_) {
          scaffoldMessengerKey.currentState?.hideCurrentMaterialBanner();
          if(!completer.isCompleted) {
            completer.complete();
          }
        }
      ),
      dividerColor: MealTripsColors.white,
      content: MealTripsCustomContainer(
        color: response.isSuccessful! ? MealTripsColors.materialBannerSuccessBgColor
          : MealTripsColors.materialBannerFailureBgColor,
        child: Row(
          children: [
            MealTripsCustomContainer(
              height: 72.h, width: 5,
              color: response.isSuccessful! ? MealTripsColors.greenColor : MealTripsColors.redColor, 
              child: const SizedBox.shrink(),
            ),
            const Gap(10),
            MealTripsImageLoaderWidget(
              imagePath: response.isSuccessful! ? MealTripsImageStrings.SUCCESS_ICON 
              : MealTripsImageStrings.WARNING_ICON
            ),
            const Gap(10),
            Expanded(
              child: Text(
                maxLines: 10,
                response.responseMessage!,
                style: TextStyle(
                  color: MealTripsColors.textDark,
                  fontSize: MealTripsFontSizes.size14,
                  fontWeight: MealTripsFontWeights.regular,
                  overflow: TextOverflow.ellipsis,
                ), 
              ),
            ),
            const Gap(20),
            GestureDetector(
              onTap: (){
                scaffoldMessengerKey.currentState?.hideCurrentMaterialBanner();
                if (!completer.isCompleted) {
                  completer.complete();
                }
              },
              child: const Icon(Icons.close, size: 20,),
            ),
            const Gap(10)
          ],
        ),
      ),
      actions: const [SizedBox.shrink()]
    )
  );
  await completer.future;
}