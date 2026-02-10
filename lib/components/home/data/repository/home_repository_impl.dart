import 'package:apod_app/components/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:apod_app/components/home/data/mapper/apod_mapper.dart';
import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/components/home/domain/repository/home_repository.dart';
import 'package:apod_app/network/model/result/result.dart';

final class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<Apod>> getDailyApod() async {
    try {
      final response = await remoteDataSource.getDailyApod();
      return response.map((res) => ApodMapper.toDomain(res));
    } on Exception catch (error) {
      return Result.failure(error);
    }
  }
}
