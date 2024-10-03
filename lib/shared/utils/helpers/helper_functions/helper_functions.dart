
import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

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



  static resetProviders({
    BuildContext? context,
    required List<StateProvider> providers,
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

    for(var provider in providers){
      reference.invalidate(provider);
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

        final dayOfWeekIsSelected = ref.read(globalBooleanProvider(dayOfWeek)) ?? true;

        if(openingHour.isEmpty && closingHour.isEmpty){
          return true;
        }
        return openingHour != closingHour;
      }
    );
  }


  static bool orderIsStillValid(String? isoDateTimeString) {
    if(isoDateTimeString != null){
      DateTime parsedDateTime = DateTime.parse(isoDateTimeString);
      DateTime now = DateTime.now();

      Duration difference = now.difference(parsedDateTime);
      return difference.inHours < 1;
    }
    return false;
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


  static void setBusinessType({
    required BuildContext context,
    required String businessType
  }) async{
    final ref = getRef(context);
    await Future.delayed(const Duration(seconds: 1));
    ref.read(robinStorageProvider).set(
      MealTripsOtherStrings.BIZ_TYPE,
      businessType
    );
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



  static bool? checkIfCurrentTimeIsInRange({
    required String? startTime,
    required String? endTime
  }) {
    if(startTime != null && endTime != null){
      marach.log('I am null');
      DateTime now = DateTime.now();
      String currentTimeString = DateFormat.Hms().format(now);
      
      DateFormat format = DateFormat.Hms();
      DateTime start = format.parse(startTime);
      DateTime end = format.parse(endTime);
      DateTime currentTime = format.parse(currentTimeString);

      // Check if the range wraps around midnight
      if (start.isBefore(end)) {
        // Range does not wrap around midnight
        return currentTime.isAfter(start) && currentTime.isBefore(end) ||
          currentTime.isAtSameMomentAs(start) || currentTime.isAtSameMomentAs(end);
      } else {
        // Range wraps around midnight
        return currentTime.isAfter(start) || currentTime.isBefore(end) ||
          currentTime.isAtSameMomentAs(start) || currentTime.isAtSameMomentAs(end);
      }
    }
    return null;
  }



  static List<dynamic> checkIfVendorIsOpen({
    required WorkingPeriodsResponseModel? workingPeriods
  }){
    final today = DateFormat('EEEE').format(DateTime.now()).toLowerCase();

    WorkingPeriodData? currentDay;

    for(WorkingPeriodData workingPeriodData in workingPeriods?.data ?? []){
      if(workingPeriodData.dayOfWeek?.trim() == today.trim()){
        currentDay = workingPeriodData;
      }
    }

    if (currentDay == null || currentDay.isClosed != 1.toString()){
      return [false, currentDay];
    }
    else{
      bool? isOpen;
      Timer.periodic(
        const Duration(minutes: 1),
        (_){
          // isOpen = checkIfCurrentTimeIsInRange(
          //   startTime: currentDay?.startTime,
          //   endTime: currentDay?.endTime
          // );
        }
      );
      marach.log(currentDay.toString());
      marach.log(isOpen.toString());
      return [isOpen, currentDay];
    }
  }



  static void resetProvidersInTheUploadProductView(dynamic ref){
    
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



  static void resetProvidersUsedInCompleteProfile({
    BuildContext? context,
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

    const allDayOpeningIdentity = MealTripsOtherStrings.ALL_DAY + MealTripsOtherStrings.OPENS;
    const allDayClosingIdentity = MealTripsOtherStrings.ALL_DAY + MealTripsOtherStrings.CLOSES;

    resetProviders(
      ref: reference,
      providers: [
        globalObjectProvider(MealTripsOtherStrings.SELECT_STATE),
        globalObjectProvider(MealTripsOtherStrings.SELECT_LGA),
        globalBooleanProvider(MealTripsOtherStrings.ALL_DAY),
        globalStringProvider(MealTripsOtherStrings.SELECT_LGA),
        globalStringProvider(MealTripsOtherStrings.SELECT_STATE),
        globalStringProvider(allDayOpeningIdentity),
        globalStringProvider(allDayClosingIdentity)        
      ]
    );

    for (var dayOfWeek in listOfWeekDays){
      reference.invalidate(globalBooleanProvider(dayOfWeek));
      final openingIdentity = dayOfWeek + MealTripsOtherStrings.OPENS;
      final closingIdentity = dayOfWeek + MealTripsOtherStrings.CLOSES;

      reference.invalidate(globalStringProvider(openingIdentity));
      reference.invalidate(globalStringProvider(closingIdentity));
    }
  }



  static List<dynamic> checkOrderStatus(String? orderStatus){
    if(orderStatus == OrderStatus.cancelled.name){
      return [MealTripsOtherStrings.EXPIRED, MealTripsColors.redColor];
    }
    else if(orderStatus == OrderStatus.completed.name){
      return [MealTripsOtherStrings.DELIVERED, MealTripsColors.darkGreenBgColor];
    }
    else if(orderStatus == OrderStatus.pending.name){
      return [MealTripsOtherStrings.PENDING, MealTripsColors.brandOrange];
    }
    else if(orderStatus == MealTripsOtherStrings.PENDING_PAYMENT){
      return [MealTripsOtherStrings.PROCESSING, MealTripsColors.brandOrange];
    }
    else{
      return [MealTripsOtherStrings.EMPTY_STRING, MealTripsColors.transparent];
    }
  }
}