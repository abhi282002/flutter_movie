import 'package:get/get.dart';
import 'package:mycard/services/Api_service.dart';
import 'package:mycard/storage/storage_services.dart';
import 'package:mycard/views/booking_history_view.dart';
import 'package:mycard/views/favorite_movie_view.dart';
import 'package:mycard/views/movie_list_page.dart';
import 'package:mycard/views/user_profile_view.dart';

class MovieNavController extends GetxController {
  final _storage = StorageService();
  final _api_service = ApiService();

  var selectedIndex = 0.obs;

  final pages = [
    MovieListPage(),
    BookingHistoryPage(),
    FavoriteMovieView(),
    ProfileView(),
  ];

  @override
  void onInit() {
    super.onInit();
    getUserProfile();
  }

  Future<void> getUserProfile() async {
    final res = await _api_service.getUserProfile();
    print('res: $res.');
    await _storage.updateUser(res);
  }

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
