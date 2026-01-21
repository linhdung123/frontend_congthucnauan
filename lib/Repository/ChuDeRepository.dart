import 'package:dio/dio.dart';
import '../Utils.dart';
import '../Model/ChuDeModel.dart';
import 'ApiResponse.dart';
import 'BaseRepository.dart';

class ChuDeRepository extends BaseRepository {
  Future<ApiResponse> getAllChuDe() async {
    try {
      final response = await BaseRepository.dio.get(
        Utils.getAllChuDeUrl,
        options: getOptions(),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => (data as List)
              .map((e) => ChuDeModel.fromJson(e))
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

  Future<ApiResponse> getChuDeById(String id) async {
    try {
      final response = await BaseRepository.dio.get(
        "${Utils.getChuDeByIdUrl}/$id",
        options: getOptions(),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => ChuDeModel.fromJson(data),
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

  Future<ApiResponse> createChuDe(String tenChuDe, String moTa) async {
    try {
      final response = await BaseRepository.dio.post(
        Utils.createChuDeUrl,
        data: {
          'tenChuDe': tenChuDe,
          'moTa': moTa,
        },
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => ChuDeModel.fromJson(data),
        );
        return apiResponse;
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Tạo chủ đề thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Tạo chủ đề thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Tạo chủ đề thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> updateChuDe(String id, String tenChuDe, String moTa) async {
    try {
      final response = await BaseRepository.dio.put(
        "${Utils.updateChuDeUrl}/$id",
        data: {
          'tenChuDe': tenChuDe,
          'moTa': moTa,
        },
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => ChuDeModel.fromJson(data),
        );
        return apiResponse;
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Cập nhật chủ đề thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Cập nhật chủ đề thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Cập nhật chủ đề thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> deleteChuDe(String id) async {
    try {
      final response = await BaseRepository.dio.delete(
        "${Utils.deleteChuDeUrl}/$id",
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(response.data, null);
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Xóa chủ đề thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Xóa chủ đề thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Xóa chủ đề thất bại',
        data: null,
      );
    }
  }
}
