import 'package:apod_app/network/models/network/network_route.dart' show NetworkRoute;
import 'package:apod_app/network/models/network_models.dart' show Result;

abstract class NetworkRouter {
  Future<Result<T>> fetch<T>(NetworkRoute route);
}