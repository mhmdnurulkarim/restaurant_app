import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/provider/favorite_icon_provider.dart';

import '../../provider/app_provider.dart';
import '../../utils/app_result_state.dart';
import 'body_of_detail_screen_widget.dart';
import '../../widgets/favorite_icon_widget.dart';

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
      () => context.read<AppProvider>().fetchRestaurantDetail(
        widget.restaurantId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurant Detail'),
        actions: [
          ChangeNotifierProvider(
            create: (context) => FavoriteIconProvider(),
            child: Consumer<AppProvider>(
              builder: (context, value, child) {
                return switch (value.detailState) {
                  AppLoadedState(data: var restaurant) =>
                    FavoriteIconWidget(restaurant: restaurant),
                  _ => const SizedBox(),
                };
              },
            ),
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, value, child) {
          return switch (value.detailState) {
            AppNoneState() => const Center(child: Text("No Data")),
            AppLoadingState() => const Center(
              child: CircularProgressIndicator(),
            ),
            AppLoadedState(data: var restaurant) =>
              BodyOfDetailScreenWidget(restaurant: restaurant),
            AppErrorState(error: var message) => Center(
              child: Text(message),
            ),
            _ => const SizedBox(),
          };
        },
      ),
    );
  }
}
