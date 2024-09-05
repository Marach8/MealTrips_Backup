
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
    required BuildContext context,
    required StateProvider provider,
    required dynamic value
  }){
    final ref = getRef(context);
    ref.read(provider.notifier).state = value;
  }


  static resetProviders({
    required List<ProviderBase> providers,
    required BuildContext context
  }){
    final ref = getRef(context);
    for(var provider in providers){
      ref.invalidate(provider);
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


  static void hideAnyMountedMaterialBanner(BuildContext context)
    => ScaffoldMessenger.maybeOf(context)?.hideCurrentMaterialBanner();


  static void watchInputsOnClosingOrOpeningHoursFields({
    required String controllerText,
    required String commonIdentityOfFields,
    required String singleField,
    required BuildContext context
  }){
    final ref = getRef(context);
    //final validator = Validator();

    //validator.validateTime(opensControllerText.trim().toUpperCase())
    final providerIdentityToToggle = commonIdentityOfFields + singleField;

    if(controllerText.isNotEmpty){
      ref.read(globalBooleanProvider(providerIdentityToToggle).notifier).state = true;
    }
    else{
      ref.read(globalBooleanProvider(providerIdentityToToggle).notifier).state = false;
    }
  }


  static Future<void> pickImage(BuildContext context) async{
    final imagePicker = ImagePicker();
    await imagePicker.pickImage(
      source: ImageSource.gallery
    ).then(
      (imageFile){
        if(context.mounted && imageFile != null){
          final ref = MealTripsHelperFunctions.getRef(context);
          ref.read(
            globalImageFileProvider(MealTripsOtherStrings.CONGRATS_UPLOAD_FIRST_PRODUCT).notifier
          ).state = File(imageFile.path);
        }
      }
    );
  }
}