import 'package:go_router/go_router.dart';
import '../../features/authentication/presentation/screen/device_register_screen.dart';
import '../../features/authentication/presentation/screen/home_screen.dart';
import '../../features/authentication/presentation/screen/login_screen.dart';
import '../../features/authentication/presentation/screen/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/device-register',
      name: 'deviceRegister',
      builder: (context, state) {
        final bool newDeviceRequest = state.extra != null && state.extra is bool
            ? state.extra as bool
            : false;
        return DeviceRegisterScreen(newDeviceRequest: newDeviceRequest);
      },
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return LoginScreen(
          deviceId: extra?['deviceId'] ?? '',
          userCode: extra?['userCode'] ?? '',
          password: extra?['password'] ?? '',
        );
      },
    ),
    GoRoute(
      path: '/otp-screen',
      name: 'otpScreen',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return LoginScreen(
          deviceId: extra?['deviceId'] ?? '',
          userCode: extra?['userCode'] ?? '',
        );
      },
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);


///extension GoRouterNavigation on BuildContext {
//   void navigateToHome() => goNamed('home');
//   void navigateToLogin({required String deviceId, required String userCode}) =>
//       goNamed('login', extra: {'deviceId': deviceId, 'userCode': userCode});
//   void navigateToDeviceRegister({bool newDeviceRequest = false}) =>
//       goNamed('deviceRegister', extra: newDeviceRequest);
// }


///context.navigateToHome();
// context.navigateToLogin(deviceId: id, userCode: code);