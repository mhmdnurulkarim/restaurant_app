import 'package:restaurant_app/data/model/restaurant.dart';

Restaurant dummyResto1() => Restaurant(
  id: 'rqdv5juczeskfw1e867',
  name: 'Melting Pot',
  description: 'Fine dining',
  city: 'Medan',
  address: 'Jl. Mawar',
  pictureId: '14',
  categories: [Category(name: 'Indonesia')],
  menu: Menu(
    foods: [Category(name: 'Nasi')],
    drinks: [Category(name: 'Teh')],
  ),
  rating: 4.5,
  customerReview: const [],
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
  menu: Menu(
    foods: [Category(name: 'Nasi')],
    drinks: [Category(name: 'Teh')],
  ),
  rating: 4.0,
  customerReview: const [],
  favorite: 0,
);