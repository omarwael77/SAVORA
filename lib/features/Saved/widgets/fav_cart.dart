
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import 'package:recipes_app/features/recipes/model/recipes_model.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_cubit.dart';

class favCart extends StatelessWidget {
  const favCart({
    super.key,
    required this.screenewidth,
    required this.recipe,
  });

  final double screenewidth;
  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenewidth,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              recipe.image,
              fit: BoxFit.cover,
              width: 125,
              height: 150,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 125,
                  height: 150,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.image_not_supported),
                );
              },
            ),
          ),

          const Gap(12),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.cuisine.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Gap(15),

                Text(
                  recipe.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Gap(15),

                Text(
                  '⭐ ${recipe.rating} | ${recipe.reviewCount} reviews',
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.blueGrey,
                  ),
                ),
              ],
            ),
          ),

          CircleAvatar(
            radius: 23,
            backgroundColor: Colors.red,
            child: IconButton(
              onPressed: () {
                context.read<FavoritesCubit>().toggleFavorite(recipe);
              },
              icon: const Icon(
                Icons.favorite,
                size: 26,
                color: Colors.white,
              ),
            ),
          ),

          const Gap(10),
        ],
      ),
    );
  }
}
