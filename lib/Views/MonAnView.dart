import 'package:flutter/material.dart';
import '../Service/MonAnService.dart';
import '../Service/ChuDeService.dart';
import '../Model/MonAnModel.dart';
import '../Model/ChuDeModel.dart';
import '../Repository/ApiResponse.dart';
import '../Utils.dart';

class MonAnView extends StatefulWidget {
  @override
  _MonAnViewState createState() => _MonAnViewState();
}

class _MonAnViewState extends State<MonAnView> {
  final _monAnService = MonAnService();
  final _chuDeService = ChuDeService();
  final _searchController = TextEditingController();
  List<MonAnModel> _monAnList = [];
  List<MonAnModel> _filteredMonAnList = [];
  List<ChuDeModel> _chuDeList = [];
  String? _selectedChuDeId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Utils.selectIndex = 1; // Set index for mon an tab
    _loadChuDe();
    _loadMonAn();
    _searchController.addListener(_filterMonAn);
  }

  Future<void> _loadChuDe() async {
    final response = await _chuDeService.getAllChuDe();
    if (response.success && response.data != null) {
      setState(() {
        _chuDeList = response.data as List<ChuDeModel>;
      });
    }
  }

  Future<void> _loadMonAn({String? chuDeId}) async {
    setState(() {
      _isLoading = true;
    });

    final response = await _monAnService.getAllMonAn(chuDeId: chuDeId);
    
    setState(() {
      _isLoading = false;
      if (response.success && response.data != null) {
        _monAnList = response.data as List<MonAnModel>;
        _filteredMonAnList = _monAnList;
      }
    });
  }

  void _filterMonAn() {
    String searchQuery = _searchController.text.toLowerCase();
    setState(() {
      if (searchQuery.isEmpty) {
        _filteredMonAnList = _monAnList;
      } else {
        _filteredMonAnList = _monAnList.where((monAn) {
          return monAn.tenMon.toLowerCase().contains(searchQuery) ||
                 monAn.moTa.toLowerCase().contains(searchQuery);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Danh Sách Món Ăn',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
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
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Tìm kiếm món ăn...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          // Filter by Chu De
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.grey[100],
            child: Row(
              children: [
                Icon(Icons.filter_list, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Chủ đề:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedChuDeId,
                    isExpanded: true,
                    hint: Text('Tất cả chủ đề'),
                    items: [
                      DropdownMenuItem<String>(
                        value: null,
                        child: Text('Tất cả chủ đề'),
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
                        _searchController.clear(); // Clear search when filter changes
                      });
                      _loadMonAn(chuDeId: value);
                    },
                  ),
                ),
              ],
            ),
          ),
          // Mon An List
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _filteredMonAnList.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                            SizedBox(height: 16),
                            Text(
                              'Không tìm thấy món ăn nào',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Thử tìm kiếm với từ khóa khác',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredMonAnList.length,
                        itemBuilder: (context, index) {
                          final monAn = _filteredMonAnList[index];
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/monanDetail',
                                  arguments: {'monAnId': monAn.id},
                                );
                              },
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 10,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // Image
                                    ClipRRect(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(16),
                                        bottomLeft: Radius.circular(16),
                                      ),
                                      child: monAn.hinhAnh != null
                                          ? Image.network(
                                              monAn.hinhAnh!.startsWith('http')
                                                  ? monAn.hinhAnh!
                                                  : '${Utils.baseUrl}${monAn.hinhAnh}',
                                              width: 100,
                                              height: 100,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  width: 100,
                                                  height: 100,
                                                  color: Colors.grey[200],
                                                  child: Icon(Icons.restaurant, size: 40, color: Colors.grey[400]),
                                                );
                                              },
                                            )
                                          : Container(
                                              width: 100,
                                              height: 100,
                                              color: Colors.grey[200],
                                              child: Icon(Icons.restaurant, size: 40, color: Colors.grey[400]),
                                            ),
                                    ),
                                    // Content
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.all(12),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              monAn.tenMon,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey[800],
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(height: 6),
                                            if (monAn.chuDe != null)
                                              Container(
                                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF6C5CE7).withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  monAn.chuDe!.tenChuDe,
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFF6C5CE7),
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            SizedBox(height: 6),
                                            Text(
                                              monAn.moTa,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[600],
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if (Utils.userRole == 'admin')
                                      PopupMenuButton<String>(
                                        icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                                        onSelected: (value) {
                                          if (value == 'edit') {
                                            Navigator.pushNamed(
                                              context,
                                              '/editMonAn',
                                              arguments: {'monAnId': monAn.id},
                                            );
                                          } else if (value == 'delete') {
                                            _showDeleteDialog(context, monAn);
                                          }
                                        },
                                        itemBuilder: (BuildContext context) => [
                                          PopupMenuItem<String>(
                                            value: 'edit',
                                            child: Row(
                                              children: [
                                                Icon(Icons.edit, color: Color(0xFF6C5CE7), size: 20),
                                                SizedBox(width: 8),
                                                Text('Sửa'),
                                              ],
                                            ),
                                          ),
                                          PopupMenuItem<String>(
                                            value: 'delete',
                                            child: Row(
                                              children: [
                                                Icon(Icons.delete, color: Colors.red, size: 20),
                                                SizedBox(width: 8),
                                                Text('Xóa'),
                                              ],
                                            ),
                                          ),
                                        ],
                                      )
                                    else
                                      Padding(
                                        padding: EdgeInsets.only(right: 12),
                                        child: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 18,
                                          color: Colors.grey[400],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Future<void> _showDeleteDialog(BuildContext context, MonAnModel monAn) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Xác nhận xóa'),
        content: Text('Bạn có chắc chắn muốn xóa món ăn "${monAn.tenMon}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Hủy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final response = await _monAnService.deleteMonAn(monAn.id);

      if (response.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Đã xóa món ăn thành công'),
            backgroundColor: Colors.green,
          ),
        );
        _loadMonAn(chuDeId: _selectedChuDeId);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message.isNotEmpty ? response.message : 'Xóa món ăn thất bại'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

