
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:recipes_app/features/Details/view/details_view.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_cubit.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_state.dart';
import 'package:recipes_app/features/recipes/model/recipes_model.dart';
class mainCard extends StatelessWidget {
  const mainCard({
    super.key,
    required this.screenwidth,
    required this.recipe,
  });

  final double screenwidth;
  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => deatils(recipe: recipe),
          ),
        );
      },
      child: Stack(
        children: [
          Container(
            width: screenwidth * 0.6,
            height: 210,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.network(
                    recipe.image,
                    width: double.infinity,
                    height: 115,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 115,
                        color: Colors.grey.shade200,
                        child: const Center(
                          child: Icon(Icons.image_not_supported),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipe.cuisine.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        recipe.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 16,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            recipe.rating.toString(),
                            style: const TextStyle(fontSize: 12),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.access_time,
                            color: Colors.grey.shade600,
                            size: 14,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${recipe.prepTimeMinutes + recipe.cookTimeMinutes} min',
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 10,
            right: 10,
            child: BlocBuilder<FavoritesCubit, FavoritesState>(
              builder: (context, state) {
              final isSaved = state.recipes.any(
  (item) => item.id == recipe.id,
);

                return CircleAvatar(
                  radius: 19,
                  backgroundColor: Colors.white,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      context.read<FavoritesCubit>().toggleFavorite(recipe);
                    },
                    icon: Icon(
                      isSaved ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                      size: 21,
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
