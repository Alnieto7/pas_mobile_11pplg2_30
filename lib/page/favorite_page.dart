import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_30/component/custom_card.dart';
import 'package:pas_mobile_11pplg2_30/controller/movie_controller.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});

  final MovieController controller = Get.find<MovieController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        final favoriteList = controller.favoriteProducts;

        if (favoriteList.isEmpty) {
          return const Center(
            child: Text(
              "Belum ada item favorit",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: favoriteList.length,
          itemBuilder: (context, index) {
            final item = favoriteList[index];

            return Dismissible(
              key: Key(item.id.toString()),
              direction:
                  DismissDirection.endToStart, // Geser dari kanan ke kiri
              onDismissed: (direction) {
                // Hapus item dari favorit
                controller.toggleFavorite(item.id);

                // Tampilkan notifikasi bahwa item telah dihapus
                Get.snackbar(
                  'Dihapus',
                  '"${item.name}" telah dihapus dari favorit.',
                  snackPosition: SnackPosition.BOTTOM,
                  margin: const EdgeInsets.all(16),
                  duration: const Duration(seconds: 2),
                );
              },
              background: Container(
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.centerRight,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Hapus',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(CupertinoIcons.delete, color: Colors.white),
                  ],
                ),
              ),
              child: CustomCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Image.network(
                      item.image.medium,
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Rating: ${item.rating.average ?? 'N/A'}",
                            style: TextStyle(
                              color: Colors.green[700],
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
