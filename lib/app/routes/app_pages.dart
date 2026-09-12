import 'package:get/get.dart';

import '../modules/menu/history_activity/bindings/history_activity_binding.dart';
import '../modules/menu/history_activity/views/history_activity_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/user_management/bindings/user_management_binding.dart';
import '../modules/user_management/views/user_management_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home_menu/bindings/home_menu_binding.dart';
import '../modules/home_menu/views/home_menu_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/menu/add_product/bindings/add_product_binding.dart';
import '../modules/menu/add_product/views/add_product_view.dart';
import '../modules/menu/dashboard/bindings/dashboard_binding.dart';
import '../modules/menu/dashboard/views/dashboard_view.dart';
import '../modules/menu/dashboard_detail/bindings/dashboard_detail_binding.dart';
import '../modules/menu/dashboard_detail/views/dashboard_detail_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.HOME_MENU,
      page: () => const HomeMenuView(),
      binding: HomeMenuBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_DETAIL,
      page: () => const DashboardDetailView(),
      binding: DashboardDetailBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT,
      page: () => const AddProductView(),
      binding: AddProductBinding(),
    ),
    GetPage(
      name: _Paths.HISTORY_ACTIVITY,
      page: () => const HistoryActivityView(),
      binding: HistoryActivityBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.USER_MANAGEMENT,
      page: () => const UserManagementView(),
      binding: UserManagementBinding(),
    ),
  ];
}
