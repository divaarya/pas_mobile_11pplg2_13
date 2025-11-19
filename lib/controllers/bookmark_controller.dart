import 'package:get/get.dart';
import '../database/db_helper.dart';
import '../models/tvshow_model.dart';

class BookmarkController extends GetxController {
  var bookmarks = <TvShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBookmarks();
  }

  Future<void> loadBookmarks() async {
    bookmarks.value = await DBHelper.instance.getBookmarks();
  }

  Future<void> addBookmark(TvShowModel tv) async {
    await DBHelper.instance.addBookmark(tv);
    await loadBookmarks();
    Get.snackbar('Saved', '${tv.name} ditambahkan ke favorit');
  }

  Future<void> removeBookmark(TvShowModel tv) async {
    await DBHelper.instance.deleteBookmark(tv.id);
    await loadBookmarks();
    Get.snackbar('Removed', '${tv.name} dihapus dari favorit');
  }

  bool isBookmarked(int id) {
    return bookmarks.any((b) => b.id == id);
  }
}
