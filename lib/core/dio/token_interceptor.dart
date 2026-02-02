import 'package:dio/dio.dart';

class TokenInterceptor extends Interceptor 
{
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) 
  {
    options.headers['X-Api-Key'] = 'u6IyMxmSmZL1KmBpL4z33spIBdXds9NsHjkIx59G';
    super.onRequest(options, handler);
  }
}