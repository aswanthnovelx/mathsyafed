import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantDetailsController extends GetxController {
  late final HomeRestaurant restaurant;

  final List<FoodCategoryItem> categories = const [
    FoodCategoryItem('Fresh Fish', seafish, Color(0xFFFFF7F4)),
    FoodCategoryItem('Fresh Prawns & Shellfish', prawns, Color(0xFFF1FAFF)),
    FoodCategoryItem('Ready to Cook', fishCurry, Color(0xFFFFFAE9)),
    FoodCategoryItem('Ready to Eat', fishCurry, Color(0xFFFFF3F2)),
    FoodCategoryItem('Fish Pickles', fishPickle, Color(0xFFF0FFF9)),
    FoodCategoryItem('Dried Fish', shell, Color(0xFFFFFAE9)),
    FoodCategoryItem('Masalas & Spice Mixes', fishCurry, Color(0xFFF1FAFF)),
    FoodCategoryItem('Aquaculture & Farm Products', exotic, Color(0xFFFFF1F8)),
  ];

  final List<PopularDish> popularDishes = const [
    PopularDish('അയല (Indian Mackerel)', seafish, 475, 4.8),
    PopularDish('മത്തി (Oil Sardine)', sampleFish, 375, 4.5),
    PopularDish('നെയ്മീൻ (Seer fish) Whole', sampleFish1, 1635, 4.9),
  ];

  @override
  void onInit() {
    super.onInit();
    restaurant = Get.arguments is HomeRestaurant
        ? Get.arguments as HomeRestaurant
        : const HomeRestaurant(name: 'Hot Bowl', image: sampleShop);
  }
}

class FoodCategoryItem {
  const FoodCategoryItem(this.name, this.image, this.backgroundColor);

  final String name;
  final String image;
  final Color backgroundColor;
}

class PopularDish {
  const PopularDish(this.name, this.image, this.price, this.rating);

  final String name;
  final String image;
  final int price;
  final double rating;
}
