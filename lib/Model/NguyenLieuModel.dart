class NguyenLieuModel {
  late String ten;
  late String soLuong;

  NguyenLieuModel({
    required this.ten,
    required this.soLuong,
  });

  factory NguyenLieuModel.fromJson(Map<String, dynamic> json) {
    return NguyenLieuModel(
      ten: json['ten'] ?? '',
      soLuong: json['soLuong'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ten': ten,
      'soLuong': soLuong,
    };
  }
}

