import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../../widgets/container_for_rendering_other_widgets.dart';
import '../../widgets/image_loader_widget.dart';
import '../constants/colors.dart';
import '../constants/strings/image_strings.dart';
import '../helpers/helper_functions/helper_functions.dart';

void showMaterialBannerNotification({
  required BuildContext context,
  required bool isFailure,
  required String content
}) => ScaffoldMessenger.of(context).showMaterialBanner(
  MaterialBanner(
    backgroundColor: MealTripsColors.white,
    elevation: 0,
    onVisible: () async => await Future.delayed(const Duration(seconds: 5)).then(
      (_) => MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context)
    ),
    dividerColor: MealTripsColors.white,
    content: MealTripsCustomContainer(
      color: isFailure ? MealTripsColors.materialBannerFailureBgColor 
        : MealTripsColors.materialBannerSuccessBgColor,
      child: Row(
        children: [
          MealTripsCustomContainer(
            height: 72.h, width: 5,
            color: isFailure ? MealTripsColors.redColor : MealTripsColors.greenColor,
            child: const SizedBox.shrink(),
          ),
          const Gap(10),
          MealTripsImageLoaderWidget(
            imagePath: isFailure ? MealTripsImageStrings.warningIcon
              : MealTripsImageStrings.successIcon,
          ),
          const Gap(10),
          Text(
            maxLines: 10,
            content,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MealTripsColors.black
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context),
            child: const Icon(Icons.close, size: 20,),
          ),
          const Gap(10)
        ],
      ),
    ),
    actions: const [SizedBox.shrink()]
  )
);