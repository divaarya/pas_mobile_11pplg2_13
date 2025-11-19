import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../network/network_api.dart';
import '../models/tvshow_model.dart';

class TvShowController extends GetxController {
  var isLoading = false.obs;
  var tvShows = <TvShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTvShows();
  }

  Future<void> fetchTvShows() async {
    try {
      isLoading.value = true;
      final res = await http.get(Uri.parse(NetworkApi.TV_SHOWS));
      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        tvShows.value =
            data.map((e) => TvShowModel.fromJson(e)).toList().cast<TvShowModel>();
      } else {
        Get.snackbar('Error', 'Gagal mengambil data TV Show');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
