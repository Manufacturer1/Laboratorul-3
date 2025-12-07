import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:recipee_app/models/category_model.dart';
import 'package:recipee_app/models/recipe_model.dart';

import '../models/filters_model.dart';
import '../models/new_recipe_model.dart';
import '../models/user_model.dart';

class HomeController extends GetxController {
  var user = UserModel(name: '',profileImage: '',greeting: '').obs;
  var categories = <CategoryModel>[].obs;
  var recipes = <RecipeModel>[].obs;
  var newRecipes = <NewRecipeModel>[].obs;
  var filters = FiltersModel(searchPlaceholder: '').obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    developer.log("initiated home data");
    loadHomeData();
  }

  Future<void> loadHomeData() async{
    try{
      isLoading.value = true;
      // loading json data
      final String response = await rootBundle.loadString('assets/data/home.json');
      final data = json.decode(response);
      developer.log(data.toString());

      // map to data model
      user.value = UserModel.fromJson(data['user']);

      filters.value = FiltersModel.fromJson(data['filters']);

      categories.value = (data['filters']['categories'] as List)
            .map((e) => CategoryModel.fromJson(e)).toList();

      recipes.value = (data['recipes'] as List)
            .map((e) => RecipeModel.fromJson(e)).toList();

      newRecipes.value = (data['new_recipes'] as List)
          .map((e) => NewRecipeModel.fromJson(e))
          .toList();

    }
    catch(e){
      developer.log("Error loading json",error:e);
    }
    finally{
      isLoading.value = false;
    }
  }

  void selectCategory(int id){
    for(var cat in categories){
      cat.selected = cat.id == id;
    }
    categories.refresh();
  }

  void toggleBookmark(int recipeId) {
    final index = recipes.indexWhere((r) => r.id == recipeId);
    if (index != -1) {
      final old = recipes[index];
      recipes[index] = RecipeModel(
        id: old.id,
        name: old.name,
        rating: old.rating,
        time: old.time,
        isBookmarked: !old.isBookmarked, // toggle bookmark
        image: old.image,
      );
    }
  }

  bool isBookmarked(int recipeId) {
    final recipe = recipes.firstWhereOrNull((r) => r.id == recipeId);
    return recipe?.isBookmarked ?? false;
  }
}