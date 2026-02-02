import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'token_interceptor.dart';

class DioClient 
{
  static Dio create() 
  {
    final dio = Dio();
    dio.interceptors.add(TokenInterceptor());
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        responseBody: true,
      ),
    );
    return dio;
  }
}