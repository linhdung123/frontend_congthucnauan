import 'NguyenLieuModel.dart';
import 'HuongDanModel.dart';
import 'ChuDeModel.dart';
import 'NguoiDungModel.dart';

class MonAnModel {
  late String id;
  late String tenMon;
  late String moTa;
  late String? hinhAnh;
  late String? videoHuongDan;
  late ChuDeModel? chuDe;
  late NguoiDungModel? nguoiTao;
  late List<NguyenLieuModel> nguyenLieu;
  late List<HuongDanModel> huongDan;
  late String trangThai;
  late String ngayTao;

  MonAnModel({
    required this.id,
    required this.tenMon,
    required this.moTa,
    this.hinhAnh,
    this.videoHuongDan,
    this.chuDe,
    this.nguoiTao,
    required this.nguyenLieu,
    required this.huongDan,
    required this.trangThai,
    required this.ngayTao,
  });

  factory MonAnModel.fromJson(Map<String, dynamic> json) {
    return MonAnModel(
      id: json['_id'] ?? json['id'] ?? '',
      tenMon: json['tenMon'] ?? '',
      moTa: json['moTa'] ?? '',
      hinhAnh: json['hinhAnh'],
      videoHuongDan: json['videoHuongDan'],
      chuDe: json['chuDeId'] != null
          ? (json['chuDeId'] is Map
              ? ChuDeModel.fromJson(json['chuDeId'])
              : null)
          : null,
      nguoiTao: json['nguoiTao'] != null
          ? (json['nguoiTao'] is Map
              ? NguoiDungModel.fromJson(json['nguoiTao'])
              : null)
          : null,
      nguyenLieu: json['nguyenLieu'] != null
          ? (json['nguyenLieu'] as List)
              .map((e) => NguyenLieuModel.fromJson(e))
              .toList()
          : [],
      huongDan: json['huongDan'] != null
          ? (json['huongDan'] as List)
              .map((e) => HuongDanModel.fromJson(e))
              .toList()
          : [],
      trangThai: json['trangThai'] ?? 'active',
      ngayTao: json['ngayTao'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'tenMon': tenMon,
      'moTa': moTa,
      'hinhAnh': hinhAnh,
      'videoHuongDan': videoHuongDan,
      'chuDeId': chuDe?.id,
      'nguoiTao': nguoiTao?.id,
      'nguyenLieu': nguyenLieu.map((e) => e.toJson()).toList(),
      'huongDan': huongDan.map((e) => e.toJson()).toList(),
      'trangThai': trangThai,
      'ngayTao': ngayTao,
    };
  }

  @override
  String toString() {
    return 'MonAnModel{id: $id, tenMon: $tenMon, chuDe: ${chuDe?.tenChuDe}}';
  }
}

