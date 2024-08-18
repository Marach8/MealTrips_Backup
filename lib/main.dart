import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/app_theme.dart';
import 'core/config/routes/routes.dart';

void main() {
  runApp(const ProviderScope(child: MealTripsApp()));
}

class MealTripsApp extends StatelessWidget {
  const MealTripsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light,
        theme: MealTripsThemeData.lightTheme,
        routerConfig: goRouter,
      ),
    );
  }
}