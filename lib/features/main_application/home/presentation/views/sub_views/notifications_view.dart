import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationsScreen extends StatelessWidget {
  const MealTripsNotificationsScreen({super.key});

  @override
  Widget build(context) {
    const showPopUpId = '${MealTripsOtherStrings.NOTIFICATIONS} ';
    const refereshNotifId = ' ${MealTripsOtherStrings.NOTIFICATIONS} ';

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: MealTripsAppBarWithBackArrow(
          title: Consumer(
            builder: (_, ref, __) {
              final isLoading = ref.watch(homeDetailsProvider) is AsyncLoading;

              return MealTripsTwoWidgetsScalingAnimatedSwitcher(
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
              );
            }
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
            Consumer(
              builder: (_, ref, __) {                
                final showIcon = ref.watch(globalBooleanProvider(showPopUpId)) ?? false;
                return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                  condition: showIcon,
                  firstChild: const SizedBox.shrink(),
                  secondChild: const MealTripsNotificationDropDownWidget()
                );
              }
            )
          ],
        ),
      
        body: Consumer(
          builder: (_, ref, __) {
            int index = 0;
            final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.NOTIFICATIONS)) ?? false;
            final notif = ref.read(homeDetailsProvider.notifier).getNotifications;
            ref.watch(globalBooleanProvider(refereshNotifId));
        
            final sortedNotifs = MealTripsHelperFunctions.sortItemsAccording2Date(notif?.data?.notifications);

            if(isLoading){index = 1;}
            else if((notif?.data?.notifications ?? []).isEmpty){index = 2;}
            else{index = 3;}

            //controls showing or hiding the pop up at the top right
            Future.delayed(
              const Duration(milliseconds: 100),
              (){
                if(index == 3){
                  MealTripsHelperFunctions.setAProvider(
                    provider: globalBooleanProvider(showPopUpId),
                    widgetRef: ref, value: true
                  );
                }
                else{
                  ref.invalidate(globalBooleanProvider(showPopUpId));
                }
              }
            );
            
            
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
        
        
            return MealTripsMultipleWidgetsAnimatedSwitcher(
              child: index == 1 ? Center(
                key: const ValueKey(1),
                child: MealTripsLoadingIndicatorWidget(
                  color: MealTripsColors.brandPurple,
                )
              )
                : index == 2 ? MealTripsEmptyStateWidget(
                key: const ValueKey(2),
                title: MealTripsOtherStrings.NTHG_HERE,
                subtitle: MealTripsOtherStrings.NO_NTFCTNS,
                onTap: () async{
                  final response = await ref.read(homeDetailsProvider.notifier).fetchNotifications();
                  if(!response.isSuccessful!){
                    showSuccessOrFailureNotification(response: response);
                  }
                },
              ) : SingleChildScrollView(
                key: const ValueKey(3),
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
                              bool isRead = item.readAt != null;
                              final isReadStatusIdentity = '${entry.value.indexOf(item)} ${item.id} ${item.createdAt}';
            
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
              
                              return Consumer(
                                builder: (_, ref, __) {
                                  ref.watch(globalBooleanProvider(isReadStatusIdentity));
                                  return MealTripsCustomContainer(
                                    onTap: () async{
                                      //When we tap on the listtile, We check if we are in selection mode
                                      final selectMsgs = ref.read(globalBooleanProvider(MealTripsOtherStrings.SELECT_MSGS));
                                      if(selectMsgs ?? false){
                                        MealTripsHelperFunctions.toggleABooleanProvider(
                                          provider: globalBooleanProvider(item.id ?? ''),
                                          widgetRef: ref,
                                        );
                                      }
                                  
                                      //if we are not in selection mode, we view fully
                                      else{                                        
                                        context.pushNamed(
                                          MealTripsRoutes.FULL_NOTIFICATION,
                                          extra: item
                                        );
                                        isRead = true;
                                        MealTripsHelperFunctions.toggleABooleanProvider(
                                          provider: globalBooleanProvider(isReadStatusIdentity),
                                          widgetRef: ref
                                        );
                                        ref.read(homeDetailsProvider.notifier).markSelectedNotifsAsRead([item.id ?? '']);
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
                                                item.body ?? '', maxLines: 2,
                                                style: Theme.of(context).textTheme.bodySmall,
                                              ),
                                              Gap(10.h),
                                              Text(
                                                time,
                                                style: Theme.of(context).textTheme.bodySmall
                                              ),
                                            ],
                                          ),
                                        ), 
                                      ],
                                    ),
                                  );
                                }
                              );
                            }
                          )
                        ]
                      );
                    }
                  ).toList()
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}
