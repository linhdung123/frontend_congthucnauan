import '../Repository/NguoiDungRepository.dart';
import '../Repository/ApiResponse.dart';
import '../Model/NguoiDungModel.dart';

class NguoiDungService {
  var nguoiDungRepository;

  NguoiDungService() {
    this.nguoiDungRepository = NguoiDungRepository();
  }

  Future<ApiResponse> login(String tenDangNhap, String matKhau) async {
    return nguoiDungRepository.login(tenDangNhap, matKhau);
  }

  Future<ApiResponse> register(String tenDangNhap, String email, String matKhau) async {
    return nguoiDungRepository.register(tenDangNhap, email, matKhau);
  }

  Future<ApiResponse> getAllNguoiDung() async {
    return nguoiDungRepository.getAllNguoiDung();
  }

  Future<ApiResponse> getNguoiDungById(String id) async {
    return nguoiDungRepository.getNguoiDungById(id);
  }
}

