import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/network/model/result/result.dart' show Result;

abstract class GetDailyApodUseCase {
  Future<Result<Apod>> invoke();
}