import 'package:get/get.dart';

import '../modules/entry/bindings/entry_binding.dart';
import '../modules/entry/views/entry_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.entry;

  static final routes = [
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.entry,
      page: () => const EntryView(),
      binding: EntryBinding(),
    ),
  ];
}
