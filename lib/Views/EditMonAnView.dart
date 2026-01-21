import 'package:flutter/material.dart';
import '../Service/MonAnService.dart';
import '../Service/ChuDeService.dart';
import '../Model/ChuDeModel.dart';
import '../Model/MonAnModel.dart';
import '../Model/NguyenLieuModel.dart';
import '../Model/HuongDanModel.dart';
import '../Utils.dart';

class EditMonAnView extends StatefulWidget {
  final String monAnId;

  EditMonAnView({required this.monAnId});

  @override
  _EditMonAnViewState createState() => _EditMonAnViewState();
}

class _EditMonAnViewState extends State<EditMonAnView> {
  final _formKey = GlobalKey<FormState>();
  final _tenMonController = TextEditingController();
  final _moTaController = TextEditingController();
  final _hinhAnhController = TextEditingController();
  final _videoHuongDanController = TextEditingController();
  
  final _monAnService = MonAnService();
  final _chuDeService = ChuDeService();
  
  List<ChuDeModel> _chuDeList = [];
  String? _selectedChuDeId;
  bool _isLoading = false;
  bool _isLoadingChuDe = true;
  bool _isLoadingData = true;
  
  List<NguyenLieuItem> _nguyenLieuList = [];
  List<HuongDanItem> _huongDanList = [];

  @override
  void initState() {
    super.initState();
    _loadChuDe();
    _loadMonAnData();
  }

  Future<void> _loadChuDe() async {
    final response = await _chuDeService.getAllChuDe();
    if (response.success && response.data != null) {
      setState(() {
        _chuDeList = response.data as List<ChuDeModel>;
        _isLoadingChuDe = false;
      });
    } else {
      setState(() {
        _isLoadingChuDe = false;
      });
    }
  }

  Future<void> _loadMonAnData() async {
    final response = await _monAnService.getMonAnById(widget.monAnId);
    if (response.success && response.data != null) {
      MonAnModel monAn = response.data as MonAnModel;
      
      setState(() {
        _tenMonController.text = monAn.tenMon;
        _moTaController.text = monAn.moTa;
        _hinhAnhController.text = monAn.hinhAnh ?? '';
        _videoHuongDanController.text = monAn.videoHuongDan ?? '';
        _selectedChuDeId = monAn.chuDe?.id;
        
        _nguyenLieuList = monAn.nguyenLieu.map((nl) {
          var item = NguyenLieuItem();
          item.tenController.text = nl.ten;
          item.soLuongController.text = nl.soLuong;
          return item;
        }).toList();
        if (_nguyenLieuList.isEmpty) {
          _nguyenLieuList.add(NguyenLieuItem());
        }
        
        _huongDanList = monAn.huongDan.map((hd) {
          var item = HuongDanItem(hd.buoc);
          item.moTaController.text = hd.moTa;
          item.hinhAnhController.text = hd.hinhAnh ?? '';
          return item;
        }).toList();
        if (_huongDanList.isEmpty) {
          _huongDanList.add(HuongDanItem(1));
        }
        
        _isLoadingData = false;
      });
    } else {
      setState(() {
        _isLoadingData = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingData) {
      return Scaffold(
        appBar: AppBar(title: Text('Sửa Món Ăn')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text('Sửa Món Ăn'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacementNamed(context, '/home');
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tên món
              TextFormField(
                controller: _tenMonController,
                decoration: InputDecoration(
                  labelText: 'Tên món ăn *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.restaurant),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tên món ăn';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              
              // Mô tả
              TextFormField(
                controller: _moTaController,
                decoration: InputDecoration(
                  labelText: 'Mô tả *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập mô tả';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              
              // Chủ đề
              _isLoadingChuDe
                  ? CircularProgressIndicator()
                  : DropdownButtonFormField<String>(
                      value: _selectedChuDeId,
                      decoration: InputDecoration(
                        labelText: 'Chủ đề',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.category),
                      ),
                      items: [
                        DropdownMenuItem<String>(
                          value: null,
                          child: Text('Chọn chủ đề'),
                        ),
                        ..._chuDeList.map((chuDe) {
                          return DropdownMenuItem<String>(
                            value: chuDe.id,
                            child: Text(chuDe.tenChuDe),
                          );
                        }),
                      ],
                      onChanged: (String? value) {
                        setState(() {
                          _selectedChuDeId = value;
                        });
                      },
                    ),
              SizedBox(height: 16),
              
              // Hình ảnh
              TextFormField(
                controller: _hinhAnhController,
                decoration: InputDecoration(
                  labelText: 'URL hình ảnh',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.image),
                ),
              ),
              SizedBox(height: 16),
              
              // Video hướng dẫn
              TextFormField(
                controller: _videoHuongDanController,
                decoration: InputDecoration(
                  labelText: 'URL video hướng dẫn',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.video_library),
                ),
              ),
              SizedBox(height: 24),
              
              // Nguyên liệu
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Nguyên Liệu *',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: Icon(Icons.add_circle),
                    onPressed: () {
                      setState(() {
                        _nguyenLieuList.add(NguyenLieuItem());
                      });
                    },
                  ),
                ],
              ),
              ..._nguyenLieuList.asMap().entries.map((entry) {
                int index = entry.key;
                NguyenLieuItem item = entry.value;
                return Card(
                  margin: EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: item.tenController,
                            decoration: InputDecoration(
                              labelText: 'Tên nguyên liệu',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: item.soLuongController,
                            decoration: InputDecoration(
                              labelText: 'Số lượng',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: _nguyenLieuList.length > 1
                              ? () {
                                  setState(() {
                                    _nguyenLieuList.removeAt(index);
                                  });
                                }
                              : null,
                        ),
                      ],
                    ),
                  ),
                );
              }),
              SizedBox(height: 24),
              
              // Hướng dẫn
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Hướng Dẫn *',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: Icon(Icons.add_circle),
                    onPressed: () {
                      setState(() {
                        _huongDanList.add(HuongDanItem(_huongDanList.length + 1));
                      });
                    },
                  ),
                ],
              ),
              ..._huongDanList.asMap().entries.map((entry) {
                int index = entry.key;
                HuongDanItem item = entry.value;
                return Card(
                  margin: EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: item.moTaController,
                                decoration: InputDecoration(
                                  labelText: 'Bước ${item.buoc}: Mô tả',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: _huongDanList.length > 1
                                  ? () {
                                      setState(() {
                                        _huongDanList.removeAt(index);
                                        // Cập nhật số bước
                                        for (int i = 0; i < _huongDanList.length; i++) {
                                          _huongDanList[i].buoc = i + 1;
                                        }
                                      });
                                    }
                                  : null,
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: item.hinhAnhController,
                          decoration: InputDecoration(
                            labelText: 'URL hình ảnh (tùy chọn)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.image),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              SizedBox(height: 24),
              
              // Submit button
              _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _handleSubmit,
                      child: Text('Cập Nhật Món Ăn'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      // Validate nguyên liệu
      bool hasValidNguyenLieu = _nguyenLieuList.any((item) =>
          item.tenController.text.isNotEmpty &&
          item.soLuongController.text.isNotEmpty);
      
      if (!hasValidNguyenLieu) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Vui lòng thêm ít nhất một nguyên liệu'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Validate hướng dẫn
      bool hasValidHuongDan = _huongDanList.any((item) =>
          item.moTaController.text.isNotEmpty);
      
      if (!hasValidHuongDan) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Vui lòng thêm ít nhất một bước hướng dẫn'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      // Prepare data
      List<Map<String, dynamic>> nguyenLieu = _nguyenLieuList
          .where((item) =>
              item.tenController.text.isNotEmpty &&
              item.soLuongController.text.isNotEmpty)
          .map((item) => {
                'ten': item.tenController.text,
                'soLuong': item.soLuongController.text,
              })
          .toList();

      List<Map<String, dynamic>> huongDan = _huongDanList
          .where((item) => item.moTaController.text.isNotEmpty)
          .map((item) {
            Map<String, dynamic> hd = {
              'buoc': item.buoc,
              'moTa': item.moTaController.text,
            };
            if (item.hinhAnhController.text.isNotEmpty) {
              hd['hinhAnh'] = item.hinhAnhController.text;
            }
            return hd;
          }).toList();

      Map<String, dynamic> monAnData = {
        'tenMon': _tenMonController.text,
        'moTa': _moTaController.text,
        'nguyenLieu': nguyenLieu,
        'huongDan': huongDan,
        'trangThai': 'active',
      };

      if (_selectedChuDeId != null) {
        monAnData['chuDeId'] = _selectedChuDeId;
      }

      if (_hinhAnhController.text.isNotEmpty) {
        monAnData['hinhAnh'] = _hinhAnhController.text;
      }

      if (_videoHuongDanController.text.isNotEmpty) {
        monAnData['videoHuongDan'] = _videoHuongDanController.text;
      }

      final response = await _monAnService.updateMonAn(widget.monAnId, monAnData);

      setState(() {
        _isLoading = false;
      });

      if (response.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Cập nhật món ăn thành công!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message.isNotEmpty ? response.message : 'Cập nhật món ăn thất bại'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _tenMonController.dispose();
    _moTaController.dispose();
    _hinhAnhController.dispose();
    _videoHuongDanController.dispose();
    for (var item in _nguyenLieuList) {
      item.tenController.dispose();
      item.soLuongController.dispose();
    }
    for (var item in _huongDanList) {
      item.moTaController.dispose();
      item.hinhAnhController.dispose();
    }
    super.dispose();
  }
}

class NguyenLieuItem {
  final TextEditingController tenController = TextEditingController();
  final TextEditingController soLuongController = TextEditingController();
}

class HuongDanItem {
  int buoc;
  final TextEditingController moTaController = TextEditingController();
  final TextEditingController hinhAnhController = TextEditingController();

  HuongDanItem(this.buoc);
}

