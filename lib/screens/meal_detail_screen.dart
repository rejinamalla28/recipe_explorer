import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/loading_error.dart';

class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({required this.meal, super.key});

  final Meal meal;

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final _api = MealApi();
  final _storage = FavoritesStorage();
  Future<Meal?>? _detailFuture;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _detailFuture = _api.fetchMealDetail(widget.meal.id);
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final favorites = await _storage.loadFavorites();
    if (!mounted) return;
    setState(() {
      _isFavorite = favorites.any((meal) => meal.id == widget.meal.id);
    });
  }

  Future<void> _toggleFavorite(Meal meal) async {
    final favorites = await _storage.loadFavorites();
    if (_isFavorite) {
      favorites.removeWhere((item) => item.id == meal.id);
    } else {
      favorites.add(meal);
    }
    await _storage.saveFavorites(favorites);
    if (!mounted) return;
    setState(() => _isFavorite = !_isFavorite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text(_isFavorite ? 'Added to favorites' : 'Removed from favorites'),
      ),
    );
  }

  Future<void> _openYoutube(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.meal.name),
        actions: [
          FutureBuilder<Meal?>(
            future: _detailFuture,
            builder: (context, snapshot) {
              final meal = snapshot.data ?? widget.meal;
              return IconButton(
                tooltip:
                    _isFavorite ? 'Remove from favorites' : 'Add to favorites',
                onPressed: () => _toggleFavorite(meal),
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.redAccent : null,
                ),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<Meal?>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingView();
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: 'Could not load recipe details.',
              onRetry: () {
                setState(() {
                  _detailFuture = _api.fetchMealDetail(widget.meal.id);
                });
              },
            );
          }
          final meal = snapshot.data ?? widget.meal;
          if (snapshot.data == null) {
            return const Center(child: Text('Recipe details not found.'));
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  meal.thumbnail,
                  width: double.infinity,
                  height: 260,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(
                    height: 260,
                    child: Center(child: Icon(Icons.restaurant, size: 64)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.name,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          if (meal.category.isNotEmpty)
                            Chip(
                              avatar: const Icon(Icons.category, size: 18),
                              label: Text(meal.category),
                            ),
                          if (meal.area.isNotEmpty)
                            Chip(
                              avatar: const Icon(Icons.public, size: 18),
                              label: Text(meal.area),
                            ),
                        ],
                      ),
                      if (meal.youtubeUrl.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () => _openYoutube(meal.youtubeUrl),
                          icon: const Icon(Icons.play_circle_outline),
                          label: const Text('Watch recipe video'),
                        ),
                      ],
                      const SizedBox(height: 16),
                      Text(
                        'Ingredients',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      ...meal.ingredients.map(
                        (ingredient) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.circle, size: 7),
                              const SizedBox(width: 8),
                              Expanded(child: Text(ingredient)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Instructions',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        meal.instructions.isEmpty
                            ? 'No instructions available.'
                            : meal.instructions,
                        style: const TextStyle(height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
