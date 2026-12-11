import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/loading_error.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => FavoritesScreenState();
}

class FavoritesScreenState extends State<FavoritesScreen> {
  final _storage = FavoritesStorage();
  List<Meal>? _favorites;
  bool _isLoading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final favorites = await _storage.loadFavorites();
      if (!mounted) return;
      setState(() {
        _favorites = favorites;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: _isLoading
          ? const LoadingView()
          : _error != null
              ? ErrorView(
                  message: 'Could not load favorites.',
                  onRetry: loadFavorites,
                )
              : (_favorites ?? []).isEmpty
                  ? const Center(
                      child: Text('No favorite meals yet'),
                    )
                  : RefreshIndicator(
                      onRefresh: loadFavorites,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: _favorites!.length,
                        itemBuilder: (context, index) {
                          final meal = _favorites![index];
                          return Card(
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  meal.thumbnail,
                                  width: 72,
                                  height: 72,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(meal.name),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        MealDetailScreen(meal: meal),
                                  ),
                                );
                                loadFavorites();
                              },
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}
