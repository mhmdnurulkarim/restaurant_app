import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/data/api/api_services.dart';
import 'package:restaurant_app/data/model/restaurant.dart';
import 'package:restaurant_app/data/model/restaurant_respponse.dart';
import 'package:restaurant_app/provider/app_provider.dart';
import 'package:restaurant_app/screen/home/home_screen.dart';
import 'package:restaurant_app/widgets/restaurant_card_widget.dart';

class MockApiServices extends Mock implements ApiServices {}

Widget _wrap(Widget child, ApiServices api) {
  return MaterialApp(
    home: ChangeNotifierProvider(
      create: (_) => AppProvider(api),
      child: child,
    ),
  );
}

Restaurant _dummyResto1() => Restaurant(
  id: '1',
  name: 'Resto Satu',
  description: '',
  city: 'Jakarta',
  address: '',
  pictureId: '14',
  categories: const [],
  menus: Menus(foods: const [], drinks: const []),
  rating: 4.2,
  customerReviews: const [],
  favorite: 0,
);

Restaurant _dummyResto2() => Restaurant(
  id: '2',
  name: 'Melting Pot',
  description: 'Fine dining',
  city: 'Medan',
  address: 'Jl. Mawar',
  pictureId: '14',
  categories: [Category(name: 'Indonesia')],
  menus: Menus(foods: [Category(name: 'Nasi')], drinks: [Category(name: 'Teh')]),
  rating: 4.5,
  customerReviews: const [],
  favorite: 0,
);

void main() {
  late MockApiServices api;

  setUp(() {
    api = MockApiServices();
  });

  testWidgets('Menampilkan loading saat fetch berjalan', (tester) async {
    when(() => api.getRestaurantList())
        .thenAnswer((_) => Future<RestaurantListResponse>.delayed(
      const Duration(seconds: 1),
          () => RestaurantListResponse(
        error: false,
        message: 'ok',
        count: 1,
        restaurants: [_dummyResto1()],
      ),
    ));

    await tester.pumpWidget(_wrap(const HomeScreen(), api));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.byType(RestaurantCard), findsOneWidget);
  });

  testWidgets('Menampilkan list saat sukses', (tester) async {
    when(() => api.getRestaurantList()).thenAnswer(
          (_) async => RestaurantListResponse(
        error: false,
        message: 'ok',
        count: 2,
        restaurants: [_dummyResto1(), _dummyResto2()],
      ),
    );

    await tester.pumpWidget(_wrap(const HomeScreen(), api));
    await tester.pumpAndSettle();

    expect(find.byType(RestaurantCard), findsNWidgets(2));
    expect(find.text('Resto Satu'), findsOneWidget);
    expect(find.text('Resto Dua'), findsOneWidget);
  });

  testWidgets('Menampilkan pesan error saat gagal', (tester) async {
    when(() => api.getRestaurantList()).thenThrow(Exception('network'));

    await tester.pumpWidget(_wrap(const HomeScreen(), api));
    await tester.pumpAndSettle();

    expect(find.textContaining('Something went wrong'), findsOneWidget);
  });
}
