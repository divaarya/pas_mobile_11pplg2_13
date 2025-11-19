import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/tv_model.dart';

class HomeController extends GetxController {
  RxBool isLoading = false.obs;
  RxList<TvModel> tvList = <TvModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTVShows();
  }

  Future<void> fetchTVShows() async {
    isLoading(true);

    final res = await http.get(
      Uri.parse("https://api.tvmaze.com/shows"),
    );

    isLoading(false);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      tvList.value =
          List<TvModel>.from(data.map((e) => TvModel.fromJson(e))).toList();
    } else {
      Get.snackbar("Error", "Gagal memuat TV Shows");
    }
  }
}
