import 'package:apod_app/components/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:apod_app/components/home/domain/repository/home_repository.dart';
import 'package:apod_app/components/home/domain/usecase/get_apod/get_daily_apod_usecase.dart';
import 'package:apod_app/components/home/presentation/bloc/home_bloc.dart';
import 'package:apod_app/network/definition/router/network_router.dart';
import 'package:dio/dio.dart';
import 'package:mockito/annotations.dart';

@GenerateMocks([
  NetworkRouter,
  HomeRemoteDataSource,
  HomeRepository,
  GetDailyApodUseCase,
  HomeBloc,
  Dio,
])
void main() {}
