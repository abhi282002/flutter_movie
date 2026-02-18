import 'package:get/get.dart';
import 'package:mycard/binding/main_navigation_binding.dart';
import 'package:mycard/binding/slot_binding.dart';
import 'package:mycard/binding/welcome_binding.dart';
import 'package:mycard/middleware/Auth_middleware.dart';
import 'package:mycard/routes/app_routes.dart';
import 'package:mycard/views/main_navigation_view.dart';
import 'package:mycard/views/movie_welcome.dart';
import 'package:mycard/views/sign_in_screen.dart';
import 'package:mycard/views/sign_up_screen.dart';

class AppPages {
  static final pages = [
    //Splash Screen
    GetPage(
      name: AppRoutes.WELCOME,
      page: () => MovieWelcome(),
      binding: WelcomeBinding(),
    ),
    // Main Navigation
    GetPage(
      name: AppRoutes.MAIN,
      page: () => MainNavigationView(),
      binding: MainNavigationBinding(),
      middlewares: [AuthMiddleware()],
    ),

    // GetPage(
    //   name: AppRoutes.SLOTS,
    //   page: () => SlotDetailsView(),
    //   transition: Transition.fadeIn,
    // ),
    GetPage(
      name: AppRoutes.SIGN_IN,
      page: () => SignInScreen(),
      
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.SIGN_UP,
      page: () => SignUpScreen(),
      transition: Transition.fadeIn,
    ),
    // // Individual Pages
    // GetPage(
    //   name: AppRoutes.HOME,
    //   page: () => MovieListPage(),
    //   binding: MoviePageBinding(),
    // ),

    // GetPage(
    //   name: AppRoutes.SEARCH,
    //   page: () => SearchView(),
    //   binding: SearchBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.BOOKINGS,
    //   page: () => BookingsView(),
    //   binding: BookingsBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.PROFILE,
    //   page: () => ProfileView(),
    //   binding: ProfileBinding(),
    // ),
  ];
}
