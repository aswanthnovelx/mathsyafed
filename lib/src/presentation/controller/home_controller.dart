import 'package:delivery/src/core/constant/app_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  HomeController({int initialNavigationIndex = 0})
    : selectedNavigationIndex = initialNavigationIndex.obs;

  final TextEditingController searchController = TextEditingController();
  final RxInt selectedNavigationIndex;
  final RxString searchQuery = ''.obs;


  final List<HomeRestaurant> nearbyRestaurants = const [
    HomeRestaurant(name: 'Ocean Fresh', image: sampleShop),
    HomeRestaurant(name: 'Daily Catch', image: sampleShop3),
    HomeRestaurant(name: 'Fisherman Hub', image: sampleShop2),
    HomeRestaurant(name: 'Premium Seafood', image: sampleShop3),
  ];

  final List<HomeRestaurant> popularRestaurants = const [
    HomeRestaurant(name: 'Daily Catch', image: sampleShop3),
    HomeRestaurant(name: 'Fisherman Hub', image: sampleShop),
    HomeRestaurant(name: 'Premium Seafood', image: sampleShop2),
  ];

  void onSearchChanged(String value) => searchQuery.value = value.trim();

  void selectNavigationItem(int index) {
    selectedNavigationIndex.value = index;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

class HomeCategory {
  const HomeCategory({required this.label, required this.image});

  final String label;
  final String image;
}

class HomeRestaurant {
  const HomeRestaurant({
    required this.name,
    required this.image,
    this.distance = '0.4 KM',
    this.rating = 4.5,
  });

  final String name;
  final String image;
  final String distance;
  final double rating;
}
