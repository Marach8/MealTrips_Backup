import 'package:mealtrips_vendor_v2/global_export.dart';

Future<void> showSuccessOrFailureNotification({
  required BuildContext context,
  required GenericResponseModel response,
  int? duration
}) async{
  Completer<void> completer = Completer<void>();

  ScaffoldMessenger.of(context).showMaterialBanner(
    MaterialBanner(
      backgroundColor: MealTripsColors.white,
      elevation: 0,
      onVisible: () async => await Future.delayed(
        Duration(seconds: duration ?? 3)
      ).then(
        (_) async {
          if(context.mounted){
            MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context);
            await Future.delayed(const Duration(milliseconds: 400));
            if (!completer.isCompleted) {
              completer.complete();
            }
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
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MealTripsColors.black
                ),
              ),
            ),
            const Gap(20),
            GestureDetector(
              onTap: () => MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context),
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




//Ensure to pass either a widget or a child when you call this fctn.
Future<void> showMaterialBannerNotification({
  required BuildContext context,
  String? content,
  Widget? child,
  int? duration
}) async{
  Completer<void> completer = Completer<void>();

  ScaffoldMessenger.of(context).showMaterialBanner(
    MaterialBanner(
      backgroundColor: MealTripsColors.white,
      elevation: 0,
      onVisible: () async => await Future.delayed(
        Duration(seconds: duration ?? 3)
      ).then(
        (_) {
          if(context.mounted){
            MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context);
            if (!completer.isCompleted) {
              completer.complete();
            }
          }
        }
      ),
      dividerColor: MealTripsColors.white,
      content: MealTripsCustomContainer(
        color: MealTripsColors.uploadProductBgColor,
        child: Row(
          children: [
            MealTripsCustomContainer(
              height: 72.h, width: 5,
              color: MealTripsColors.lightBlack,
              child: const SizedBox.shrink(),
            ),
            const Gap(10),
            const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.NOTIF_ICON),
            const Gap(10),
            Expanded(
              child: content != null ? Text(
                maxLines: 10,
                content,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MealTripsColors.black
                ),
              ) : child!,
            ),
            const Gap(20),
            GestureDetector(
              onTap: () => MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context),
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