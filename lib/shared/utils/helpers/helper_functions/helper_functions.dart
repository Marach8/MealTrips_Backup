import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class HasCreatedAt {DateTime? get createdAt;}

class MealTripsHelperFunctions{
  const MealTripsHelperFunctions._();

  static double getScreenWidth (BuildContext context)
    => MediaQuery.sizeOf(context).width;

  static double getScreenHeight (BuildContext context)
    => MediaQuery.sizeOf(context).height;


  static ProviderContainer getRef(BuildContext context) 
    => ProviderScope.containerOf(context, listen: false);


  static Timer? _debounce;
  static void callDebouncer(int duration, Function func, [List<dynamic>? args]) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(
      Duration(seconds: duration),
      () {
        if (args != null) {Function.apply(func, args);}
        else {func();}
      }
    );
  }

  void disposeDebouncer() {
    _debounce?.cancel();
  }    


  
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

    if(locationData is CountryData){
      //Do not auto select state
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.BENUE));
      await ref.read(businesDetailsProvider.notifier).getStates();
    }
    else if(locationData is StateData){
      await ref.read(businesDetailsProvider.notifier).fetchLGAs();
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



  static void selectOrUnselectToppingToBeAddedToAProduct({
    required BuildContext context,
    required ToppingModel topping,
  }){
    final ref = getRef(context);
    final isSelected = ref.read(globalBooleanProvider(topping.images?.first ?? ''));
    final listOfSelectedTopping = ref.read(
      globalObjectProvider(MealTripsOtherStrings.TOPPINGS)) as List<dynamic>?;

    if(isSelected ?? false){
      final newList = [...(listOfSelectedTopping ?? []), topping];
      setAProvider(
        provider: globalObjectProvider(MealTripsOtherStrings.TOPPINGS),
        value: newList, context: context
      );
    }
    else if(listOfSelectedTopping != null && listOfSelectedTopping.isNotEmpty){
      final newList = List<ToppingModel>.from(listOfSelectedTopping)..remove(topping);
      setAProvider(
        provider: globalObjectProvider(MealTripsOtherStrings.TOPPINGS),
        value: newList, context: context,
      );
    }
  }



  static void initializeVoucherEditFields({
    required WidgetRef ref,
    required CouponData couponData
  }){
    List<String> listOfCatNames = [];

    setAProvider(
      provider: globalStringProvider(MealTripsOtherStrings.FIXED),
      value: couponData.amountType?.capitalize, widgetRef: ref
    );

    setAProvider(
      provider: globalStringProvider(MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS),
      value: couponData.eligibleUsers?.capitalize, widgetRef: ref
    );

    if((couponData.categories ?? []).isEmpty){
      final data = ref.read(businesDetailsProvider.notifier).getActiveCategories ?? [];
      listOfCatNames = (data).map(
        (cat) => cat.categoryName ?? ''
      ).toList();

      setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.ALL),
        value: true, widgetRef: ref
      );
      //This provider ensures that the "All" controls the other checkboxes
      setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.VOUCHER_NAME),
        value: true, widgetRef: ref
      );      
    }

    for(VoucherCategory cat in couponData.categories ?? []){
      listOfCatNames.add(cat.name ?? '');
      setAProvider(
        provider: globalBooleanProvider(cat.name ?? ''),
        value: true, widgetRef: ref
      );
    }
    setAProvider(
      provider: globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL),
      value: List<String>.from(couponData.usersEmail ?? []),
      widgetRef: ref
    );

    setAProvider(
      provider: globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS),
      value: listOfCatNames, widgetRef: ref
    );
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


  static String formatCountDownTime(int? seconds) {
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

    final initialValue = reference.read(provider) ?? false;
    reference.read(provider.notifier).state = !initialValue;
  }


  static void unselectOtherWeekDays(WidgetRef ref){
    listOfWeekDays.removeWhere((weekDay) => weekDay == MealTripsOtherStrings.ALL_DAY);

    for(var i in listOfWeekDays){
      ref.invalidate(globalBooleanProvider(i));
    }
  }



  static bool orderIsExpired(String timeStamp) {
    try {
      final orderTime = DateTime.parse(timeStamp);
      final now = DateTime.now();

      return now.difference(orderTime).inMinutes >= 10;
    } catch (e) {
      return true;
    }
  }




  static void unselectOtherCategories(WidgetRef ref){
    final categoriesData = ref.read(businesDetailsProvider.notifier).getActiveCategories;

    for(CategoryData i in categoriesData ?? []){
      ref.invalidate(globalBooleanProvider(i.categoryName ?? ''));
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

        final dayOfWeekIsSelected = ref.read(globalBooleanProvider(dayOfWeek));

        if(dayOfWeekIsSelected ?? false){
          return openingHour != closingHour;
        }
        return true;
      }
    );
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
    await ref.read(robinStorageProvider).set(
      MealTripsOtherStrings.BIZ_TYPE,
      businessType
    );
  }



  static void initializeBankDetails({
    required Ref ref,
    required String bankName
  }){
    MealTripsHelperFunctions.setAProvider(
      provider: globalStringProvider(MealTripsOtherStrings.SELECT_BANK),
      value: bankName, ref: ref
    );

    final banksData = ref.read(businesDetailsProvider.notifier).getBanksData ?? [];
    final selectedBank = banksData.firstWhere(
      (bankData) => bankData.name?.toLowerCase() == bankName.toLowerCase(),
      orElse: () => BankData()
    );
    MealTripsHelperFunctions.setAProvider(
      provider: globalObjectProvider(MealTripsOtherStrings.SELECT_BANK),
      value: selectedBank, ref: ref
    );
  }



  static void initializeStateDetails({
    required Ref ref,
    required String stateName,
  }){
    MealTripsHelperFunctions.setAProvider(
      provider: globalStringProvider(MealTripsOtherStrings.SELECT_STATE),
      value: stateName, ref: ref
    );

    final statesData = ref.read(businesDetailsProvider.notifier).getStatesData ?? [];
    final selectedState = statesData.firstWhere(
      (stateData) => stateData.name?.toLowerCase() == stateName.toLowerCase(),
      orElse: () => StateData()
    );
    MealTripsHelperFunctions.setAProvider(
      provider: globalObjectProvider(MealTripsOtherStrings.SELECT_STATE),
      value: selectedState, ref: ref
    );
  }



  static void initializeLGADetails({
    required Ref ref,
    required String lgaName
  }){
    MealTripsHelperFunctions.setAProvider(
      provider: globalStringProvider(MealTripsOtherStrings.SELECT_LGA),
      value: lgaName, ref: ref
    );

    final lgasData = ref.read(businesDetailsProvider.notifier).getLocalGovtsData ?? [];
    final selectedLGA = lgasData.firstWhere(
      (lgaData) => lgaData.name?.toLowerCase() == lgaName.toLowerCase(),
      orElse: () => LgaData()
    );
    MealTripsHelperFunctions.setAProvider(
      provider: globalObjectProvider(MealTripsOtherStrings.SELECT_LGA),
      value: selectedLGA, ref: ref
    );
  }



  static void initializeOrResetAvailablePeriods({
    required Ref ref,
    bool? shouldReset
  }){
    Future.delayed(
      Duration(milliseconds: shouldReset ?? false ? 0 : 500),
      (){
        final vendorAvailability = ref.read(menuProvider.notifier).getOpeningPeriods;
        for(WorkingPeriodData i in (vendorAvailability?.data ?? [])){
          final openingHourIdentity = (i.dayOfWeek?.capitalize ?? '') + MealTripsOtherStrings.OPENS;
          final closingHourIdentity = (i.dayOfWeek?.capitalize ?? '') + MealTripsOtherStrings.CLOSES;

          if(shouldReset ?? false){
            ref.invalidate(globalBooleanProvider(i.dayOfWeek?.capitalize ?? ''));
            ref.invalidate(globalStringProvider(openingHourIdentity));
            ref.invalidate(globalStringProvider(closingHourIdentity));
          }

          else{              
            MealTripsHelperFunctions.setAProvider(
              provider: globalBooleanProvider(i.dayOfWeek?.capitalize ?? ''),
              value: true, ref: ref
            );

            MealTripsHelperFunctions.setAProvider(
              provider: globalStringProvider(openingHourIdentity),
              value: i.startTime?.substring(0, 5), ref: ref
            );

            MealTripsHelperFunctions.setAProvider(
              provider: globalStringProvider(closingHourIdentity),
              value: i.endTime?.substring(0, 5), ref: ref
            );
          }
        }
      }
    );
  }



  static void hideAnyMountedMaterialBanner(BuildContext context)
    => ScaffoldMessenger.maybeOf(context)?.hideCurrentMaterialBanner();



  static Future<File?> pickImage(BuildContext context) async{
    final imagePicker = ImagePicker();
    return await imagePicker.pickImage(
      source: ImageSource.gallery
    ).then(
      (imageFile){
        if(context.mounted && imageFile != null){
          setAProvider(
            provider: globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE),
            value: File(imageFile.path), context: context
          );
          return File(imageFile.path);
        }
        return null;
      }
    );
  }



  static bool? checkIfCurrentTimeIsInRange({
    required String? startTime,
    required String? endTime
  }) {
    if(startTime != null && endTime != null){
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



  static WorkingPeriodData? getCurrentDay({
    required WorkingPeriodsResponseModel? workingPeriods
  }){
    final today = DateFormat('EEEE').format(DateTime.now()).toLowerCase();

    WorkingPeriodData? currentDay;

    for(WorkingPeriodData workingPeriodData in workingPeriods?.data ?? []){
      if(workingPeriodData.dayOfWeek?.trim() == today.trim()){
        currentDay = workingPeriodData;
      }
    }

    return currentDay;
  }



  static void resetProvidersInTheUploadProductView(dynamic ref){    
    final list = [
      globalBooleanProvider(MealTripsOtherStrings.UPLOAD_AS_TOPPING),
      globalObjectProvider(MealTripsOtherStrings.SELECT_PRODUCT_CAT),
      globalStringProvider(MealTripsOtherStrings.SELECT_PRODUCT_TYPE),
      globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE),
      globalStringProvider(MealTripsOtherStrings.FREE_TOPPING),
      globalStringProvider(MealTripsOtherStrings.SELECT_PRODUCT_CAT),
      globalObjectProvider(MealTripsOtherStrings.TOPPINGS)
    ];

    for(var i in list){
      ref.invalidate(i);
    }
  }


  static void resetProvidersUsedInCreatingVoucher(dynamic ref){
    final list = [
      globalStringProvider(MealTripsOtherStrings.COUPON_OPTION),
      globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS),
      globalStringProvider(MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS),
      globalStringProvider(MealTripsOtherStrings.FIXED),
      globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL),
      globalStringProvider(MealTripsOtherStrings.EXPIRY_DATE)
    ];

    ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.ALL));
    
    final data = ref.read(businesDetailsProvider.notifier).getActiveCategories ?? [];
    for(CategoryData i in data){
      ref.invalidate(globalBooleanProvider(i.categoryName ?? ''));
    }
    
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
        globalStringProvider(MealTripsOtherStrings.PREP_TIME),
        globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS),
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
  


  static Map<String, List<dynamic>> sortItemsAccording2Date<T extends HasCreatedAt>(List<dynamic>? items) {
    String formatDay(DateTime timestamp) {
      final now = DateTime.now();
      final differenceInDays = now.difference(timestamp).inDays;

      if (differenceInDays == 0) {
        return MealTripsOtherStrings.TODAY;
      } else if (differenceInDays == 1) {
        return MealTripsOtherStrings.YESTERDAY;
      } else {
        final DateFormat formatter = DateFormat('dd MMMM yyyy');
        return formatter.format(timestamp);
      }
    }

    final groupedEntities = <String, List<dynamic>>{};
    items?.sort(
      (a, b) => (b.createdAt ?? DateTime.now()).compareTo((a.createdAt ?? DateTime.now())),
    );

    for (dynamic item in items ?? []) {
      final datetime = item.createdAt;
      if (datetime == null) continue;

      final formattedDayKey = formatDay(datetime);

      if (!groupedEntities.containsKey(formattedDayKey)) {
        groupedEntities[formattedDayKey] = [];
      }

      groupedEntities[formattedDayKey]!.add(item);
    }

    return groupedEntities;
  }



  static Future<void> selectDateTime(BuildContext context) async{
    String date = '' ; String time = '';
    await showDatePicker(
      context: context, 
      firstDate: DateTime(2024),
      lastDate: DateTime(2050),

    ).then(
      (dateObject) async{
        if(context.mounted){
          await showTimePicker(
            context: context, 
            initialTime: TimeOfDay.now(),
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
                child: child!,
              );
            },
          ).then(
            (timeObject){
              if(dateObject != null){
                date = DateFormat('yyyy-MM-dd').format(dateObject);
              }

              if(timeObject != null){
                final hour = timeObject.hour.toString().padLeft(2, '0');
                final minute = timeObject.minute;
                time = '$hour:$minute:00';            
              }
            }
          );
        }      
      }
    );

    if(context.mounted){
      setAProvider(
        provider: globalStringProvider(MealTripsOtherStrings.EXPIRY_DATE),
        value: '$date $time'.trim(), context: context
      );
    }
  }
}