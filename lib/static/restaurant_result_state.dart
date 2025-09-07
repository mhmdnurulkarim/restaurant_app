
sealed class RestaurantResultState<T> {}

class RestaurantNoneState<T> extends RestaurantResultState<T> {}

class RestaurantLoadingState<T> extends RestaurantResultState<T> {}

class RestaurantErrorState<T> extends RestaurantResultState<T> {
  final String error;
  RestaurantErrorState(this.error);
}

class RestaurantLoadedState<T> extends RestaurantResultState<T> {
  final T data;
  RestaurantLoadedState(this.data);
}