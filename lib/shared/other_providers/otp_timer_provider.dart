
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/shared/global_providers.dart';
import '../utils/constants/strings/other_strings.dart';

final otpExpirationTimerProvider = StreamProvider.autoDispose(
  (ref){
    const duration = Duration(seconds: 3600);
    return Stream.periodic(
      const Duration(seconds: 1), 
      (value){
        if(value == duration.inSeconds){
          ref.read(globalBooleanProvider(MealTripsOtherStrings.RESEND_CODE).notifier).state = true;
        }
        return duration.inSeconds - value;
      }
    )
    .takeWhile((remainingSeconds) => remainingSeconds >= 0);
  }
);