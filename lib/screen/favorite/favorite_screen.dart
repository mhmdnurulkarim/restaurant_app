import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/widgets/restaurant_card_widget.dart';

import '../../provider/local_database_provider.dart';
import '../../utils/navigation_route.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    super.initState();
    final database = context.read<LocalDatabaseProvider>();

    Future.microtask(() => database.loadAllRestaurantValue());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite List"), centerTitle: true),
      body: Consumer<LocalDatabaseProvider>(
        builder: (context, value, child) {
          final favoriteList = value.restaurantList ?? [];

          if (favoriteList.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Text("No Favorite Restaurant")],
              ),
            );
          }

          return ListView.builder(
            itemCount: favoriteList.length,
            itemBuilder: (context, index) {
              final restaurant = favoriteList[index];

              return Dismissible(
                key: Key(restaurant.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                confirmDismiss: (direction) async {
                  return await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Remove from favorites?'),
                      content: Text(
                        'Do you want to remove "${restaurant.name}" from favorites?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Remove'),
                        ),
                      ],
                    ),
                  );
                },
                onDismissed: (direction) async {
                  final provider = context.read<LocalDatabaseProvider>();
                  try {
                    await provider.removeRestaurantValueById(restaurant.id);
                    await provider.loadAllRestaurantValue();

                    final message = provider.message.isNotEmpty
                        ? provider.message
                        : '"${restaurant.name}" has been removed from favorites.';

                    if (!context.mounted) return;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(message)));
                  } catch (_) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Failed to remove. Please try again.'),
                      ),
                    );
                  }
                },
                child: RestaurantCard(
                  restaurant: restaurant,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      NavigationRoute.detailRoute.name,
                      arguments: restaurant.id,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
