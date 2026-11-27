
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_cubit.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_state.dart';

import 'package:recipes_app/features/Saved/widgets/fav_cart.dart';


class Saved extends StatelessWidget {
  const Saved({super.key});

  @override
  Widget build(BuildContext context) {
    double screenewidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 236, 236),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(30),

                const Text(
                  "Your Good-Taste",
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  "collection",
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),

                const Gap(20),

                BlocBuilder<FavoritesCubit, FavoritesState>(
                  builder: (context, state) {
             

                    if (state.recipes.isEmpty) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.only(top: 70),
                          child: Column(
                            children: [
                              Icon(
                                Icons.favorite_border,
                                size: 65,
                                color: Colors.grey,
                              ),
                              Gap(15),
                              Text(
                                "No saved recipes yet!",
                                style: TextStyle(
                                  fontSize: 17,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Your favorite recipes will appear here.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.recipes.length,
                      itemBuilder: (context, index) {
                        final recipe = state.recipes[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: favCart(
                            screenewidth: screenewidth,
                            recipe: recipe,
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
