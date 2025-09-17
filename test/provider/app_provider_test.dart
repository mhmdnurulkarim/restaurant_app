import 'package:mocktail/mocktail.dart';
import 'package:restaurant_app/data/api/api_services.dart';
import 'package:restaurant_app/data/model/restaurant.dart';
import 'package:restaurant_app/data/model/restaurant_response.dart';
import 'package:restaurant_app/provider/app_provider.dart';
import 'package:restaurant_app/utils/app_result_state.dart';
import 'package:test/test.dart';

import '../dummy_restaurant.dart';

class MockApiServices extends Mock implements ApiServices {}

void main() {
  late MockApiServices api;
  late AppProvider provider;

  setUp(() {
    api = MockApiServices();
    provider = AppProvider(api);
  });

  group('AppProvider.fetchRestaurantList', () {
    test('State awal harus AppNoneState', () {
      expect(provider.listState, isA<AppNoneState<List<Restaurant>>>());
    });

    test('Berhasil: mengembalikan daftar restoran', () async {
      final listResponse = RestaurantListResponse(
        error: false,
        message: 'success',
        count: 1,
        restaurants: [dummyResto1()],
      );

      when(() => api.getRestaurantList()).thenAnswer((_) async => listResponse);

      await provider.fetchRestaurantList();

      expect(provider.listState, isA<AppLoadedState<List<Restaurant>>>());
      final data =
          (provider.listState as AppLoadedState<List<Restaurant>>).data;
      expect(data.length, 1);
      expect(data.first.name, 'Melting Pot');
    });

    test('Gagal: API mengembalikan error=true', () async {
      final listResponse = RestaurantListResponse(
        error: true,
        message: 'server error',
        count: 0,
        restaurants: const [],
      );

      when(() => api.getRestaurantList()).thenAnswer((_) async => listResponse);

      await provider.fetchRestaurantList();

      expect(provider.listState, isA<AppErrorState<List<Restaurant>>>());
    });

    test('Gagal: API throw exception', () async {
      when(() => api.getRestaurantList()).thenThrow(Exception('network'));

      await provider.fetchRestaurantList();

      expect(provider.listState, isA<AppErrorState<List<Restaurant>>>());
    });
  });
}
