import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/bookmark_controller.dart';
import '../../widgets/tv_card.dart';

class BookmarkPage extends StatelessWidget {
  final bookmarkC = Get.find<BookmarkController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, backgroundColor: Colors.blueAccent, title: const Text('Favorite', style: TextStyle(color: Colors.white))),
      body: Obx(() {
        if (bookmarkC.bookmarks.isEmpty) {
          return const Center(child: Text('Belum ada favorit', style: TextStyle(color: Colors.grey)));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: bookmarkC.bookmarks.length,
          itemBuilder: (context, index) {
            final tv = bookmarkC.bookmarks[index];
            return TvCard(
              tv: tv,
              isFavorited: true,
              onFavoriteToggle: () => bookmarkC.removeBookmark(tv),
            );
          },
        );
      }),
    );
  }
}
