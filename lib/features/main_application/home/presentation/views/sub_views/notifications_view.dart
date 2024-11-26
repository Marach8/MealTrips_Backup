import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationsScreen extends ConsumerWidget {
  const MealTripsNotificationsScreen({super.key});

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(homeDetailsProvider) is AsyncLoading;
    final notif = ref.read(homeDetailsProvider.notifier).getNotifications;
    final noNotifications = (notif?.data?.notifications ?? []).isEmpty;

    final sortedNotifs = MealTripsHelperFunctions.sortItemsAccording2Date(notif?.data?.notifications);

    //Listen to know the choice of the vendor via the popup and executes accordingly
    ref.listen(
      globalStringProvider(MealTripsOtherStrings.NOTIFICATIONS),
      (_, next) async{
        if(next == MealTripsOtherStrings.CLEAR_MSGS){
          final dropDownResult = await showCustomDialog(
            context: context,
            title: MealTripsOtherStrings.CLEAR_ALL,
            subtitle: MealTripsOtherStrings.CLEAR_ALL_DESC
          );
          ref.invalidate(globalStringProvider(MealTripsOtherStrings.NOTIFICATIONS));
          if(dropDownResult ?? false){
            final response = await ref.read(homeDetailsProvider.notifier).deleteAllNotificationMsgs();
            if(!response.isSuccessful!){
              showSuccessOrFailureNotification(response: response);
            }
          }
        }

        else if(next == MealTripsOtherStrings.MARK_ALL_AS_READ){
          final response = await ref.read(homeDetailsProvider.notifier).markAllNotificationMsgsAsRead();
          if(!response.isSuccessful!){
            showSuccessOrFailureNotification(response: response);
          }
        }
      }
    );


    //Listens and deactivates selected messages when "select messages" is 
    //unchecked on the popup. Also resets the list holding selected messages IDs
    ref.listen(
      globalBooleanProvider(MealTripsOtherStrings.SELECT_MSGS),
      (_, next){
        if(next != null && !next){
          for(NotificationItem notifItem in (notif?.data?.notifications ?? [])){
            ref.invalidate(globalBooleanProvider(notifItem.id ?? ''));
          }
          ref.invalidate(globalObjectProvider(MealTripsOtherStrings.SELECT_MSGS));
        }
      }
    );

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: MealTripsAppBarWithBackArrow(
            title: MealTripsTwoWidgetsScalingAnimatedSwitcher(
              condition: isLoading,
              secondChild: MealTripsLoadingIndicatorWidget(
                color: MealTripsColors.vendorSideBgColor,
                size: 20, strokeWidth: 2,
              ),
              firstChild: Text(
                MealTripsOtherStrings.NOTIFICATIONS,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: MealTripsFontWeights.bold
                ),
              ),
            ),
            centerTitle: true,
            actions: [
              Consumer(
                builder: (_, ref, __){
                  final listOfSelectedIds = ref.watch(globalObjectProvider(MealTripsOtherStrings.SELECT_MSGS)) as List?;
                  return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                    condition: (listOfSelectedIds ?? []).isNotEmpty,
                    firstChild: const SizedBox.shrink(),
                    secondChild: GestureDetector(
                      onTap: () async{
                        final dropDownResult = await showCustomDialog(
                          context: context,
                          title: MealTripsOtherStrings.DELETE,
                          subtitle: MealTripsOtherStrings.CONFIRM_DELETE
                        );
                        ref.invalidate(globalStringProvider(MealTripsOtherStrings.NOTIFICATIONS));
                        if(dropDownResult ?? false){
                          final response = await ref.read(homeDetailsProvider.notifier).deleteSelectedNotifs();
                          if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
                          }
                          else{
                            ref.invalidate(globalObjectProvider(MealTripsOtherStrings.SELECT_MSGS));
                          }
                        }
                      },
                      child: Icon(Iconsax.trash, color: MealTripsColors.redColor)
                    )
                  );
                },
              ),
              noNotifications ? const SizedBox.shrink() : const MealTripsNotificationDropDownWidget()
            ],
          ),
        
          body: MealTripsTwoWidgetsScalingAnimatedSwitcher(
            condition: noNotifications,
            secondChild: const MealTripsEmptyStateWidget(
              title: MealTripsOtherStrings.NTHG_HERE,
              subtitle: MealTripsOtherStrings.NO_NTFCTNS,
            ),
            firstChild: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: sortedNotifs.entries.map(
                  (entry){
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.key,
                          style: Theme.of(context).textTheme.bodySmall
                        ),
                        Gap(15.h),
                        ...(entry.value).cast<NotificationItem>().map(
                          (item){
                            final time = MealTripsHelperFunctions.formatSendingTime(item.createdAt.toString());
                            final isRead = item.readAt != null;
                            final newText = '${entry.value.indexOf(item)} ${item.id}';

                            //Listens and adds or removes selected messages IDs to the list when a message is selected
                            //or unselected respectively
                            ref.listen(
                              globalBooleanProvider(item.id ?? ''),
                              (_, next){
                                final listOfSelectedIds = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_MSGS)) as List?;
                                if(next != null && next){
                                  MealTripsHelperFunctions.setAProvider(
                                    provider: globalObjectProvider(MealTripsOtherStrings.SELECT_MSGS),
                                    value: List.from(listOfSelectedIds ?? [])..add(item.id), widgetRef: ref
                                  );
                                }
                                else if(next != null && !next){
                                  MealTripsHelperFunctions.setAProvider(
                                    provider: globalObjectProvider(MealTripsOtherStrings.SELECT_MSGS),
                                    value: List.from(listOfSelectedIds ?? [])..remove(item.id), widgetRef: ref
                                  );
                                }
                              }
                            );
            
                            return MealTripsCustomContainer(
                              onTap: () async{
                                //When we tap on the listtile,
                                //We check if we are in selection mode
                                final selectMsgs = ref.read(globalBooleanProvider(MealTripsOtherStrings.SELECT_MSGS));
                                if(selectMsgs ?? false){
                                  MealTripsHelperFunctions.toggleABooleanProvider(
                                    provider: globalBooleanProvider(item.id ?? ''),
                                    widgetRef: ref,
                                  );
                                }

                                //if we are not in selection mode, We check if the message is already read, we view fully
                                else{
                                  if(item.readAt != null){
                                    context.pushNamed(
                                      MealTripsRoutes.FULL_NOTIFICATION,
                                      extra: item
                                    );
                                  }
                                  // if the message is unread, we signal the backend to mark it as read before viewing
                                  else{
                                    final response = await ref.read(homeDetailsProvider.notifier).markSelectedNotifsAsRead(
                                      notifMsgsIds: [item.id ?? ''],
                                      identity: newText
                                    );
                                    await Future.delayed(const Duration(milliseconds: 800));
                                    
                                    if(context.mounted && response.isSuccessful!){
                                      context.pushNamed(
                                        MealTripsRoutes.FULL_NOTIFICATION,
                                        extra: item
                                      );
                                    }
                                  }
                                }
                              },
            
                              color: isRead ? MealTripsColors.uploadProductBgColor.withOpacity(0.3) :
                                MealTripsColors.darkGreenBgColor.withOpacity(0.1),
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(8),
                              radius: 5,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Consumer(
                                    builder: (_, ref, __) {
                                      final isSelected = ref.watch(globalBooleanProvider(item.id ?? '')) ?? false;
                                      return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                                        condition: isSelected, duration: 500,
                                        secondChild: MealTripsCustomContainer(
                                          radius: 30, color: MealTripsColors.vendorSideBgColor,
                                          child: Icon(Icons.check, color: MealTripsColors.white),
                                        ),
                                        firstChild: const MealTripsImageLoaderWidget(
                                          imagePath: MealTripsImageStrings.VENDOR_ELIPSE,
                                          height: 20, width: 20,
                                        ),
                                      );
                                    }
                                  ),
                                  const Gap(5),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.title ?? '',
                                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                            fontSize: MealTripsFontSizes.size14
                                          ),
                                        ),
                                        Gap(10.h),
                                        Text(
                                          item.body ?? '', maxLines: 4,
                                          style: Theme.of(context).textTheme.bodySmall,
                                        ),
                                        Gap(10.h),
                                        Row(
                                          children: [
                                            Text(
                                              time,
                                              style: Theme.of(context).textTheme.bodySmall
                                            ),
                                            const Gap(10),
                                            Consumer(
                                              builder: (_, ref, __) {
                                                final showLoading = ref.watch(globalBooleanProvider(newText));
                                                return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                                                  condition: showLoading ?? false,
                                                  firstChild: const SizedBox.shrink(),
                                                  secondChild: MealTripsLoadingIndicatorWidget(
                                                    size: 10, strokeWidth: 1.5,
                                                    color: MealTripsColors.vendorSideBgColor,
                                                  )
                                                );
                                              }
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ), 
                                ],
                              ),
                            );
                          }
                        )
                      ]
                    );
                  }
                ).toList()
              ),
            ),
          ),
        ),
      ),
    );
  }
}
