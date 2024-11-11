import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationsScreen extends StatelessWidget {
  const MealTripsNotificationsScreen({super.key});

  @override
  Widget build(context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    final notif = ref.read(homeDetailsProvider.notifier).getNotifications;
    final sortedNotifs = MealTripsHelperFunctions.sortItemsAccording2Date(notif?.data?.notifications);

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(
          titleText: MealTripsOtherStrings.NOTIFICATIONS,
          centerTitle: true,
          actions: [Icon(Icons.more_vert_sharp)],
        ),

        body: SingleChildScrollView(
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
                        return MealTripsCustomContainer(
                          onTap: (){},
                          color: MealTripsColors.uploadProductBgColor.withOpacity(0.3),
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(8),
                          radius: 5,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const MealTripsImageLoaderWidget(
                                imagePath: MealTripsImageStrings.VENDOR_ELIPSE,
                                height: 20, width: 20,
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
                                    Text(
                                      time,
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ), 
                            ],
                          ),
                        );
                        // return ListTile(
                        //   onTap: (){},
                        //   contentPadding: EdgeInsets.zero,
                        //   leading: const MealTripsImageLoaderWidget(
                        //     imagePath: MealTripsImageStrings.VENDOR_ELIPSE,
                        //     height: 20, width: 20,
                        //   ),
                        //   tileColor: MealTripsColors.darkGreenBgColor.withOpacity(0.05),
                        //   title: Text(
                        //     item.title ?? '',
                        //     style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        //       fontSize: MealTripsFontSizes.size14
                        //     ),
                        //   ),
                        //   //isThreeLine: true,
                        //   subtitle: Column(
                        //     children: [
                        //       Text(
                        //         item.body ?? '',
                        //         style: Theme.of(context).textTheme.bodySmall,
                        //       ),
                        //     ],
                        //   ),
                        // );
                      }
                    )
                  ]
                );
              }
            ).toList()
          ),
        ),
      ),
    );
  }
}
