
       import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import '../widgets/state_views.dart';
import 'meal_detail_screen.dart';

/// Search tab: type a meal name and see the matching meals.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi _api = MealApi();
  final TextEditingController _controller = TextEditingController();

  // Null until the user has searched once.
  Future<List<Meal>>? _future;
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() {
    final query = _controller.text.trim();
    if (query.isEmpty) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _query = query;
      _future = _api.searchMeals(query);
    });
  }

  void _clear() {
    _controller.clear();
    setState(() {
      _query = '';
      _future = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _controller,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
            cursorColor: Colors.red,
            decoration: InputDecoration(
              hintText: 'Search meals, e.g. chicken',
              prefixIcon: const Icon(Icons.search, color: Colors.red),
              suffixIcon: IconButton(
                tooltip: 'Clear',
                icon: const Icon(Icons.clear),
                onPressed: _clear,
              ),
              // Red border when the search box is not selected.
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.red),
              ),
              // Thicker red border while typing.
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.red, width: 2),
              ),
            ),
          ),
        ),
        Expanded(child: _buildResults()),
      ],
    );
  }

  Widget _buildResults() {
    final future = _future;
    if (future == null) {
      return const EmptyView(
        icon: Icons.restaurant_menu,
        message: 'Type a meal name and press search.',
      );
    }

    return FutureBuilder<List<Meal>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const LoadingView();
        }
        if (snapshot.hasError) {
          return ErrorView(
            message: friendlyError(snapshot.error),
            onRetry: _search,
          );
        }

        final meals = snapshot.data ?? [];
        if (meals.isEmpty) {
          return EmptyView(
            icon: Icons.search_off,
            message: 'No meals found for "$_query".',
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
    );
  }
}
