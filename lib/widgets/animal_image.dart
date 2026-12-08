import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

/// Gambar satwa dengan placeholder saat loading / gagal dimuat.
class AnimalImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const AnimalImage({super.key, required this.url, this.width, this.height, this.fit = BoxFit.cover});

  Widget _placeholder({bool loading = false}) {
    return Container(
      width: width,
      height: height,
      color: AppColors.secondary.withValues(alpha: 0.15),
      child: Center(
        child: loading
            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
            : const Icon(Icons.pets, color: AppColors.secondary, size: 32),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (c, child, progress) => progress == null ? child : _placeholder(loading: true),
      errorBuilder: (c, e, s) => _placeholder(),
    );
  }
}
