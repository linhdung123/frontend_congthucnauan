class HuongDanModel {
  late int buoc;
  late String moTa;
  late String? hinhAnh;

  HuongDanModel({
    required this.buoc,
    required this.moTa,
    this.hinhAnh,
  });

  factory HuongDanModel.fromJson(Map<String, dynamic> json) {
    return HuongDanModel(
      buoc: json['buoc'] ?? 0,
      moTa: json['moTa'] ?? '',
      hinhAnh: json['hinhAnh'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'buoc': buoc,
      'moTa': moTa,
      'hinhAnh': hinhAnh,
    };
  }
}

