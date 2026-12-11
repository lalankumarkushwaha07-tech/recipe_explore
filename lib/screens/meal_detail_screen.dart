import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/recipe_image.dart';
import '../widgets/state_views.dart';

/// Full recipe: image, name, category, area, ingredients, instructions,
/// and a heart button to save the meal as a favorite.
class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  /// Opens this screen. The future completes when the user goes back.
  static Future<void> open(BuildContext context, String mealId) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MealDetailScreen(mealId: mealId),
      ),
    );
  }

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();

  late Future<Meal> _future;

  // Set after the meal has loaded, so the heart button can use them.
  Meal? _meal;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  void _retry() {
    setState(() {
      _future = _load();
    });
  }

  Future<Meal> _load() async {
    final meal = await _api.fetchMealDetail(widget.mealId);
    if (meal == null) {
      throw const ApiException('This recipe could not be found.');
    }

    final favorite = await _storage.isFavorite(meal.id);
    if (mounted) {
      setState(() {
        _meal = meal;
        _isFavorite = favorite;
      });
    }
    return meal;
  }

  Future<void> _toggleFavorite() async {
    final meal = _meal;
    if (meal == null) return;

    final nowFavorite = await _storage.toggleFavorite(meal);
    if (!mounted) return;

    setState(() => _isFavorite = nowFavorite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 1),
        content: Text(
          nowFavorite ? 'Added to favorites' : 'Removed from favorites',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _meal?.name ?? 'Recipe',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
            onPressed: _meal == null ? null : _toggleFavorite,
          ),
        ],
      ),
      body: FutureBuilder<Meal>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const LoadingView();
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: friendlyError(snapshot.error),
              onRetry: _retry,
            );
          }
          return _buildDetail(snapshot.requireData);
        },
      ),
    );
  }

  Widget _buildDetail(Meal meal) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RecipeImage(url: meal.thumbUrl, height: 250),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.category, size: 18),
                      label: Text(
                        meal.category.isEmpty ? 'Unknown category' : meal.category,
                      ),
                    ),
                    Chip(
                      avatar: const Icon(Icons.public, size: 18),
                      label: Text(meal.area.isEmpty ? 'Unknown area' : meal.area),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text('Ingredients', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                if (meal.ingredients.isEmpty)
                  const Text('No ingredients listed.'),
                ...meal.ingredients.map(
                  (item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• '),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Instructions', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  meal.instructions.isEmpty
                      ? 'No instructions provided.'
                      : meal.instructions,
                  style: const TextStyle(height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
