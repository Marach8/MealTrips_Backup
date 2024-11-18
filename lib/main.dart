import 'package:mealtrips_vendor_v2/global_export.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  const storage = FlutterSecureStorage();
  await storage.write(
    key: MealTripsOtherStrings.SHOULD_REDIRECT,
    value: MealTripsOtherStrings.TRUE,
  );
  await ScreenUtil.ensureScreenSize();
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
      enableScaleText: () => true,
      enableScaleWH: () => true,
      ensureScreenSize: true,
      builder: (_, __) => MaterialApp.router(
        scaffoldMessengerKey: scaffoldMessengerKey,
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light,
        theme: MealTripsThemeData.lightTheme,
        routerConfig: goRouter,
      ),
    );
  }
}