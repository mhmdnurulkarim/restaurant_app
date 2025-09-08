import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/screen/home/restaurant_card_widget.dart';

import '../../provider/restaurant_provider.dart';
import '../../static/navigation_route.dart';
import '../../static/restaurant_result_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<RestaurantProvider>().fetchRestaurantList(),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      final provider = context.read<RestaurantProvider>();
      final q = query.trim();
      if (q.isEmpty) {
        provider.fetchRestaurantList();
      } else {
        provider.searchRestaurant(q);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Restaurant App"), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: _onQueryChanged,
              onSubmitted: (value) {
                final query = value.trim();
                if (query.isEmpty) {
                  context.read<RestaurantProvider>().fetchRestaurantList();
                } else {
                  context.read<RestaurantProvider>().searchRestaurant(query);
                }
              },
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: "Search Restaurant…",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
            ),
          ),
          Expanded(
            child: Consumer<RestaurantProvider>(
              builder: (context, value, child) {
                return switch (value.listState) {
                  RestaurantNoneState() => const Center(child: Text("No Data")),
                  RestaurantLoadingState() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  RestaurantErrorState(error: var message) => Center(
                    child: Text(message),
                  ),
                  RestaurantLoadedState(data: var restaurantList) =>
                    restaurantList.isEmpty
                        ? const Center(child: Text("No suitable restaurants"))
                        : ListView.builder(
                            itemCount: restaurantList.length,
                            itemBuilder: (context, index) {
                              final restaurant = restaurantList[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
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
                          ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}
