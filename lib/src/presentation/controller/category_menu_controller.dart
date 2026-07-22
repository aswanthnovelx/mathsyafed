import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/restaurant_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryMenuController extends GetxController {
  late final FoodCategoryItem category;

  late final List<CategoryDish> dishes;

  @override
  void onInit() {
    super.onInit();
    category = Get.arguments is FoodCategoryItem
        ? Get.arguments as FoodCategoryItem
        : const FoodCategoryItem('Indian Mackerel (Ayala)', seafish, Color(0xFFFFF7F4));

    final catName = category.name.toLowerCase();
    if (catName.contains('fresh fish')) {
      dishes = const [
        CategoryDish('Indian Mackerel (Ayala)', seafish, 475),
        CategoryDish('Oil Sardine (Mathi)', sampleFish, 375),
        CategoryDish('Pearl Spot (Karimeen)', exotic, 635),
        CategoryDish('Anchovy (Netholi)', frsh, 175),
        CategoryDish('Seer Fish Whole', sampleFish, 1635),
        CategoryDish('Seer Fish Pieces', sampleFish1, 2000),
        CategoryDish('Threadfin Bream (Kilimeen/Navara)', rohu, 445),
        CategoryDish('Skipjack Tuna (Choora)', seafish, 745),
        CategoryDish('Gerres (Prachi)', shell, 475),
      ];
    } else if (catName.contains('shellfish') || catName.contains('prawn')) {
      dishes = const [
        CategoryDish('Vannamei Shrimp', prawns, 565),
      ];
    } else if (catName.contains('cook')) {
      dishes = const [
        CategoryDish('Fish Coconut Curry Mix (100gm)', fishCurry, 60),
        CategoryDish('Chilly Fish Curry Mix (100gm)', fishCurry, 60),
        CategoryDish('Fish Fry Masala (50gm)', fishCurry, 30),
      ];
    } else if (catName.contains('eat')) {
      dishes = const [
        CategoryDish('Prawn Roast (1 Pack)', fishCurry, 250),
        CategoryDish('Prawn Chammanthi (250gm)', fishCurry, 220),
        CategoryDish('Prawns Chammanthi (50gm)', fishCurry, 45),
      ];
    } else if (catName.contains('pickle')) {
      dishes = const [
        CategoryDish('Fish Pickle (250gm)', fishPickle, 141),
        CategoryDish('Prawn Pickle (250gm)', fishPickle, 188),
      ];
    } else if (catName.contains('dried') || catName.contains('dry')) {
      dishes = const [
        CategoryDish('Dried Pink Shrimp (100gm)', prawns, 150),
        CategoryDish('Dried Barracuda (100gm)', sampleFish, 100),
        CategoryDish('Dried Sardine (100gm)', sampleFish1, 100),
        CategoryDish('Dried Whole Anchovy (100gm)', frsh, 120),
        CategoryDish('Dried Mackerel (100gm)', seafish, 100),
        CategoryDish('Dried Dressed Anchovy (100gm)', frsh, 150),
        CategoryDish('Ribbon Dried Fish (100gm)', sampleFish, 120),
        CategoryDish('Pink Perch Dried (100gm)', rohu, 120),
        CategoryDish('Dried Sole (100gm)', sampleFish1, 150),
        CategoryDish('Dried Lizard Fish (100gm)', exotic, 120),
      ];
    } else if (catName.contains('masala') || catName.contains('spice')) {
      dishes = const [
        CategoryDish('Fish Fry Masala (50gm)', fishCurry, 30),
        CategoryDish('Beef Masala (100gm)', fishCurry, 65),
        CategoryDish('Chick Pea Masala (100gm)', fishCurry, 50),
        CategoryDish('Egg Masala (100gm)', fishCurry, 55),
      ];
    } else if (catName.contains('aquaculture') || catName.contains('farm')) {
      dishes = const [
        CategoryDish('Nutrifish Fish Amino Acid (1 Bottle)', exotic, 150),
      ];
    } else {
      dishes = const [];
    }
  }

  CartController get _cart => Get.isRegistered<CartController>()
      ? Get.find<CartController>()
      : Get.put<CartController>(CartController(), permanent: true);

  int get addedItemCount => _cart.itemCount;

  int quantityFor(int index) => _cart.quantityFor(dishes[index].name);

  void addItem(int index) {
    final dish = dishes[index];
    bool isPackaged = dish.name.toLowerCase().contains('gm');
    _cart.addItem(
      name: dish.name,
      image: dish.image,
      price: dish.price,
      cutVariation: isPackaged ? '' : 'Curry Cut',
      weightVariation: isPackaged ? '1 Pack' : '500g',
    );
  }

  void removeItem(int index) {
    if (quantityFor(index) == 0) return;
    _cart.decreaseItemByName(dishes[index].name);
  }
}

class CategoryDish {
  const CategoryDish(this.name, this.image, this.price);

  final String name;
  final String image;
  final int price;
}
