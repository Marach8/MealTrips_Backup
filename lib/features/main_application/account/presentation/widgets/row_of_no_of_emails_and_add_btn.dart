import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfCounterAddAndClearAllBtnsWidget extends ConsumerWidget {
  const MealTripsRowOfCounterAddAndClearAllBtnsWidget({
    super.key,
    required this.usersEmailCntrl,
  });

  final TextEditingController usersEmailCntrl;

  @override
  Widget build(context, ref) {
    final shouldEnableAddBtn = ref.watch(globalBooleanProvider(MealTripsOtherStrings.ADD)) ?? false;
    final selectedUsersOption = ref.watch(
      globalStringProvider(MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS));
    final showUsersEmailField = selectedUsersOption == MealTripsOtherStrings.INDIVIDUALS;

    final selectedEmails = ref.watch(globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL)) as List?;
    final enableClearAllBtn = (selectedEmails ?? []).isNotEmpty;

    return MealTripsAnimatedCrossFadeWidget(
      condition: showUsersEmailField,
      secondChild: const SizedBox.shrink(),
      firstChild: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MealTripsCustomContainer(
            height: 20, width: 20,
            alignment: Alignment.center,
            boxShape: BoxShape.circle,
            color: MealTripsColors.brandOrange.withOpacity(0.5),
            child: Text(
              (selectedEmails ?? []).length.toString(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: MealTripsColors.darkGreenBgColor
              ),
            ),
          ),


          const Spacer(),
          MealTripsCustomContainer(
            onTap: enableClearAllBtn ? () async{
              ref.invalidate(globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL));
              usersEmailCntrl.clear();
            } : null,
            radius: 5,
            margin: const EdgeInsets.only(top: 5),
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
            color: enableClearAllBtn ? MealTripsColors.darkGreenBgColor 
              : MealTripsColors.darkGreenBgColor.withOpacity(0.2),
            border: Border.all(color: MealTripsColors.darkGreenBgColor),
            child: Text(
              MealTripsOtherStrings.CLEAR_ALL,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: MealTripsColors.white
              ),
            ),
          ),

          const Gap(10),
          MealTripsCustomContainer(
            onTap: shouldEnableAddBtn ? () async{
              final listOfEmails = ref.read(
                globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL)) as List?;
              
              final isValidEmail = Validator().validateField(
                textString: usersEmailCntrl.text.trim(),
                specialEmailCheck: true
              );
          
              if(isValidEmail != null){
                await showSuccessOrFailureNotification(
                  context: context,
                  response: GenericResponseModel(
                    isSuccessful: false,
                    responseMessage: MealTripsOtherStrings.INVALID_EMAIL
                  )
                );
              }
              else{
                MealTripsHelperFunctions.setAProvider(
                  provider: globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL),
                  value: List<String>.from(listOfEmails ?? [])..add(usersEmailCntrl.text.trim()),
                  widgetRef: ref
                );
                usersEmailCntrl.clear();
                await showSuccessOrFailureNotification(
                  context: context,
                  response: GenericResponseModel(
                    isSuccessful: true,
                    responseMessage: MealTripsOtherStrings.EMAIL_ADDED
                  )
                );
              }
            } : null,
            radius: 5,
            margin: const EdgeInsets.only(top: 5),
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
            color: shouldEnableAddBtn ? MealTripsColors.darkGreenBgColor 
              : MealTripsColors.darkGreenBgColor.withOpacity(0.2),
            border: Border.all(color: MealTripsColors.darkGreenBgColor),
            child: Text(
              MealTripsOtherStrings.ADD,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: MealTripsColors.white
              ),
            ),
          ),
        ],
      )
    );
  }
}
