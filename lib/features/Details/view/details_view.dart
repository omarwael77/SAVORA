
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:recipes_app/features/Details/widgets/Ingredient_tile.dart';
import 'package:recipes_app/features/Details/widgets/details_cart.dart';
import 'package:recipes_app/features/Details/widgets/details_container.dart';
import 'package:recipes_app/features/Details/widgets/infromation_row.dart';
import 'package:recipes_app/features/Details/widgets/step_tile.dart';

import 'package:recipes_app/features/recipes/model/recipes_model.dart';

class deatils extends StatelessWidget {
  const deatils({
    super.key,
    required this.recipe,
  });

  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;

    final totalTime =
        recipe.prepTimeMinutes + recipe.cookTimeMinutes;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 236, 236),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(10),

            // Recipe Image
            detailsCart(
              screenwidth: screenwidth,
              screenheight: screenheight,
              recipe: recipe,
            ),

            const Gap(15),

            // Cuisine and Meal Type
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '${recipe.cuisine.toUpperCase()} | ${recipe.mealType.join(" / ").toUpperCase()}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),

            const Gap(15),

            // Recipe Name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                recipe.name,
                style: const TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            const Gap(20),

            // Rating
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    '⭐ ${recipe.rating}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const Gap(30),
                  Text(
                    '${recipe.reviewCount} reviews',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.black38,
                    ),
                  ),
                ],
              ),
            ),

            const Gap(30),

            // Preparation Information
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  detailsContainer(
                    myiocn: Icons.lock_clock,
                    myvalue: '${recipe.prepTimeMinutes} min',
                    mykey: 'Preparation',
                  ),
                  detailsContainer(
                    myiocn: Icons.cookie,
                    myvalue: '${recipe.cookTimeMinutes} min',
                    mykey: 'Cooking',
                  ),
                  detailsContainer(
                    myiocn: Icons.timelapse,
                    myvalue: '$totalTime min',
                    mykey: 'Total Time',
                  ),
                ],
              ),
            ),

            const Gap(25),

            // More Information
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  detailsContainer(
                    myiocn: Icons.person,
                    myvalue: '${recipe.servings}',
                    mykey: 'Servings',
                  ),
                  detailsContainer(
                    myiocn: Icons.difference,
                    myvalue: recipe.difficulty,
                    mykey: 'Difficulty',
                  ),
                  detailsContainer(
                    myiocn: Icons.fireplace,
                    myvalue: '${recipe.caloriesPerServing}',
                    mykey: 'Calories',
                  ),
                ],
              ),
            ),

            const Gap(30),

            // Ingredients
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Ingredients',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'A short list. A delicious result',
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 27, 0, 0),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recipe.ingredients.length,
                itemBuilder: (context, index) {
                  return IngredientTile(
                    ingredient: recipe.ingredients[index],
                  );
                },
              ),
            ),

            const Gap(15),

            // Instructions
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Lets Make It',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Follow these simple steps to make something wonderful',
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 27, 0, 0),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recipe.instructions.length,
                itemBuilder: (context, index) {
                  return StepTile(
                    number: index + 1,
                    step: recipe.instructions[index],
                  );
                },
              ),
            ),

            const Gap(20),

            // Extra Information
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: screenwidth,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Gap(12),

                    const Text(
                      'A Little More To Know',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),

                    const Gap(25),

                    informRow(
                      mykey: 'Cuisine',
                      value: recipe.cuisine,
                    ),

                    const Gap(10),

                    informRow(
                      mykey: 'Meal Type',
                      value: recipe.mealType.join(', '),
                    ),

                    const Gap(10),

                    informRow(
                      mykey: 'Tags',
                      value: recipe.tags.join(', '),
                    ),

                    const Gap(10),

                    informRow(
                      mykey: 'Community',
                      value: '${recipe.rating} / ${recipe.reviewCount} reviews',
                    ),

                    const Gap(15),
                  ],
                ),
              ),
            ),

            const Gap(50),
          ],
        ),
      ),
    );
  }
}
