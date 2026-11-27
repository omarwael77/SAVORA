
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:recipes_app/features/home/widgets/field_model.dart';
import 'package:recipes_app/features/home/widgets/mainCard.dart';
import 'package:recipes_app/features/home/widgets/test_card.dart';
import 'package:recipes_app/features/recipes/presentation/cubit/recipes_cubit.dart';
import 'package:recipes_app/features/recipes/presentation/cubit/recipes_state.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Savora",
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(
              Icons.person,
              color: Colors.grey,
              size: 33,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(30),

              const Text(
                "Good evening",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),
              const Gap(20),

              const Text(
                "What Sounds good",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const Text(
                "tonight?",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const Gap(20),
  
                field_model(
                  hint: "What would you like to cook..",
                  screenwidth: screenwidth,
                  onChanged: (query) {
                    if (query.trim().isEmpty) {
                      context.read<RecipeCubit>().getRecipes();
                    } else {
                      context.read<RecipeCubit>().searchRecipes(query.trim());
                    }
                  },
                ),

              const Gap(30),
              TestCart(screenwidth: screenwidth),

              const Gap(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Popular categories",
                    style: TextStyle(
                      fontSize: 27,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "see all",
                    style: TextStyle(
                      fontSize: 19,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const Gap(15),
              // Recipes from API          
SizedBox(
  height: 230,
  child: BlocBuilder<RecipeCubit, RecipeState>(
    builder: (context, state) {
      if (state is RecipeLoading) {
        return const Center(
          child: CircularProgressIndicator(color: Colors.red),
        );
      }

      if (state is RecipeSuccess) {
        final recipes = state.recipes.take(3).toList();

        if (recipes.isEmpty) {
          return const Center(child: Text("No recipes found"));
        }

        return ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: recipes.length,
          separatorBuilder: (_, index) => const Gap(12),
          itemBuilder: (context, index) {
            return mainCard(
              screenwidth: screenwidth,
              recipe: recipes[index],
            );
          },
        );
      }

      if (state is RecipeError) {
        return Center(child: Text(state.message));
      }
      return const SizedBox();
    },
  ),
),
              const Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}
