import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class GearImageService {
  // Массив из 7 URL-адресов изображений туристического снаряжения
  static final List<String> gearImageUrls = [
    'https://cdn1.ozone.ru/s3/multimedia-1-a/7220482606.jpg', // Палатка
    'https://grif-sport.by/image/data/product-12705/992_KH.jpeg', // Рюкзак
    'https://avatars.mds.yandex.net/i?id=2863fc9eaf12da5702121cfef0c106b6_l-4688861-images-thumbs&n=13', // Газовая горелка
    'https://cdn1.ozone.ru/s3/multimedia-1/c600/6495242461.jpg', // Фонарь
    'https://www.huntworld.ru/upload/iblock/e0a/513d971c_853a_4be0_ac86_cef0f220e49b_002.jpeg', // Коврик
  ];

  // Метод для получения случайного изображения снаряжения
  static String getRandomGearImage() {
    final random = Random();
    return gearImageUrls[random.nextInt(gearImageUrls.length)];
  }

  // Метод для получения конкретного изображения по индексу
  static String getGearImageByIndex(int index) {
    return gearImageUrls[index % gearImageUrls.length];
  }

  // Виджет для отображения кешированного изображения снаряжения
  static Widget buildCachedGearImage(String imageUrl, {double? height, double? width}) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      height: height,
      width: width,
      fit: BoxFit.cover,
      progressIndicatorBuilder: (context, url, downloadProgress) =>
          Center(
            child: CircularProgressIndicator(value: downloadProgress.progress),
          ),
      errorWidget: (context, url, error) => Icon(Icons.error),
    );
  }
}