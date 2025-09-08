enum NavigationRoute {
  homeRoute("/home"),
  detailRoute("/detail"),
  reviewRoute("/review");

  const NavigationRoute(this.name);
  final String name;
}
