import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMultipleTextsRichText extends StatelessWidget {
  final Map<String, TextStyle> items;
  final TextAlign? textAlign;
  const MealTripsMultipleTextsRichText({
    super.key,
    required this.items,
    this.textAlign
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      textAlign: textAlign,
      maxLines: 5,
      TextSpan(
        children: items.entries.map(
          (item) => TextSpan(
            text: item.key,
            style: item.value
          )
        ).toList()
      )
    );
  }
}