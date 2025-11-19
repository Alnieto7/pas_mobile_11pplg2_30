import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_30/database/APIService.dart';
import 'package:pas_mobile_11pplg2_30/database/db_helper.dart';
import 'package:pas_mobile_11pplg2_30/model/movie_model.dart';

class MovieController extends GetxController {
  var isLoading = false.obs;
  var movie = <MovieModel>[].obs;
  final DBHelper _dbHelper = DBHelper();

  @override
  void onInit() {
    super.onInit();
    fetchMovies();
  }

  void fetchMovies() async {
    try {
      isLoading.value = true;
      final moviesFromApi = await ApiService.getMovie();
      final bookmarkedMovies = await _dbHelper.getBookmarks();

      for (var movieItem in moviesFromApi) {
        final isBookmarked = bookmarkedMovies.any(
          (bookmark) => bookmark['product_id'] == movieItem.id,
        );
        movieItem.isFavorite = isBookmarked;
      }

      movie.value = moviesFromApi;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void toggleFavorite(int productId) async {
    int index = movie.indexWhere((p) => p.id == productId);
    if (index != -1) {
      final movieItem = movie[index];
      movieItem.isFavorite = !movieItem.isFavorite;

      if (movieItem.isFavorite) {
        await _dbHelper.insertBookmark({
          "id": movieItem.id,
          "name": movieItem.name,
          "image": {"medium": movieItem.image.medium},
          "rating": {"average": movieItem.rating.average},
        });
      } else {
        await _dbHelper.deleteBookmarkByProductId(productId);
      }

      movie.refresh();
      // Perbarui juga daftar favorit secara reaktif
      update();
    }
  }

  List<MovieModel> get favoriteProducts =>
      movie.where((p) => p.isFavorite).toList();
}
