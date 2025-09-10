import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:restaurant_app/data/api/api_services.dart';

import '../data/model/restaurant.dart';
import '../static/restaurant_result_state.dart';

class RestaurantProvider extends ChangeNotifier {
  final ApiServices _apiServices;

  RestaurantProvider(this._apiServices);

  RestaurantResultState<List<Restaurant>> _listState =
      RestaurantNoneState<List<Restaurant>>();

  RestaurantResultState<List<Restaurant>> get listState => _listState;

  RestaurantResultState<Restaurant> _detailState =
      RestaurantNoneState<Restaurant>();

  RestaurantResultState<Restaurant> get detailState => _detailState;

  Future<void> fetchRestaurantList() async {
    try {
      _listState = RestaurantLoadingState<List<Restaurant>>();
      notifyListeners();

      final response = await _apiServices.getRestaurantList();

      if (response.error) {
        _detailState = RestaurantErrorState("Failed to load restaurant list. Please try again later.");
        notifyListeners();
      } else {
        _listState = RestaurantLoadedState<List<Restaurant>>(
          response.restaurants,
        );
        notifyListeners();
      }
    } on Exception catch (e) {
      _detailState = RestaurantErrorState("Something went wrong while loading restaurants. Please check your connection.");
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> fetchRestaurantDetail(String restaurantId) async {
    try {
      _detailState = RestaurantLoadingState<Restaurant>();
      notifyListeners();

      final response = await _apiServices.getRestaurantDetail(restaurantId);

      if (response.error) {
        _detailState = RestaurantErrorState("Failed to load restaurant details. Please try again.");
        notifyListeners();
      } else {
        _detailState = RestaurantLoadedState<Restaurant>(response.restaurant);
        notifyListeners();
      }
    } on Exception catch (e) {
      _detailState = RestaurantErrorState("Something went wrong while fetching restaurant details.");
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
      notifyListeners();
    }
  }

  Future<void> searchRestaurant(String query) async {
    try {
      _listState = RestaurantLoadingState<List<Restaurant>>();
      notifyListeners();

      final response = await _apiServices.getRestaurantSearch(query);

      _listState = RestaurantLoadedState<List<Restaurant>>(
        response.restaurants,
      );
      notifyListeners();

      notifyListeners();
    } catch (e) {
      _detailState = RestaurantErrorState("Failed to search restaurants. Please try again.");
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

      _detailState = RestaurantLoadingState<Restaurant>();
      notifyListeners();

      final response = await _apiServices.getRestaurantDetail(restaurantId);
      if (response.error) {
        _detailState = RestaurantErrorState("Failed to post review. Please try again.");
      } else {
        _detailState = RestaurantLoadedState<Restaurant>(response.restaurant);
      }
    } on Exception catch (e) {
      _detailState = RestaurantErrorState("Something went wrong while posting your review.");
      log(e.toString(), name: "ERROR_RestaurantProvider", level: 1000);
      notifyListeners();
    }
  }
}
