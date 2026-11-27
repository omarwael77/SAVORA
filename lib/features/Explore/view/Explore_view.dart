
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import 'package:recipes_app/features/home/widgets/field_model.dart';
import 'package:recipes_app/features/home/widgets/mainCard.dart';

import 'package:recipes_app/features/recipes/presentation/cubit/recipes_cubit.dart';
import 'package:recipes_app/features/recipes/presentation/cubit/recipes_state.dart';

class Explore extends StatelessWidget {
  const Explore({super.key});

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(30),

              const Text(
                "Find Your",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const Text(
                "Next Craving",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              const Gap(20),

              const Text(
                "Good Food Starts with a little curiosity",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),

              const Gap(20),

             
field_model(
  screenwidth: screenwidth,
  hint: "Search recipes, cuisines, ingredients",
  onChanged: (query) {
    if (query.trim().isEmpty) {
      context.read<RecipeCubit>().getRecipes();
    } else {
      context.read<RecipeCubit>().searchRecipes(query.trim());
    }
  },
),


              const Gap(20),

              const Text(
                "The discovery edit",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              const Gap(10),

              const Text(
                "A world of good things to cook",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),

              const Gap(10),

              Expanded(
                child: BlocBuilder<RecipeCubit, RecipeState>(
                  builder: (context, state) {
                    if (state is RecipeLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Colors.red,
                        ),
                      );
                    }

                    if (state is RecipeError) {
                      return Center(
                        child: Text(state.message),
                      );
                    }

                    if (state is RecipeSuccess) {
                      final recipes = state.recipes;

                      if (recipes.isEmpty) {
                        return const Center(
                          child: Text("No recipes found"),
                        );
                      }

                      return GridView.builder(
                        itemCount: recipes.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 7,
                          mainAxisSpacing: 7,
                          childAspectRatio: 0.79,
                        ),
                        itemBuilder: (context, index) {
                          return mainCard(
                            screenwidth: screenwidth,
                            recipe: recipes[index],
                          );
                        },
                      );
                    }

                    return const Center(
                      child: Text("Loading recipes..."),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
