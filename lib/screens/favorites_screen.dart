import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import '../widgets/state_views.dart';
import 'meal_detail_screen.dart';

/// Favorites tab: all saved meals, read from the device.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = FavoritesStorage();
  late Future<List<Meal>> _future;

  @override
  void initState() {
    super.initState();
    _future = _storage.loadFavorites();
  }

  void _reload() {
    setState(() {
      _future = _storage.loadFavorites();
    });
  }

  Future<void> _openMeal(Meal meal) async {
    await MealDetailScreen.open(context, meal.id);
    // The user may have removed a favorite on the detail screen.
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Meal>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const LoadingView();
        }
        if (snapshot.hasError) {
          return ErrorView(
            message: friendlyError(snapshot.error),
            onRetry: _reload,
          );
        }

        final meals = snapshot.data ?? [];
        if (meals.isEmpty) {
          return const EmptyView(
            icon: Icons.favorite_border,
            message: 'No favorites yet.\nOpen a recipe and tap the heart to save it.',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: meals.length,
          itemBuilder: (context, index) {
            final meal = meals[index];
            return MealCard(
              meal: meal,
              onTap: () => _openMeal(meal),
            );
          },
        );
      },
    );
  }
}
