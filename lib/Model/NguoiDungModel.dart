class NguoiDungModel {
  late String id;
  late String tenDangNhap;
  late String email;
  late String vaiTro;
  late String trangThai;
  late String ngayTao;

  NguoiDungModel({
    required this.id,
    required this.tenDangNhap,
    required this.email,
    required this.vaiTro,
    required this.trangThai,
    required this.ngayTao,
  });

  factory NguoiDungModel.fromJson(Map<String, dynamic> json) {
    return NguoiDungModel(
      id: json['_id'] ?? json['id'] ?? '',
      tenDangNhap: json['tenDangNhap'] ?? '',
      email: json['email'] ?? '',
      vaiTro: json['vaiTro'] ?? 'user',
      trangThai: json['trangThai'] ?? 'active',
      ngayTao: json['ngayTao'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'tenDangNhap': tenDangNhap,
      'email': email,
      'vaiTro': vaiTro,
      'trangThai': trangThai,
      'ngayTao': ngayTao,
    };
  }

  @override
  String toString() {
    return 'NguoiDungModel{id: $id, tenDangNhap: $tenDangNhap, email: $email, vaiTro: $vaiTro}';
  }
}

