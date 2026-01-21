import 'package:flutter/material.dart';
import '../Service/ChuDeService.dart';
import '../Utils.dart';

class EditChuDeView extends StatefulWidget {
  final String chuDeId;

  EditChuDeView({required this.chuDeId});

  @override
  _EditChuDeViewState createState() => _EditChuDeViewState();
}

class _EditChuDeViewState extends State<EditChuDeView> {
  final _formKey = GlobalKey<FormState>();
  final _tenChuDeController = TextEditingController();
  final _moTaController = TextEditingController();
  final _chuDeService = ChuDeService();
  bool _isLoading = false;
  bool _isLoadingData = true;

  @override
  void initState() {
    super.initState();
    _loadChuDeData();
  }

  Future<void> _loadChuDeData() async {
    final response = await _chuDeService.getChuDeById(widget.chuDeId);
    if (response.success && response.data != null) {
      var chuDe = response.data;
      setState(() {
        _tenChuDeController.text = chuDe.tenChuDe ?? '';
        _moTaController.text = chuDe.moTa ?? '';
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
        appBar: AppBar(title: Text('Sửa Chủ Đề')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text('Sửa Chủ Đề'),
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
              TextFormField(
                controller: _tenChuDeController,
                decoration: InputDecoration(
                  labelText: 'Tên chủ đề *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tên chủ đề';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _moTaController,
                decoration: InputDecoration(
                  labelText: 'Mô tả',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 4,
              ),
              SizedBox(height: 24),
              _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _handleSubmit,
                      child: Text('Cập Nhật Chủ Đề'),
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
      setState(() {
        _isLoading = true;
      });

      final response = await _chuDeService.updateChuDe(
        widget.chuDeId,
        _tenChuDeController.text,
        _moTaController.text,
      );

      setState(() {
        _isLoading = false;
      });

      if (response.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Cập nhật chủ đề thành công!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message.isNotEmpty ? response.message : 'Cập nhật chủ đề thất bại'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _tenChuDeController.dispose();
    _moTaController.dispose();
    super.dispose();
  }
}

