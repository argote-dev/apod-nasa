import 'package:apod_app/network/dio_router.dart';
import 'package:apod_app/network/definition/network_definitions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final networkRouterProvider = Provider<NetworkRouter>((ref) {
  return DioRouter();
});
