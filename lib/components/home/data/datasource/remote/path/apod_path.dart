import 'package:apod_app/network/definition/network_definitions.dart';

final class ApodPath implements Path {
  @override
  String get url => '/planetary/apod';
}