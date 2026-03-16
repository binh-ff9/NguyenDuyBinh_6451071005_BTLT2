import 'package:flutter/material.dart';

class GalleryCard extends StatelessWidget {
  final String imageUrl;

  const GalleryCard({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final isAsset = imageUrl.startsWith('asset:');
    final path = isAsset ? imageUrl.replaceFirst('asset:', '') : imageUrl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: isAsset
          ? Image.asset(path, fit: BoxFit.cover)
          : Image.network(
              path,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[200],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
                  ),
                );
              },
            ),
    );
  }
}
