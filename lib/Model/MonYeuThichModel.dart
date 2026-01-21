import 'MonAnModel.dart';
import 'NguoiDungModel.dart';

class MonYeuThichModel {
  late String id;
  late NguoiDungModel? nguoiDung;
  late MonAnModel? monAn;
  late String ngayLuu;

  MonYeuThichModel({
    required this.id,
    this.nguoiDung,
    this.monAn,
    required this.ngayLuu,
  });

  factory MonYeuThichModel.fromJson(Map<String, dynamic> json) {
    return MonYeuThichModel(
      id: json['_id'] ?? json['id'] ?? '',
      nguoiDung: json['nguoiDungId'] != null
          ? (json['nguoiDungId'] is Map
              ? NguoiDungModel.fromJson(json['nguoiDungId'])
              : null)
          : null,
      monAn: json['monAnId'] != null
          ? (json['monAnId'] is Map
              ? MonAnModel.fromJson(json['monAnId'])
              : null)
          : null,
      ngayLuu: json['ngayLuu'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'nguoiDungId': nguoiDung?.id,
      'monAnId': monAn?.id,
      'ngayLuu': ngayLuu,
    };
  }

  @override
  String toString() {
    return 'MonYeuThichModel{id: $id, monAn: ${monAn?.tenMon}}';
  }
}

