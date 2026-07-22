import 'package:delivery/src/core/constant/app_image.dart';
import 'package:get/get.dart';

class FoodDetailController extends GetxController {
  late final FoodDetailArguments food;

  final RxString selectedCut = 'Curry Cut'.obs;
  final RxString selectedWeight = '500g'.obs;

  late final Map<String, int> availableCuts;

  late final Map<String, int> availableWeights;

  @override
  void onInit() {
    super.onInit();
    food = Get.arguments is FoodDetailArguments
        ? Get.arguments as FoodDetailArguments
        : const FoodDetailArguments(
            name: 'Seer Fish (Vanjiram)',
            image: sampleFish,
            price: 450,
            rating: 4.8,
          );

    bool isPackaged = food.name.toLowerCase().contains('gm') || 
                      food.name.toLowerCase().contains('pack') || 
                      food.name.toLowerCase().contains('bottle');
    if (isPackaged) {
      availableWeights = { '1 Pack': food.price };
      availableCuts = {};
      selectedCut.value = '';
    } else {
      availableWeights = {
        '500g': food.price ~/ 2,
        '1kg': food.price,
        '2kg': food.price * 2,
      };
      availableCuts = {
        'Whole': 0,
        'Curry Cut': 20,
        'Steaks': 50,
        'Fillet': 80,
        'Cleaned & Gutted': 10,
      };
    }

    // Initialize default selections based on what's available
    if (availableCuts.isNotEmpty) {
      selectedCut.value = availableCuts.keys.elementAt(1);
    }
    if (availableWeights.isNotEmpty) {
      selectedWeight.value = availableWeights.keys.first;
    }
  }

  void selectCut(String cut) => selectedCut.value = cut;

  void selectWeight(String weight) => selectedWeight.value = weight;

  int get currentPrice {
    final weightPrice = availableWeights[selectedWeight.value] ?? food.price;
    final cutPrice = availableCuts[selectedCut.value] ?? 0;

    double multiplier = 0.5;
    if (selectedWeight.value == '1kg') multiplier = 1.0;
    if (selectedWeight.value == '2kg') multiplier = 2.0;

    return weightPrice + (cutPrice * multiplier).toInt();
  }
}

class FoodDetailArguments {
  const FoodDetailArguments({
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
  });

  final String name;
  final String image;
  final int price;
  final double rating;
}
