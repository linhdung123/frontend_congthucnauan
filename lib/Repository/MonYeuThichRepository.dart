import 'package:dio/dio.dart';
import '../Utils.dart';
import '../Model/MonYeuThichModel.dart';
import 'ApiResponse.dart';
import 'BaseRepository.dart';

class MonYeuThichRepository extends BaseRepository {
  Future<ApiResponse> getMonYeuThichByUserId(String userId) async {
    try {
      final response = await BaseRepository.dio.get(
        "${Utils.getMonYeuThichByUserIdUrl}/$userId",
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => (data as List)
              .map((e) => MonYeuThichModel.fromJson(e))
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

  Future<ApiResponse> checkMonYeuThich(String userId, String monAnId) async {
    try {
      final response = await BaseRepository.dio.get(
        "${Utils.checkMonYeuThichUrl}/$userId/$monAnId",
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(response.data, null);
      }
      
      return ApiResponse(success: false, message: "", data: null);
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
      }
      return ApiResponse(success: false, message: "", data: null);
    }
  }

  Future<ApiResponse> addMonYeuThich(String monAnId) async {
    try {
      final response = await BaseRepository.dio.post(
        Utils.addMonYeuThichUrl,
        data: {
          'monAnId': monAnId,
        },
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => MonYeuThichModel.fromJson(data),
        );
        return apiResponse;
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Thêm món yêu thích thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Thêm món yêu thích thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Thêm món yêu thích thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> deleteMonYeuThich(String id) async {
    try {
      final response = await BaseRepository.dio.delete(
        "${Utils.deleteMonYeuThichUrl}/$id",
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(response.data, null);
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Xóa món yêu thích thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Xóa món yêu thích thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Xóa món yêu thích thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> deleteMonYeuThichByUserAndMon(String userId, String monAnId) async {
    try {
      final response = await BaseRepository.dio.delete(
        "${Utils.deleteMonYeuThichByUserAndMonUrl}/$userId/mon/$monAnId",
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(response.data, null);
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Xóa món yêu thích thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Xóa món yêu thích thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Xóa món yêu thích thất bại',
        data: null,
      );
    }
  }
}
