import '../Repository/MonAnRepository.dart';
import '../Repository/ApiResponse.dart';
import '../Model/MonAnModel.dart';

class MonAnService {
  var monAnRepository;

  MonAnService() {
    this.monAnRepository = MonAnRepository();
  }

  Future<ApiResponse> getAllMonAn({String? chuDeId, String? nguoiTao, String? trangThai}) async {
    return monAnRepository.getAllMonAn(
      chuDeId: chuDeId,
      nguoiTao: nguoiTao,
      trangThai: trangThai,
    );
  }

  Future<ApiResponse> getMonAnById(String id) async {
    return monAnRepository.getMonAnById(id);
  }

  Future<ApiResponse> createMonAn(Map<String, dynamic> monAnData) async {
    return monAnRepository.createMonAn(monAnData);
  }

  Future<ApiResponse> updateMonAn(String id, Map<String, dynamic> monAnData) async {
    return monAnRepository.updateMonAn(id, monAnData);
  }

  Future<ApiResponse> deleteMonAn(String id) async {
    return monAnRepository.deleteMonAn(id);
  }
}

