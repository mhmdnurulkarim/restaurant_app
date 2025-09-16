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

  AppResultState<Restaurant> _detailState =
      AppNoneState<Restaurant>();

  AppResultState<Restaurant> get detailState => _detailState;

  Future<void> fetchRestaurantList() async {
    try {
      _listState = AppLoadingState<List<Restaurant>>();
      notifyListeners();

      final response = await _apiServices.getRestaurantList();

      if (response.error) {
        _detailState = AppErrorState("Failed to load restaurant list. Please try again later.");
        notifyListeners();
      } else {
        _listState = AppLoadedState<List<Restaurant>>(
          response.restaurants,
        );
        notifyListeners();
      }
    } on Exception catch (e) {
      _detailState = AppErrorState("Something went wrong while loading restaurants. Please check your connection.");
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> fetchRestaurantDetail(String restaurantId) async {
    try {
      _detailState = AppLoadingState<Restaurant>();
      notifyListeners();

      final response = await _apiServices.getRestaurantDetail(restaurantId);

      if (response.error) {
        _detailState = AppErrorState("Failed to load restaurant details. Please try again.");
        notifyListeners();
      } else {
        _detailState = AppLoadedState<Restaurant>(response.restaurant);
        notifyListeners();
      }
    } on Exception catch (e) {
      _detailState = AppErrorState("Something went wrong while fetching restaurant details.");
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> searchRestaurant(String query) async {
    try {
      _listState = AppLoadingState<List<Restaurant>>();
      notifyListeners();

      final response = await _apiServices.getRestaurantSearch(query);

      _listState = AppLoadedState<List<Restaurant>>(
        response.restaurants,
      );
      notifyListeners();

      notifyListeners();
    } catch (e) {
      _detailState = AppErrorState("Failed to search restaurants. Please try again.");
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> postRestaurantReview(
    String restaurantId,
    String name,
    String review,
  ) async {
    try {
      await _apiServices.postRestaurantReview(
        id: restaurantId,
        name: name,
        review: review,
      );

      _detailState = AppLoadingState<Restaurant>();
      notifyListeners();

      final response = await _apiServices.getRestaurantDetail(restaurantId);
      if (response.error) {
        _detailState = AppErrorState("Failed to post review. Please try again.");
      } else {
        _detailState = AppLoadedState<Restaurant>(response.restaurant);
      }
    } on Exception catch (e) {
      _detailState = AppErrorState("Something went wrong while posting your review.");
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
      notifyListeners();
    }
  }
}
