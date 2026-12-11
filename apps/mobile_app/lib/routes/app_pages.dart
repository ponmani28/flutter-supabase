import 'package:get/get.dart';

import '../home/binding/home_binding.dart';
import '../home/screen/home_screen.dart';
import '../login/binding/login_binding.dart';
import '../login/screen/login_screen.dart';
import '../notes/binding/notes_binding.dart';
import '../notes/screen/notes_screen.dart';
import '../profile/binding/profile_binding.dart';
import '../profile/screen/profile_screen.dart';
import '../signup/binding/signup_binding.dart';
import '../signup/screen/signup_screen.dart';
import '../splash/binding/splash_binding.dart';
import '../splash/screen/splash_screen.dart';
import '../health_check/binding/health_check_binding.dart';
import '../health_check/view/health_check_view.dart';
import 'app_routes.dart';

class AppPages {
  static const String initial = Routes.splash;

  static final List<GetPage> routes = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.healthCheck,
      page: () => const HealthCheckView(),
      binding: HealthCheckBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.signup,
      page: () => const SignupScreen(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.notes,
      page: () => const NotesScreen(),
      binding: NotesBinding(),
    ),
    GetPage(
      name: Routes.profile,
      page: () => const ProfileScreen(),
      binding: ProfileBinding(),
    ),
  ];
}
