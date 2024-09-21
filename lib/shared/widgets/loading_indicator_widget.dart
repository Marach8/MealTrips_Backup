import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsLoadingIndicatorWidget extends StatefulWidget {
  final Color? color;
  final double? strokeWidth, size;
  const MealTripsLoadingIndicatorWidget({
    super.key,
    this.color,
    this.size,
    this.strokeWidth
  });
  @override
  MealTripsLoadingIndicatorWidgetState createState() => MealTripsLoadingIndicatorWidgetState();
}

class MealTripsLoadingIndicatorWidgetState extends State<MealTripsLoadingIndicatorWidget> 
with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      height: widget.size ?? 25, width: widget.size ?? 25,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CircularProgressIndicator(
            strokeWidth: widget.strokeWidth ?? 3,
            strokeCap: StrokeCap.round,
            backgroundColor: MealTripsColors.transparent,
            valueColor: _controller.drive(
              ColorTween(
                begin: widget.color ?? MealTripsColors.white,
                end: widget.color ?? MealTripsColors.white
              )
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}