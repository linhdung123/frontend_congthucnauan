class ChuDeModel {
  late String id;
  late String tenChuDe;
  late String moTa;
  late String ngayTao;

  ChuDeModel({
    required this.id,
    required this.tenChuDe,
    required this.moTa,
    required this.ngayTao,
  });

  factory ChuDeModel.fromJson(Map<String, dynamic> json) {
    return ChuDeModel(
      id: json['_id'] ?? json['id'] ?? '',
      tenChuDe: json['tenChuDe'] ?? '',
      moTa: json['moTa'] ?? '',
      ngayTao: json['ngayTao'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'tenChuDe': tenChuDe,
      'moTa': moTa,
      'ngayTao': ngayTao,
    };
  }

  @override
  String toString() {
    return 'ChuDeModel{id: $id, tenChuDe: $tenChuDe, moTa: $moTa}';
  }
}

