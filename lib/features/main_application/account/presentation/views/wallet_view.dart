
import '../../../../../global_export.dart';

class MealTripsWalletScreen extends StatelessWidget {
  const MealTripsWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_){
        final ref = MealTripsHelperFunctions.getRef(context);
        ref.read(accountProvider.notifier).getVendorTxns();
      }
    );

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.WALLET),

        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MealTripsContainerWithVendorBalance(),
              Gap(20.h),
              Text(
                MealTripsOtherStrings.TXN_HISTORY,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size20
                ),
              ),
              Gap(20.h),

              // Consumer(
              //   builder: (_, ref, __){
              //     final tra
              //     return Column(
              //       children: [

              //       ],
              //     );
              //   }
              // )
              Text(
                'Today',
                style: Theme.of(context).textTheme.bodySmall
              ),

              MealTripsTxnHistoryListTileWidget(
                leadingIcon: Icons.u_turn_right_outlined,
                onTap: (){},
                subtitle: '10:51 AM, Bank Transfer',
                title: 'Order received',
                trailingPrice: '+N10,400',
              ),
              MealTripsTxnHistoryListTileWidget(
                leadingIcon: Icons.u_turn_right_outlined,
                onTap: (){},
                subtitle: '10:51 AM, Bank Transfer',
                title: 'Order received',
                trailingPrice: '+N10,400',
              ),
              MealTripsTxnHistoryListTileWidget(
                leadingIcon: Icons.translate,
                onTap: (){},
                subtitle: '10:51 AM, Bank Transfer',
                title: 'Order received',
                trailingPrice: '+N10,400',
              ),

              Gap(10.h),

              Text(
                '23rd June, 2024',
                style: Theme.of(context).textTheme.bodySmall
              ),

              MealTripsTxnHistoryListTileWidget(
                leadingIcon: Icons.u_turn_right_outlined,
                onTap: (){},
                subtitle: '10:51 AM, Bank Transfer',
                title: 'Order received',
                trailingPrice: '+N10,400',
              ),

              MealTripsTxnHistoryListTileWidget(
                leadingIcon: Icons.close,
                onTap: (){},
                subtitle: '10:51 AM, Bank Transfer',
                title: 'Order received',
                trailingPrice: '+N10,400',
              ),
            ],
          ),
        ),
      ),
    );
  }
}




class MealTripsTxnHistoryListTileWidget extends StatelessWidget {
  final VoidCallback onTap;
  final IconData leadingIcon;
  final String title, subtitle,
  trailingPrice;
  const MealTripsTxnHistoryListTileWidget({
    super.key,
    required this.onTap,
    required this.leadingIcon,
    required this.subtitle,
    required this.title,
    required this.trailingPrice
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        onTap: onTap,
        tileColor: MealTripsColors.transparent,
        title: Text(
          title,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: MealTripsColors.darkGreenBgColor,
            fontSize: MealTripsFontSizes.size14
          )
        ),
        subtitle: Text(
          maxLines: 2,
          subtitle,
          style: Theme.of(context).textTheme.bodySmall
        ),
        leading: Icon(leadingIcon, color: MealTripsColors.lightBlack),
        trailing: Text(
          trailingPrice,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: MealTripsColors.darkGreenBgColor,
            fontSize: MealTripsFontSizes.size14
          )
        ),
      ),
    );
  }
}