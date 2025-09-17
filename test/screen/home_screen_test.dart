import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/data/api/api_services.dart';
import 'package:restaurant_app/data/model/restaurant.dart';
import 'package:restaurant_app/data/model/restaurant_response.dart';
import 'package:restaurant_app/provider/app_provider.dart';
import 'package:restaurant_app/screen/home/home_screen.dart';

class MockApiServices extends Mock implements ApiServices {}

Restaurant dummyResto1() => Restaurant(
  id: 'rqdv5juczeskfw1e867',
  name: 'Melting Pot',
  description: 'Fine dining',
  city: 'Medan',
  address: 'Jl. Mawar',
  pictureId: '14',
  categories: [Category(name: 'Indonesia')],
  menus: Menus(
    foods: [Category(name: 'Nasi')],
    drinks: [Category(name: 'Teh')],
  ),
  rating: 4.5,
  customerReviews: const [],
  favorite: 0,
);

Restaurant dummyResto2() => Restaurant(
  id: 's1knt6za9kkfw1e867',
  name: 'Kafe Kita',
  description: 'Fine dining',
  city: 'Gorontalo',
  address: 'Jl. Mawar',
  pictureId: '25',
  categories: [Category(name: 'Indonesia')],
  menus: Menus(
    foods: [Category(name: 'Nasi')],
    drinks: [Category(name: 'Teh')],
  ),
  rating: 4.0,
  customerReviews: const [],
  favorite: 0,
);

Widget _wrap(Widget child, ApiServices api) {
  return MaterialApp(
    home: ChangeNotifierProvider(create: (_) => AppProvider(api), child: child),
  );
}

void main() {
  late MockApiServices api;

  setUp(() {
    api = MockApiServices();
  });

  testWidgets('Menampilkan list saat sukses', (tester) async {
    when(() => api.getRestaurantList()).thenAnswer(
      (_) async => RestaurantListResponse(
        error: false,
        message: 'success',
        count: 2,
        restaurants: [dummyResto1(), dummyResto2()],
      ),
    );

    await tester.pumpWidget(_wrap(const HomeScreen(), api));
    await tester.pumpAndSettle();

    expect(find.text('Melting Pot'), findsOneWidget);
    expect(find.text('Kafe Kita'), findsOneWidget);
  });

  testWidgets('Search dengan onChanged (debounce)', (tester) async {
    when(() => api.getRestaurantList()).thenAnswer(
      (_) async => RestaurantListResponse(
        error: false,
        message: 'success',
        count: 2,
        restaurants: [dummyResto1(), dummyResto2()],
      ),
    );
    when(() => api.getRestaurantSearch('kafe')).thenAnswer(
      (_) async => RestaurantSearchResponse(
        error: false,
        founded: 1,
        restaurants: [dummyResto2()],
      ),
    );

    await tester.pumpWidget(_wrap(const HomeScreen(), api));
    await tester.pumpAndSettle();

    final field = find.byType(TextField);
    await tester.enterText(field, 'kafe');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text('Kafe Kita'), findsOneWidget);
    expect(find.text('Melting Pot'), findsNothing);
  });

  testWidgets('Kosongkan query kembali ke daftar default', (tester) async {
    when(() => api.getRestaurantList()).thenAnswer(
      (_) async => RestaurantListResponse(
        error: false,
        message: 'success',
        count: 2,
        restaurants: [dummyResto1(), dummyResto2()],
      ),
    );
    when(() => api.getRestaurantSearch('kafe')).thenAnswer(
      (_) async => RestaurantSearchResponse(
        error: false,
        founded: 1,
        restaurants: [dummyResto2()],
      ),
    );

    await tester.pumpWidget(_wrap(const HomeScreen(), api));
    await tester.pumpAndSettle();

    final field = find.byType(TextField);
    await tester.enterText(field, 'kafe');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Kafe Kita'), findsOneWidget);

    await tester.enterText(field, '');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Melting Pot'), findsOneWidget);
    expect(find.text('Kafe Kita'), findsOneWidget);
  });

  testWidgets('Search dengan onSubmitted', (tester) async {
    when(() => api.getRestaurantList()).thenAnswer(
      (_) async => RestaurantListResponse(
        error: false,
        message: 'success',
        count: 2,
        restaurants: [dummyResto1(), dummyResto2()],
      ),
    );
    when(() => api.getRestaurantSearch('medan')).thenAnswer(
      (_) async => RestaurantSearchResponse(
        error: false,
        founded: 1,
        restaurants: [dummyResto1()],
      ),
    );

    await tester.pumpWidget(_wrap(const HomeScreen(), api));
    await tester.pumpAndSettle();

    final field = find.byType(TextField);
    await tester.enterText(field, 'medan');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(find.text('Melting Pot'), findsOneWidget);
    expect(find.text('Kafe Kita'), findsNothing);
  });
}
