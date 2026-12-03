import 'package:dio/dio.dart';

/// One shared Dio instance with the API base URL in a single place.
class ApiClient {
  static const String baseUrl = 'https://talabat639.runasp.net/api';

  static final Dio dio = Dio(BaseOptions(baseUrl: baseUrl));
}
