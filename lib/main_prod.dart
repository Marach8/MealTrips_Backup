import 'package:easy_debounce/easy_debounce.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter_flavor/flutter_flavor.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  FlavorConfig(
    name: "production",
    variables: {
      "baseUrl": const String.fromEnvironment('PROD_BASE_URL'),
    },
  );

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  if (Platform.isAndroid || Platform.isIOS) {
    await Firebase.initializeApp();
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }
  const storage = FlutterSecureStorage();
  await storage.write(
    key: MealTripsOtherStrings.SHOULD_REDIRECT,
    value: MealTripsOtherStrings.TRUE,
  );
  await ScreenUtil.ensureScreenSize();
  runApp(const ProviderScope(child: MealTripsApp()));
}

class MealTripsApp extends ConsumerStatefulWidget {
  const MealTripsApp({super.key});

  @override
  ConsumerState<MealTripsApp> createState() => _MealTripsAppState();
}

class _MealTripsAppState extends ConsumerState<MealTripsApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
    OneSignal.initialize(MealTripsRequestUrlStrings.ONE_SIGNAL_ID);
    OneSignal.Notifications.requestPermission(true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached) {
      _updateHeartBeat(false);
    } else if (state == AppLifecycleState.resumed) {
      _updateHeartBeat(true);
    }
  }

  void _updateHeartBeat(bool isOnline) async {
    EasyDebounce.debounce(
      'heartbeart',
      const Duration(seconds: 5),
      () {
        ref.read(authRepoProvider).sendVendorisActiveSignal(isActive: isOnline);
      },
    );
  }

  @override
  Widget build(context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      useInheritedMediaQuery: true,
      splitScreenMode: true,
      enableScaleWH: () => true,
      ensureScreenSize: true,
      builder: (_, __) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: const TextScaler.linear(0.83),
        ),
        child: MaterialApp.router(
          scrollBehavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {
              PointerDeviceKind.mouse,
              PointerDeviceKind.touch,
            },
          ),
          scaffoldMessengerKey: scaffoldMessengerKey,
          debugShowCheckedModeBanner: false,
          themeMode: ThemeMode.light,
          theme: MealTripsThemeData.lightTheme,
          routerConfig: goRouter,
        ),
      ),
    );
  }
}
