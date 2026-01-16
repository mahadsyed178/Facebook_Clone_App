import 'package:flutter/material.dart';

class VideosPicture extends StatelessWidget {
  final List<String> images;

  const VideosPicture({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: images.map((image) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _buildImage(image),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildImage(String image) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        image,
        height: 160,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}



