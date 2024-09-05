import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsImageLoaderWidget extends StatelessWidget {
  final String imagePath;
  final String? package;
  final BoxFit boxFit;
  final double? height, width;
  final Color? color;

  const MealTripsImageLoaderWidget({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.package,
    this.boxFit = BoxFit.contain,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    final imageExtension = imagePath.split(MealTripsOtherStrings.DOT).last;

    if(
      imageExtension == MealTripsOtherStrings.JPG || 
      imageExtension == MealTripsOtherStrings.PNG ||
      imageExtension == MealTripsOtherStrings.JPEG
    ){
      return Image.asset(
        imagePath,
        fit: boxFit,
        height: height?.h,
        width: width?.w,
        package: package,
        color: color,
      );
    }

    else if(imageExtension == MealTripsOtherStrings.SVG){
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