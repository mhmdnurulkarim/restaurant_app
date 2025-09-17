import 'dart:convert';

import 'package:restaurant_app/data/model/restaurant.dart';

extension RestaurantDb on Restaurant {
  Map<String, dynamic> toDbMap() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "city": city,
      "address": address,
      "pictureId": pictureId,
      "categories": jsonEncode(categories.map((e) => e.toJson()).toList()),
      "menus": jsonEncode(menus.toJson()),
      "rating": rating,
      "customerReviews": jsonEncode(
        customerReviews.map((e) => e.toJson()).toList(),
      ),
      "favorite": favorite,
    };
  }

  static Restaurant fromDbMap(Map<String, Object?> row) {
    final categoriesJson = row['categories'] as String? ?? '[]';
    final menusJson = row['menus'] as String? ?? '{}';
    final reviewsJson = row['customerReviews'] as String? ?? '[]';

    return Restaurant(
      id: row['id'] as String,
      name: row['name'] as String,
      description: row['description'] as String,
      city: row['city'] as String,
      address: row['address'] as String,
      pictureId: row['pictureId'] as String,
      categories: (jsonDecode(categoriesJson) as List)
          .map((x) => Category.fromJson(x as Map<String, dynamic>))
          .toList(),
      menus: Menus.fromJson(jsonDecode(menusJson) as Map<String, dynamic>),
      customerReviews: (jsonDecode(reviewsJson) as List)
          .map((x) => CustomerReview.fromJson(x as Map<String, dynamic>))
          .toList(),
      rating: (row['rating'] as num?)?.toDouble() ?? 0.0,
      favorite: (row['favorite'] as int?) ?? 0,
    );
  }
}
