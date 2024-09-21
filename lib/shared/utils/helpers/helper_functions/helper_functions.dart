
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHelperFunctions{
  const MealTripsHelperFunctions._();

  static double getScreenWidth (BuildContext context)
    => MediaQuery.of(context).size.width;

  static double getScreenHeight (BuildContext context)
    => MediaQuery.of(context).size.height;


  static ProviderContainer getRef(BuildContext context) 
    => ProviderScope.containerOf(context, listen: false);

  
  static setAProvider({
    BuildContext? context,
    required StateProvider provider,
    required dynamic value,
    WidgetRef? widgetRef,
    Ref? ref
  }){
    dynamic reference;
    if(widgetRef != null){
      reference = widgetRef;
    }
    else if(ref != null){
      reference = ref;
    }
    else{
      reference = getRef(context!);
    }
    reference.read(provider.notifier).state = value;
  }


  static Future<void> executeFnctnAccordingly({
    required BuildContext context,
    required dynamic locationData
  }) async{
    final ref = getRef(context);

    if(locationData is StateData){
      await ref.read(businesDetailsProvider.notifier).getLGAs();
    }
    else if(locationData is LgaData){

    }
  }


  static void executeOnlyOnce({
    required BuildContext context,
    required VoidCallback function
  }){
    final ref = getRef(context);
    final shouldExecute = ref.read(globalBooleanProvider(MealTripsOtherStrings.EXECUTE));
    if(shouldExecute ?? true){
      function();
      ref.read(globalBooleanProvider(MealTripsOtherStrings.EXECUTE).notifier).state = false;
    }
  }


  static resetProviders(BuildContext context){
    final ref = getRef(context);
    for(var provider in listOfProviders){
      ref.invalidate(provider);
    }
  }


  static bool checkConditionsAndExecute({
    required List<bool> constraints,
    required VoidCallback function
  }){
    final shouldExecute = constraints.every(
      (constraint) => constraint == true
    );

    if(shouldExecute){
      function();
      return true;
    }
    return false;
  }


  static String formatTime(int? seconds) {
    if(seconds != null){
      final int hours = seconds ~/ 3600;
      final int minutes = (seconds % 3600) ~/ 60;
      final int secondsRemaining = seconds % 60;
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secondsRemaining.toString().padLeft(2, '0')}';
    }
    else{
      return MealTripsOtherStrings.EMPTY_STRING;
    }
  }
    

  static bool checkStringsEquality(
    String string1,
    String string2
  ) => string1.isNotEmpty && string2.isNotEmpty && string1 == string2;


  static void hideAnyMountedSnackbar(BuildContext context)
    => ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();


  static bool formIsValidated(GlobalKey<FormState> form)
    => form.currentState?.validate() ?? false;


  static void toggleABooleanProvider({
    required StateProvider<bool?> provider,
    required BuildContext context
  }){
    final ref = getRef(context);
    final initialValue = ref.read(provider) ?? false;
    ref.read(provider.notifier).state = !initialValue;
  }


  static void unselectOtherWeekDays(BuildContext context){
    final ref = getRef(context);

    for(var i in listOfWeekDays){
      ref.invalidate(globalBooleanProvider(i));
    }
  }


  static bool userMadeAtLeastASelection(BuildContext context){
    final ref = getRef(context);
    listOfWeekDays.add(MealTripsOtherStrings.ALL_DAY);
    return listOfWeekDays.any(
      (dayOfWeek){
        final value = ref.read(globalBooleanProvider(dayOfWeek)) ?? false;
        
        final openingHourIdentity = dayOfWeek + MealTripsOtherStrings.OPENS;
        final closingHourIdentity = dayOfWeek + MealTripsOtherStrings.CLOSES;

        final openingHour = ref.read(globalStringProvider(openingHourIdentity));
        final closingHour = ref.read(globalStringProvider(closingHourIdentity));

        return value && openingHour.isNotEmpty && closingHour.isNotEmpty;
      }
    );
  }


  static bool openingAndClosingFieldAreNotTheSame(BuildContext context){
    final ref = getRef(context);
    listOfWeekDays.add(MealTripsOtherStrings.ALL_DAY);
    return listOfWeekDays.every(
      (dayOfWeek){
        final openingHourIdentity = dayOfWeek + MealTripsOtherStrings.OPENS;
        final closingHourIdentity = dayOfWeek + MealTripsOtherStrings.CLOSES;

        final openingHour = ref.read(globalStringProvider(openingHourIdentity));
        final closingHour = ref.read(globalStringProvider(closingHourIdentity));

        if(openingHour.isEmpty && closingHour.isEmpty){
          return true;
        }
        return openingHour != closingHour;
      }
    );
  }


  static bool orderIsStillValid(String isoDateTimeString) {
    DateTime parsedDateTime = DateTime.parse(isoDateTimeString);
    DateTime now = DateTime.now();

    Duration difference = now.difference(parsedDateTime);
    return difference.inHours < 1;
  }


  static String formatSendingTime(String? time){
    if(time != null){
      DateTime dateTime = DateTime.parse(time);
    
      return DateFormat('hh:mm a').format(dateTime.toLocal());
    }
    else{
      return MealTripsOtherStrings.EMPTY_STRING;
    }
  }


  static void setInitialBusinessType(BuildContext context) async{
    final ref = getRef(context);
    final initialType = ref.read(globalStringProvider(MealTripsOtherStrings.BIZ_TYPE));

    if(initialType.isEmpty){
      await Future.delayed(const Duration(seconds: 1));
      if(context.mounted){
        MealTripsHelperFunctions.setAProvider(
          context: context,
          provider: globalStringProvider(MealTripsOtherStrings.BIZ_TYPE),
          value: MealTripsOtherStrings.RESTAURANT
        );
      }
    }
  }


  static void hideAnyMountedMaterialBanner(BuildContext context)
    => ScaffoldMessenger.maybeOf(context)?.hideCurrentMaterialBanner();


  static Future<void> pickImage(BuildContext context) async{
    final imagePicker = ImagePicker();
    await imagePicker.pickImage(
      source: ImageSource.gallery
    ).then(
      (imageFile){
        if(context.mounted && imageFile != null){
          final ref = MealTripsHelperFunctions.getRef(context);
          ref.read(
            globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE).notifier
          ).state = File(imageFile.path);
        }
      }
    );
  }



  static void resetProvidersInTheUploadProductView(WidgetRef ref){
    final list = [
      globalBooleanProvider(MealTripsOtherStrings.UPLOAD_AS_TOPPING),
      globalObjectProvider(MealTripsOtherStrings.SELECT_PRODUCT_CAT),
      globalStringProvider(MealTripsOtherStrings.SELECT_PRODUCT_TYPE),
      globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE),
      globalStringProvider(MealTripsOtherStrings.FREE_TOPPING),
      globalStringProvider(MealTripsOtherStrings.SELECT_PRODUCT_CAT)
    ];

    for(var i in list){
      ref.invalidate(i);
    }
  }
}