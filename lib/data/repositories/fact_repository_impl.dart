import 'package:dio/dio.dart';
import '../../domain/entities/fact.dart';
import '../../domain/repositories/fact_repository.dart';
import '../models/fact_model.dart';

class FactRepositoryImpl implements FactRepository 
{
  final Dio dio;

  FactRepositoryImpl(this.dio);

  @override
  Future<Fact> getFact() async 
  {
    final response = await dio.get
    (
      'https://api.api-ninjas.com/v1/facts',
    );
    return FactModel.fromJson(response.data[0]);
  }
}