import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

import 'package:restaurant_app/data/api/api_services.dart';
import 'package:restaurant_app/data/model/restaurant.dart';
import 'package:restaurant_app/data/model/restaurant_respponse.dart';
import 'package:restaurant_app/provider/app_provider.dart';
import 'package:restaurant_app/screen/home/home_screen.dart';

class MockApiServices extends Mock implements ApiServices {}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Integration: Home -> tampilkan list', () {
    testWidgets('Memuat dan menampilkan 1 item', (tester) async {
      final api = MockApiServices();

      final resto = Restaurant(
        id: 'x1',
        name: 'Integration Resto',
        description: '',
        city: 'Bandung',
        address: '',
        pictureId: '1',
        categories: const [],
        menus: Menus(foods: const [], drinks: const []),
        rating: 4.0,
        customerReviews: const [],
        favorite: 0,
      );

      when(() => api.getRestaurantList()).thenAnswer(
            (_) async => RestaurantListResponse(
          error: false,
          message: 'ok',
          count: 1,
          restaurants: [resto],
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider(
            create: (_) => AppProvider(api),
            child: const HomeScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('Integration Resto'), findsOneWidget);
    });
  });
}
