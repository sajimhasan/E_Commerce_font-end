import 'package:jwt_decode/jwt_decode.dart';

List<String> getRolesFromJwt(String jwt) {
  try {
    final Map<String, dynamic> payload = Jwt.parseJwt(jwt);
    // Common places for roles: "roles", "authorities", or inside "scope"
    if (payload.containsKey('roles')) {
      final roles = payload['roles'];
      if (roles is List) return roles.map((e) => e.toString()).toList();
      if (roles is String) return [roles];
    }
    if (payload.containsKey('authorities')) {
      final a = payload['authorities'];
      if (a is List) return a.map((e) => e.toString()).toList();
    }
    if (payload.containsKey('scope')) {
      final scope = payload['scope'];
      if (scope is String) return scope.split(' ');
    }
  } catch (_) {}
  return [];
}