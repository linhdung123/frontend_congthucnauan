import 'package:dio/dio.dart';
import '../Utils.dart';
import '../Model/MonAnModel.dart';
import 'ApiResponse.dart';
import 'BaseRepository.dart';

class MonAnRepository extends BaseRepository {
  Future<ApiResponse> getAllMonAn({String? chuDeId, String? nguoiTao, String? trangThai}) async {
    try {
      Map<String, dynamic> queryParams = {};
      if (chuDeId != null) queryParams['chuDeId'] = chuDeId;
      if (nguoiTao != null) queryParams['nguoiTao'] = nguoiTao;
      if (trangThai != null) queryParams['trangThai'] = trangThai;

      final response = await BaseRepository.dio.get(
        Utils.getAllMonAnUrl,
        queryParameters: queryParams,
        options: getOptions(),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => (data as List)
              .map((e) => MonAnModel.fromJson(e))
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

  Future<ApiResponse> getMonAnById(String id) async {
    try {
      final response = await BaseRepository.dio.get(
        "${Utils.getMonAnByIdUrl}/$id",
        options: getOptions(),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => MonAnModel.fromJson(data),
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

  Future<ApiResponse> createMonAn(Map<String, dynamic> monAnData) async {
    try {
      final response = await BaseRepository.dio.post(
        Utils.createMonAnUrl,
        data: monAnData,
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => MonAnModel.fromJson(data),
        );
        return apiResponse;
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Tạo món ăn thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Tạo món ăn thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Tạo món ăn thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> updateMonAn(String id, Map<String, dynamic> monAnData) async {
    try {
      final response = await BaseRepository.dio.put(
        "${Utils.updateMonAnUrl}/$id",
        data: monAnData,
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (data) => MonAnModel.fromJson(data),
        );
        return apiResponse;
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Cập nhật món ăn thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Cập nhật món ăn thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Cập nhật món ăn thất bại',
        data: null,
      );
    }
  }

  Future<ApiResponse> deleteMonAn(String id) async {
    try {
      final response = await BaseRepository.dio.delete(
        "${Utils.deleteMonAnUrl}/$id",
        options: getOptions(includeAuth: true),
      );

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(response.data, null);
      }
      
      return ApiResponse(
        success: false,
        message: response.data['message'] ?? 'Xóa món ăn thất bại',
        data: null,
      );
    } catch (e) {
      if (e is DioException) {
        super.codeErrorHandle(e.response?.statusCode ?? 500);
        return ApiResponse(
          success: false,
          message: e.response?.data['message'] ?? 'Xóa món ăn thất bại',
          data: null,
        );
      }
      return ApiResponse(
        success: false,
        message: 'Xóa món ăn thất bại',
        data: null,
      );
    }
  }
}
