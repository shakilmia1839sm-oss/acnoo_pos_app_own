import 'package:dio/dio.dart' as dio;

class CustomTimeoutException extends dio.DioException {
  CustomTimeoutException({required dio.RequestOptions requestOptions})
      : super(
          requestOptions: requestOptions,
          error: 'Request Timeout',
          response: dio.Response(
            requestOptions: dio.RequestOptions(
              path: requestOptions.path,
              method: 'POST',
            ),
            data: {'message': 'Request Timeout. Please try again'},
            statusCode: -1, // Set to -1 to indicate a timeout
          ),
        );
}
