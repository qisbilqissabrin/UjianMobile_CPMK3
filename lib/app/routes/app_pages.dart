import 'package:get/get.dart';
import '../modules/home/home_view.dart';
import '../modules/detail_resep/detail_resep_view.dart';
import '../modules/tips_memasak/tips_memasak_view.dart';
import '../modules/tentang_chef/tentang_chef_view.dart';
import '../modules/kontak_chef/kontak_chef_view.dart';

part 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: Routes.home, page: () => const HomeView()),
    GetPage(name: Routes.detailResep, page: () => const DetailResepView()),
    GetPage(name: Routes.tipsMemasak, page: () => const TipsMemasakView()),
    GetPage(name: Routes.tentangChef, page: () => const TentangChefView()),
    GetPage(name: Routes.kontakChef, page: () => const KontakChefView()),
  ];
}
