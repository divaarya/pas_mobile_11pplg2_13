import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/tvshow_controller.dart';
import '../../controllers/bookmark_controller.dart';
import '../../widgets/tv_card.dart';
import '../../models/tvshow_model.dart';

class HomePage extends StatelessWidget {
  final tvC = Get.find<TvShowController>();
  final bookmarkC = Get.find<BookmarkController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(centerTitle: true, backgroundColor: Colors.blueAccent, title: const Text('TV Shows', style: TextStyle(color: Colors.white))),
      body: Obx(() {
        if (tvC.isLoading.value) return const Center(child: CircularProgressIndicator());

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: tvC.tvShows.length,
          itemBuilder: (context, index) {
            TvShowModel tv = tvC.tvShows[index];
            return TvCard(
              tv: tv,
              isFavorited: bookmarkC.isBookmarked(tv.id),
              onFavoriteToggle: () {
                if (bookmarkC.isBookmarked(tv.id)) {
                  bookmarkC.removeBookmark(tv);
                } else {
                  bookmarkC.addBookmark(tv);
                }
              },
            );
          },
        );
      }),
    );
  }
}
