sealed class AppResultState<T> {}

class AppNoneState<T> extends AppResultState<T> {}

class AppLoadingState<T> extends AppResultState<T> {}

class AppErrorState<T> extends AppResultState<T> {
  final String error;
  AppErrorState(this.error);
}

class AppLoadedState<T> extends AppResultState<T> {
  final T data;
  AppLoadedState(this.data);
}
