import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/widgets/restaurant_card_widget.dart';

import '../../provider/app_provider.dart';
import '../../utils/navigation_route.dart';
import '../../utils/app_result_state.dart';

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
    final app = context.read<AppProvider>();

    Future.microtask(() => app.fetchRestaurantList());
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
      final provider = context.read<AppProvider>();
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
      appBar: AppBar(
        key: const Key("home_appbar"),
        title: const Text("Restaurant App"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              key: const Key("search_field"),
              controller: _controller,
              focusNode: _focusNode,
              onChanged: _onQueryChanged,
              onSubmitted: (value) {
                final query = value.trim();
                if (query.isEmpty) {
                  context.read<AppProvider>().fetchRestaurantList();
                } else {
                  context.read<AppProvider>().searchRestaurant(query);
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
            child: Consumer<AppProvider>(
              builder: (_, value, _) {
                return switch (value.listState) {
                  AppNoneState() => const Center(child: Text("No Data")),
                  AppLoadingState() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  AppErrorState(error: var message) => Center(
                    child: Text(message),
                  ),
                  AppLoadedState(data: var restaurantList) =>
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
                                  key: Key("restaurant_card"),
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
