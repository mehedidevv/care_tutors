import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/appController.dart';

class AppImageViewWidget extends GetView<AppController> {
  const AppImageViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      /// Loading State
      if (controller.isLoading.value) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Color(0xFF4A90D9)),
              SizedBox(height: 16),
              Text(
                'Fetching from NASA...',
                style: TextStyle(color: Color(0xFF8AACCC), fontSize: 13),
              ),
            ],
          ),
        );
      }

      /// Error Handle
      if (controller.errorMessage.isNotEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline_rounded,
                    color: Color(0xFFE05C5C), size: 40),
                const SizedBox(height: 12),
                Text(
                  controller.errorMessage.value,
                  style: const TextStyle(
                    color: Color(0xFFE05C5C),
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }

      /// Placeholder Image
      if (controller.apod.value == null) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.image_search_rounded,
                color: Color(0xFF2A4060),
                size: 64,
              ),
              SizedBox(height: 16),
              Text(
                'Pick a date and tap\n"Fetch Picture"',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF3A5070), fontSize: 15),
              ),
            ],
          ),
        );
      }

      /// Image Loaded
      final appData = controller.apod.value!;

      return Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            appData.imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              final value = loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                  loadingProgress.expectedTotalBytes!
                  : null;
              return Center(
                child: CircularProgressIndicator(
                  value: value,
                  color: const Color(0xFF4A90D9),
                ),
              );
            },
            errorBuilder: (_, __, ___) => const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.broken_image_rounded,
                      color: Color(0xFF3A5070), size: 48),
                  SizedBox(height: 8),
                  Text(
                    'Image failed to load',
                    style: TextStyle(color: Color(0xFF3A5070), fontSize: 13),
                  ),
                ],
              ),
            ),
          ),

          /// Bottom gradient overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 80,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xFF111E2D), Colors.transparent],
                ),
              ),
            ),
          ),


        ],
      );
    });
  }
}