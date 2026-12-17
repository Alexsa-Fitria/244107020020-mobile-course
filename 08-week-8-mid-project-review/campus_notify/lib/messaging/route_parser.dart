const String kDefaultRoute = '/';

String routeFromMessage(Map<String, dynamic> data) {
  final route = (data['route'] as String?) ?? kDefaultRoute;
  return route.startsWith('/') ? route : '/$route';
}
