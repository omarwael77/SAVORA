
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:recipes_app/features/recipes/model/recipes_model.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_cubit.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_state.dart';

class detailsCart extends StatelessWidget {
  const detailsCart({
    super.key,
    required this.screenwidth,
    required this.screenheight,
    required this.recipe,
  });

  final double screenwidth;
  final double screenheight;
  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: screenwidth,
      height: screenheight * 0.45,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            recipe.image,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey.shade300,
                child: const Icon(Icons.image_not_supported),
              );
            },
          ),

          Positioned(
            top: 20,
            left: 10,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          Positioned(
            top: 20,
            right: 15,
            child: BlocBuilder<FavoritesCubit, FavoritesState>(
              builder: (context, state) {
                final isSaved = state.recipes.any(
                  (item) => item.id == recipe.id,
                );

                return CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    onPressed: () {
                      context.read<FavoritesCubit>().toggleFavorite(recipe);
                    },
                    icon: Icon(
                      isSaved ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: Colors.red,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
