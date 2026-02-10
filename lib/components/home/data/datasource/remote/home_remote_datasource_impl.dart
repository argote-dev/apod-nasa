import 'package:apod_app/common/environment/environment.dart';
import 'package:apod_app/components/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:apod_app/components/home/data/datasource/remote/path/apod_path.dart';
import 'package:apod_app/components/home/data/model/apod_response.dart';
import 'package:apod_app/network/definition/network_definitions.dart';
import 'package:apod_app/network/model/network_models.dart';

final class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final NetworkRouter router;

  const HomeRemoteDataSourceImpl({required this.router});

  @override
  Future<Result<ApodResponse>> getDailyApod() async {
    try {
      final response = await router.fetch<Map<String, dynamic>>(
        NetworkRoute(
          path: ApodPath(),
          method: HttpMethod.get,
          query: {'api_key': Environment.apiKey},
        ),
      );
      return response.map((json) => ApodResponse.fromJson(json));
    } on Exception catch (error) {
      return Result.failure(error);
    }
  }
}
