import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:restaurant_app/data/local/local_database_service.dart';
import 'package:restaurant_app/data/model/restaurant.dart';

class LocalDatabaseProvider extends ChangeNotifier {
  final LocalDatabaseService databaseService;

  LocalDatabaseProvider(this.databaseService);

  String _message = "";

  String get message => _message;

  List<Restaurant>? _restaurantList;

  List<Restaurant>? get restaurantList => _restaurantList;

  Restaurant? _restaurant;

  Restaurant? get restaurant => _restaurant;

  Future<void> saveRestaurantValue(Restaurant value) async {
    try {
      final result = await databaseService.insertItem(value);
      final isError = result == 0;

      if (isError) {
        _message = "Failed to save restaurant.";
        notifyListeners();
      } else {
        _message = "Restaurant has been saved to favorites.";
        notifyListeners();
      }
    } catch (e) {
      _message = "Failed to save restaurant.";
      log(e.toString(), name: "ERROR_LocalDatabaseProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> loadAllRestaurantValue() async {
    try {
      _restaurantList = await databaseService.getItemAll();
      _message = "All favorite restaurants loaded.";
      notifyListeners();
    } catch (e) {
      _message = "Failed to load favorite restaurants.";
      log(e.toString(), name: "ERROR_LocalDatabaseProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> loadRestaurantValueById(String id) async {
    try {
      _restaurant = await databaseService.getItemById(id);
      _message = "Restaurant details loaded.";
      notifyListeners();
    } catch (e) {
      _message = "Failed to load restaurant details.";
      log(e.toString(), name: "ERROR_LocalDatabaseProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> removeRestaurantValueById(String id) async {
    try {
      await databaseService.removeItem(id);
      _message = "Restaurant has been removed from favorites.";
      notifyListeners();
    } catch (e) {
      _message = "Failed to remove restaurant.";
      log(e.toString(), name: "ERROR_LocalDatabaseProvider", level: 1000);
      notifyListeners();
    }
  }

  bool checkItemFavorite(String id) {
    final isSameRestaurant = _restaurant?.id == id;
    return isSameRestaurant;
  }
}
