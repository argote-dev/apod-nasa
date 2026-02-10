import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/network/model/result/result.dart';

abstract class HomeRepository {
  Future<Result<Apod>> getDailyApod();
}