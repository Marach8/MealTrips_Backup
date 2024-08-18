import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';

class MealTripsImageLoaderWidget extends StatelessWidget {
  final String imagePath;
  final String? package;
  final BoxFit boxFit;
  final double? height, width;

  const MealTripsImageLoaderWidget({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.package,
    this.boxFit = BoxFit.contain
  });

  @override
  Widget build(BuildContext context) {
    final imageExtension = imagePath.split(MealTripsOtherStrings.dot).last;

    if(
      imageExtension == MealTripsOtherStrings.jpg || 
      imageExtension == MealTripsOtherStrings.png ||
      imageExtension == MealTripsOtherStrings.jpeg
    ){
      return Image.asset(
        imagePath,
        fit: boxFit,
        height: height?.h,
        width: width?.w,
        package: package,
      );
    }

    else if(imageExtension == MealTripsOtherStrings.aileron){
      return SvgPicture.asset(
        imagePath, 
        fit: boxFit,
        height: height?.h,
        width: width?.w,
        package: package,
      );
    }
    //This should never happen
    else{
      return const SizedBox.shrink();
    }
  }
}