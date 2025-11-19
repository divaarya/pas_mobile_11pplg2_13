import 'package:flutter/material.dart';
import '../../models/tvshow_model.dart';

class TvShowPage extends StatelessWidget {
  final TvShowModel tv;
  const TvShowPage({Key? key, required this.tv}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tv.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            if (tv.image.isNotEmpty)
              Image.network(tv.image, fit: BoxFit.cover),
            SizedBox(height: 12),
            Text(tv.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(tv.summary.replaceAll(RegExp(r'<[^>]*>'), ''), style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
