import 'package:flutter/material.dart';

class BookmarkButton extends StatelessWidget {
  final bool isSaved;
  final VoidCallback onPressed;

  const BookmarkButton({
    required this.isSaved,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        isSaved ? Icons.favorite : Icons.favorite_border,
        color: isSaved ? Colors.red : Colors.grey,
      ),
    );
  }
}
