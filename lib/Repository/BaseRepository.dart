import 'package:dio/dio.dart';
import '../Utils.dart';

class BaseRepository {
  static Dio? _dio;

  static Dio get dio {
    if (_dio == null) {
      _dio = Dio(BaseOptions(
        baseUrl: Utils.baseUrl,
        connectTimeout: Duration(seconds: 30),
        receiveTimeout: Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
        },
      ));

      // Interceptor để thêm token vào header
      _dio!.interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) {
          if (Utils.userToken.isNotEmpty) {
            options.headers["Authorization"] = "Bearer ${Utils.userToken}";
            options.headers["x-access-token"] = Utils.userToken;
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          if (error.response?.statusCode == 401) {
            // Unauthorized - clear token
            Utils.userToken = "";
            Utils.userId = "";
            Utils.userRole = "";
            Utils.userName = "";
          }
          return handler.next(error);
        },
      ));
    }
    return _dio!;
  }

  Options getOptions({bool includeAuth = false}) {
    Map<String, String> headers = {
      "Content-Type": "application/json",
    };
    
    if (includeAuth && Utils.userToken.isNotEmpty) {
      headers["Authorization"] = "Bearer ${Utils.userToken}";
      headers["x-access-token"] = Utils.userToken;
    }
    
    return Options(headers: headers);
  }

  void codeErrorHandle(int errorCode) {
    if (errorCode == 401) {
      // Unauthorized - clear token
      Utils.userToken = "";
      Utils.userId = "";
      Utils.userRole = "";
      // Navigate to login if needed
    }
    
  }
}

