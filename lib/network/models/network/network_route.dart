import 'package:apod_app/network/definitions/network_definitions.dart' show Path;
import 'package:apod_app/network/models/http/http_method.dart';

class NetworkRoute {
  final Path path;
  final HttpMethod method;
  final Map<String, dynamic>? headers;
  final Map<String, dynamic>? query;
  final Object? body;

  NetworkRoute({
    required this.path,
    required this.method,
    this.headers,
    this.query,
    this.body,
  });
}
