
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipes_app/features/Saved/cubit/favourite_cubit.dart';

import 'package:recipes_app/features/home/widgets/root.dart';
import 'package:recipes_app/core/dio_clinet/diocleint.dart';
import 'package:recipes_app/features/recipes/data/repo/recipes_repo.dart';
import 'package:recipes_app/features/recipes/presentation/cubit/recipes_cubit.dart';


void main() {
  final repository = RecipeRepository(DioClient());

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => RecipeCubit(repository)..getRecipes(),
        ),
        BlocProvider(
          create: (context) => FavoritesCubit(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainNavigation(),
    );
  }
}
