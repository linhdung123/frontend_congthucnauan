import '../Repository/MonYeuThichRepository.dart';
import '../Repository/ApiResponse.dart';
import '../Model/MonYeuThichModel.dart';

class MonYeuThichService {
  var monYeuThichRepository;

  MonYeuThichService() {
    this.monYeuThichRepository = MonYeuThichRepository();
  }

  Future<ApiResponse> getMonYeuThichByUserId(String userId) async {
    return monYeuThichRepository.getMonYeuThichByUserId(userId);
  }

  Future<ApiResponse> checkMonYeuThich(String userId, String monAnId) async {
    return monYeuThichRepository.checkMonYeuThich(userId, monAnId);
  }

  Future<ApiResponse> addMonYeuThich(String monAnId) async {
    return monYeuThichRepository.addMonYeuThich(monAnId);
  }

  Future<ApiResponse> deleteMonYeuThich(String id) async {
    return monYeuThichRepository.deleteMonYeuThich(id);
  }

  Future<ApiResponse> deleteMonYeuThichByUserAndMon(String userId, String monAnId) async {
    return monYeuThichRepository.deleteMonYeuThichByUserAndMon(userId, monAnId);
  }
}

