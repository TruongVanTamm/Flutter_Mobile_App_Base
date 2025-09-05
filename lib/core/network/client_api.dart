import 'package:dio/dio.dart';
import 'package:easychinese_app/core/utils/common.dart';
import 'package:flutter/widgets.dart';

class ClientApi {
  static Dio? _dio;
  static final String _baseUrl = getEnv('API_BASE_URL');

  static final baseOptions = BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(minutes: 1),
  );

  ClientApi._();

  static void _initDio() {
    _dio = Dio(baseOptions);
    _dio!.interceptors.add(LoggingInterceptor());
  }

  static void initDebugDio({String? ipPartNumber}) {
    String debugBaseUrl;

    if (ipPartNumber == null || ipPartNumber.isEmpty) {
      debugBaseUrl = _baseUrl;
    } else {
      debugBaseUrl = 'http://192.168.1.$ipPartNumber:5101';
    }

    _dio = Dio(
      BaseOptions(
        baseUrl: debugBaseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(minutes: 1),
      ),
    );
    _dio!.interceptors.add(LoggingInterceptor());
  }

  static Dio get dio {
    if (_dio == null) {
      _initDio();
    }

    return _dio!;
  }
}

class LoggingInterceptor extends Interceptor {
  static int _requestCount = 0;
  static final Map<int, DateTime> _requestTime = {};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _requestCount++;
    _requestTime[_requestCount] = DateTime.now();

    options.extra['requestCount'] = _requestCount;
    debugPrint(
      '#$_requestCount - REQUEST[${options.method}] => PATH: ${options.path}',
    );
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    int? durationMiliseconds;
    final countOfRequest = response.requestOptions.extra['requestCount'];
    final requestTime = _requestTime[countOfRequest];

    if (requestTime != null) {
      durationMiliseconds =
          DateTime.now().difference(requestTime).inMilliseconds;
    }

    final responseData = response.data;
    if (responseData is Map<String, dynamic> && responseData['data'] != null) {
      response.data = responseData['data'];
    }

    debugPrint(
      '#$countOfRequest - RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path} - ${durationMiliseconds.toString()} ms',
    );
    super.onResponse(response, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.cancel) {
      debugPrint(
        'CANCELED[${err.requestOptions.method}] => PATH: ${err.requestOptions.path}',
      );
    } else {
      int? durationMiliseconds;
      final countOfRequest = err.requestOptions.extra['requestCount'];
      final requestTime = _requestTime[countOfRequest];

      if (requestTime != null) {
        durationMiliseconds =
            DateTime.now().difference(requestTime).inMilliseconds;
      }

      debugPrint(
        'ERROR[${err.response?.statusCode ?? err.type}] => PATH: ${err.requestOptions.path} - ${durationMiliseconds.toString()} ms',
      );
      debugPrint('ERROR URL: ${err.requestOptions.uri}');
      debugPrint('ERROR Response: ${err.response?.data}');
    }
    super.onError(err, handler);
  }
}
