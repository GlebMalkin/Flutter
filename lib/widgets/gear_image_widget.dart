import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class GearImageWidget extends StatelessWidget {
  final String imageUrl;
  final String gearName;
  final bool isRented;

  const GearImageWidget({
    super.key,
    required this.imageUrl,
    required this.gearName,
    this.isRented = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          // Кешированное изображение снаряжения
          Container(
            height: 150,
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              progressIndicatorBuilder: (context, url, downloadProgress) =>
                  Container(
                    color: Colors.grey[200],
                    child: Center(
                      child: CircularProgressIndicator(
                        value: downloadProgress.progress,
                      ),
                    ),
                  ),
              errorWidget: (context, url, error) => Container(
                color: Colors.grey[200],
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 40,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Ошибка загрузки',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    gearName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: isRented ? TextDecoration.lineThrough : null,
                      color: isRented ? Colors.grey : Colors.black,
                    ),
                  ),
                ),
                Icon(
                  isRented ? Icons.check_circle : Icons.inventory_2,
                  color: isRented ? Colors.green : Colors.blue,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}