enum NavigationRoute {
  mainRoute("/main"),
  detailRoute("/detail"),
  reviewRoute("/review"),
  notifRoute("/notif");

  const NavigationRoute(this.name);
  final String name;
}
