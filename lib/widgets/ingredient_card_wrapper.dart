import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../controllers/details_controller.dart';
import 'ingredient_card.dart';


class IngredientCardWrapper extends StatelessWidget {
  const IngredientCardWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final DetailsPageController controller = Get.find();
    double ingredientsHeight = MediaQuery.of(context).size.height;

    return Obx(
          () => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 0),
        child: Column(
          children: [
            // Top row: serves and total items
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      "assets/icons/serve.svg",
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        Color(0xffA9A9A9),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      controller.serving.value.serves,
                      style: const TextStyle(
                        color: Color(0xffA9A9A9),
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                Text(
                  "${controller.ingredients.length} Items",
                  style: const TextStyle(
                    color: Color(0xffA9A9A9),
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            // Ingredients list
            SizedBox(
              height: ingredientsHeight * 0.34,
              child: SingleChildScrollView(
                child: Column(
                  children: controller.ingredients
                      .map(
                        (ingredient) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: IngredientCard(
                        ingredientImageUrl: ingredient.icon,
                        ingredientName: ingredient.name,
                        quantity: ingredient.quantity,
                      ),
                    ),
                  )
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
