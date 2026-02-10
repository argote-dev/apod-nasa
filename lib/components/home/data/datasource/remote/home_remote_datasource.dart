import 'package:apod_app/components/home/data/model/apod_response.dart';
import 'package:apod_app/network/model/result/result.dart';

abstract class HomeRemoteDataSource {
  Future<Result<ApodResponse>> getDailyApod();
}