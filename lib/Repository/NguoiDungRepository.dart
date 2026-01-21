import 'package:dio/dio.dart';
import '../Utils.dart';
import '../Model/NguoiDungModel.dart';
import 'ApiResponse.dart';
import 'BaseRepository.dart';

class NguoiDungRepository extends BaseRepository {
  Future<ApiResponse> login(String tenDangNhap, String matKhau) async {
    try {
      final response = await BaseRepository.dio.post(
        Utils.loginUrl,
        data: {
          'tenDangNhap': tenDangNhap,
          'matKhau': matKhau,
        },
        options: getOptions(),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => NguoiDungModel.fromJson(data),
        );
        
        // Lưu token nếu có
        if (apiResponse.token != null) {
          Utils.userToken = apiResponse.token!;
        }
        if (apiResponse.data != null) {
          Utils.userId = apiResponse.data!.id;
          Utils.userRole = apiResponse.data!.vaiTro;
          Utils.userName = apiResponse.data!.tenDangNhap;
        }
        
        return apiResponse;
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Đăng nhập thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Đăng nhập thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Đăng nhập thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> register(String tenDangNhap, String email, String matKhau) async {
    try {
      final response = await BaseRepository.dio.post(
        Utils.registerUrl,
        data: {
          'tenDangNhap': tenDangNhap,
          'email': email,
          'matKhau': matKhau,
        },
        options: getOptions(),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => NguoiDungModel.fromJson(data),
        );
        
        if (apiResponse.token != null) {
          Utils.userToken = apiResponse.token!;
        }
        if (apiResponse.data != null) {
          Utils.userId = apiResponse.data!.id;
          Utils.userRole = apiResponse.data!.vaiTro;
          Utils.userName = apiResponse.data!.tenDangNhap;
        }
        
        return apiResponse;
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Đăng ký thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Đăng ký thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Đăng ký thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> getAllNguoiDung() async {
    try {
      final response = await BaseRepository.dio.get(
        Utils.getAllNguoiDungUrl,
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => (data as List)
              .map((e) => NguoiDungModel.fromJson(e))
              .toList(),
        );
        return apiResponse;
      }
      
      return ApiResponse(success: false, message: "", data: null);
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
      }
      return ApiResponse(success: false, message: "", data: null);
    }
  }

  Future<ApiResponse> getNguoiDungById(String id) async {
    try {
      final response = await BaseRepository.dio.get(
        "${Utils.getNguoiDungByIdUrl}/$id",
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => NguoiDungModel.fromJson(data),
        );
        return apiResponse;
      }
      
      return ApiResponse(success: false, message: "", data: null);
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
      }
      return ApiResponse(success: false, message: "", data: null);
    }
  }
}

