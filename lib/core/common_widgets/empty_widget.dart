import 'package:flutter/material.dart';

class MyEmptyWidget extends StatelessWidget {
  final String title;
  final String message;
  final String? imgPath;
  final bool disableScroll;

  const MyEmptyWidget({
    super.key,
    required this.title,
    required this.message,
    this.imgPath,
    this.disableScroll = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imgPath != null && imgPath!.isNotEmpty) ...[
              // Draw icon placeholder or image placeholder
              const Icon(Icons.notifications_none, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
            ],
            if (title.isNotEmpty) ...[
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
