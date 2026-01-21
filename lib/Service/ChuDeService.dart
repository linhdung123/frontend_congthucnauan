import '../Repository/ChuDeRepository.dart';
import '../Repository/ApiResponse.dart';
import '../Model/ChuDeModel.dart';

class ChuDeService {
  var chuDeRepository;

  ChuDeService() {
    this.chuDeRepository = ChuDeRepository();
  }

  Future<ApiResponse> getAllChuDe() async {
    return chuDeRepository.getAllChuDe();
  }

  Future<ApiResponse> getChuDeById(String id) async {
    return chuDeRepository.getChuDeById(id);
  }

  Future<ApiResponse> createChuDe(String tenChuDe, String moTa) async {
    return chuDeRepository.createChuDe(tenChuDe, moTa);
  }

  Future<ApiResponse> updateChuDe(String id, String tenChuDe, String moTa) async {
    return chuDeRepository.updateChuDe(id, tenChuDe, moTa);
  }

  Future<ApiResponse> deleteChuDe(String id) async {
    return chuDeRepository.deleteChuDe(id);
  }
}

