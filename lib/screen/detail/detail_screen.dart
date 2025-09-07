import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/restaurant_provider.dart';
import '../../static/restaurant_result_state.dart';
import 'body_of_detail_screen_widget.dart';

class DetailScreen extends StatefulWidget {
  final String restaurantId;

  const DetailScreen({super.key, required this.restaurantId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<RestaurantProvider>().fetchRestaurantDetail(
        widget.restaurantId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Restaurant Detail')),
      body: Consumer<RestaurantProvider>(
        builder: (context, provider, child) {
          return switch (provider.detailState) {
            RestaurantNoneState() => const Center(child: Text("No Data")),
            RestaurantLoadingState() => const Center(
              child: CircularProgressIndicator(),
            ),
            RestaurantLoadedState(data: var restaurant) =>
              BodyOfDetailScreenWidget(restaurant: restaurant),
            RestaurantErrorState(error: var message) => Center(
              child: Text(message),
            ),
            _ => const SizedBox(),
          };
        },
      ),
    );
  }
}
