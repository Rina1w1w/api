import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../dio/dio_client.dart';
import '../../data/repositories/fact_repository_impl.dart';
import '../../domain/repositories/fact_repository.dart';

final sl = GetIt.instance;

void initDI() 
{
  sl.registerLazySingleton<Dio>(() => DioClient.create());
  sl.registerLazySingleton<FactRepository>(
    () => FactRepositoryImpl(sl()),
  );
}