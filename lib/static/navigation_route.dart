enum NavigationRoute {
  mainRoute("/main"),
  detailRoute("/detail"),
  reviewRoute("/review");

  const NavigationRoute(this.name);
  final String name;
}
