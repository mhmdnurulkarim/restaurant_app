import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

class RestaurantRobot {
  final WidgetTester tester;

  const RestaurantRobot(this.tester);

  final searchField = const ValueKey("search_field");
  final restaurantCard = const ValueKey("restaurant_card");
  final restaurantName = const ValueKey("restaurant_name");
  final restaurantAddress = const ValueKey("restaurant_address");

  Future<void> loadUI(Widget widget) async {
    await tester.pumpWidget(widget);
  }

  Future<void> enterSearchQuery(String query) async {
    final searchFieldFinder = find.byKey(searchField);
    await tester.tap(searchFieldFinder);
    await tester.enterText(searchFieldFinder, query);

  }

  Future<void> tapRestaurantCard() async {
    final restaurantCardFinder = find.byKey(restaurantCard);
    await tester.tap(restaurantCardFinder);
    await tester.pumpAndSettle();
  }

  Future<void> checkResultText(String result) async {
    final resultFinder = find.byKey(restaurantName);
    final resultWidget = tester.widget<Text>(resultFinder);
    expect(resultWidget.data, result);
  }
}
