import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsScalingAnimationWidget extends StatefulWidget {
  final Widget? child;
  final double? begin, end;
  final int? duration;
  const MealTripsScalingAnimationWidget({
    super.key, this.child,
    this.begin, this.end,
    this.duration
  });

  @override
  State<MealTripsScalingAnimationWidget> createState() => _SizeAnimationState();
}

class _SizeAnimationState extends State<MealTripsScalingAnimationWidget> with 
SingleTickerProviderStateMixin{

  late AnimationController sizeController;
  late Animation<double> sizeAnimationA;

  @override 
  void initState(){
    super.initState();
    sizeController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.duration ?? 500), 
      reverseDuration: Duration(milliseconds: widget.duration ?? 500), 
    )..repeat(reverse: true);

    sizeAnimationA = Tween<double> (
      begin: widget.begin ?? 0, end: widget.end ?? 90
    ).animate(
      CurvedAnimation(
        parent: sizeController,
        curve: Curves.linear
      )
    );
  }

  @override 
  void dispose(){
    sizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    return SizedBox(
      height: widget.end ?? 0,
      width: widget.end ?? 0,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: sizeAnimationA,
            builder: (_, __) => Container(
              alignment: Alignment.center,
              height: sizeAnimationA.value,
              width: sizeAnimationA.value,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(sizeAnimationA.value)
              ),
              child: widget.child ?? const SizedBox.shrink()
            ),
          ),
        ],
      ),
    );
  }
}