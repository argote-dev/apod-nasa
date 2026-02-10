import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/components/home/domain/repository/home_repository.dart';
import 'package:apod_app/components/home/domain/usecase/get_apod/get_daily_apod_usecase.dart';
import 'package:apod_app/network/model/result/result.dart';

final class GetDailyApodUseCaseImp implements GetDailyApodUseCase {
  final HomeRepository repository;

  GetDailyApodUseCaseImp({required this.repository});

  @override
  Future<Result<Apod>> invoke() async {
    return await repository.getDailyApod();
  }
}
