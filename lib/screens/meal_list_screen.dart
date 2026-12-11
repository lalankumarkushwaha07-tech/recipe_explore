import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import '../widgets/state_views.dart';
import 'meal_detail_screen.dart';

/// Lists the meals in one category.
class MealListScreen extends StatefulWidget {
  final Category category;

  const MealListScreen({super.key, required this.category});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();
  late Future<List<Meal>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.fetchMealsByCategory(widget.category.name);
  }

  void _retry() {
    setState(() {
      _future = _api.fetchMealsByCategory(widget.category.name);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: FutureBuilder<List<Meal>>(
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

          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const EmptyView(
              icon: Icons.restaurant_menu,
              message: 'No meals found in this category.',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: meals.length,
            itemBuilder: (context, index) {
              final meal = meals[index];
              return MealCard(
                meal: meal,
                onTap: () => MealDetailScreen.open(context, meal.id),
              );
            },
          );
        },
      ),
    );
  }
}
