import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../models/chef_model.dart';
import '../models/ingredient_model.dart';
import '../models/recipe_details_model.dart';
import '../models/serving_model.dart';
import '../models/tab_model.dart';

class DetailsPageController extends GetxController {
  var isLoading = true.obs;
  var recipe = RecipeDetailsModel(
    id: 0,
    title: '',
    image: '',
    rating: 0,
    reviews: '',
    cookTime: '',
    isBookmarked: false,
  ).obs;
  var chef = ChefModel(name: '', profileImage: '', location: '', isFollowing: false).obs;
  var tabs = <TabModel>[].obs;
  var serving = ServingModel(serves: '', totalItems: 0).obs;
  var ingredients = <IngredientModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDetails();
  }

  Future<void> loadDetails() async {
    try {
      isLoading.value = true;
      final String response = await rootBundle.loadString('assets/data/details.json');
      final data = json.decode(response);

      recipe.value = RecipeDetailsModel.fromJson(data['recipe']);
      chef.value = ChefModel.fromJson(data['chef']);
      tabs.value = (data['tabs'] as List).map((e) => TabModel.fromJson(e)).toList();
      serving.value = ServingModel.fromJson(data['serving']);
      ingredients.value = (data['ingredients'] as List)
          .map((e) => IngredientModel.fromJson(e))
          .toList();
    } catch (e) {
      developer.log("Error loading recipe details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// Toggle bookmark
  void toggleBookmark() {
    recipe.update((val) {
      if (val != null) val.isBookmarked = !val.isBookmarked;
    });
  }

  /// Switch tab
  void switchTab(int index) {
    for (var i = 0; i < tabs.length; i++) {
      tabs[i].active = i == index;
    }
    tabs.refresh();
  }

  /// Toggle follow chef
  void toggleFollowChef() {
    chef.update((val) {
      if (val != null) val.isFollowing = !val.isFollowing;
    });
  }
}