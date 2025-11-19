import 'package:flutter/material.dart';
import '../models/tvshow_model.dart';

class TvCard extends StatelessWidget {
  final TvShowModel tv;
  final bool isFavorited;
  final VoidCallback onFavoriteToggle;

  const TvCard({Key? key, required this.tv, required this.isFavorited, required this.onFavoriteToggle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,3))]),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
            child: tv.image.isNotEmpty
                ? Image.network(tv.image, width: 110, height: 110, fit: BoxFit.cover)
                : Container(width: 110, height: 110, color: Colors.grey[200], child: Icon(Icons.broken_image)),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tv.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(tv.summary.replaceAll(RegExp(r'<[^>]*>'), ''), maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey[700])),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: Icon(isFavorited ? Icons.favorite : Icons.favorite_border, color: isFavorited ? Colors.red : Colors.grey),
                    onPressed: onFavoriteToggle,
                  ),
                )
              ]),
            ),
          )
        ],
      ),
    );
  }
}
