import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:restaurant_app/data/api/api_services.dart';

import '../data/model/restaurant.dart';
import '../utils/app_result_state.dart';

class AppProvider extends ChangeNotifier {
  final ApiServices _apiServices;

  AppProvider(this._apiServices);

  AppResultState<List<Restaurant>> _listState =
      AppNoneState<List<Restaurant>>();

  AppResultState<List<Restaurant>> get listState => _listState;

  AppResultState<Restaurant> _detailState = AppNoneState<Restaurant>();

  AppResultState<Restaurant> get detailState => _detailState;

  Future<void> fetchRestaurantList() async {
    _listState = AppLoadingState<List<Restaurant>>();
    notifyListeners();

    try {
      final response = await _apiServices.getRestaurantList();
      _listState = response.error
          ? AppErrorState<List<Restaurant>>(
              "Failed to load restaurant list. Please try again later.",
            )
          : AppLoadedState<List<Restaurant>>(response.restaurants);
    } on Exception catch (e) {
      _listState = AppErrorState<List<Restaurant>>(
        "Something went wrong while loading restaurants. Please check your connection.",
      );
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
    } finally {
      notifyListeners();
    }
  }

  Future<void> fetchRestaurantDetail(String restaurantId) async {
    _detailState = AppLoadingState<Restaurant>();
    notifyListeners();

    try {
      final response = await _apiServices.getRestaurantDetail(restaurantId);
      _detailState = response.error
          ? AppErrorState<Restaurant>(
              "Failed to load restaurant details. Please try again.",
            )
          : AppLoadedState<Restaurant>(response.restaurant);
    } on Exception catch (e) {
      _detailState = AppErrorState<Restaurant>(
        "Something went wrong while fetching restaurant details.",
      );
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
    } finally {
      notifyListeners();
    }
  }

  Future<void> searchRestaurant(String query) async {
    _listState = AppLoadingState<List<Restaurant>>();
    notifyListeners();

    try {
      final response = await _apiServices.getRestaurantSearch(query);

      _listState = response.error
          ? AppErrorState<List<Restaurant>>(
              "Failed to load restaurant list. Please try again later.",
            )
          : AppLoadedState<List<Restaurant>>(response.restaurants);
    } catch (e) {
      _listState = AppErrorState<List<Restaurant>>(
        "Failed to search restaurants. Please try again.",
      );
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
    } finally {
      notifyListeners();
    }
  }

  Future<void> postRestaurantReview(
    String restaurantId,
    String name,
    String review,
  ) async {
    _detailState = AppLoadingState<Restaurant>();
    notifyListeners();

    try {
      await _apiServices.postRestaurantReview(
        id: restaurantId,
        name: name,
        review: review,
      );

      final response = await _apiServices.getRestaurantDetail(restaurantId);
      _detailState = response.error
          ? AppErrorState<Restaurant>(
              "Failed to post review. Please try again.",
            )
          : AppLoadedState<Restaurant>(response.restaurant);
    } on Exception catch (e) {
      _detailState = AppErrorState<Restaurant>(
        "Something went wrong while posting your review.",
      );
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
    } finally {
      notifyListeners();
    }
  }
}
