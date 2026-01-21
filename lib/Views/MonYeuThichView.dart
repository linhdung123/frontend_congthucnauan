import 'package:flutter/material.dart';
import '../Service/MonYeuThichService.dart';
import '../Model/MonYeuThichModel.dart';
import '../Model/MonAnModel.dart';
import '../Utils.dart';
import '../Components/BottomNavigationBarComponent.dart';

class MonYeuThichView extends StatefulWidget {
  @override
  _MonYeuThichViewState createState() => _MonYeuThichViewState();
}

class _MonYeuThichViewState extends State<MonYeuThichView> {
  final _monYeuThichService = MonYeuThichService();
  List<MonYeuThichModel> _monYeuThichList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Utils.selectIndex = 1; // Set index for favorite tab
    _loadMonYeuThich();
  }

  Future<void> _loadMonYeuThich() async {
    if (Utils.userId.isEmpty) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final response = await _monYeuThichService.getMonYeuThichByUserId(Utils.userId);
    
    setState(() {
      _isLoading = false;
      if (response.success && response.data != null) {
        _monYeuThichList = response.data as List<MonYeuThichModel>;
      }
    });
  }

  Future<void> _removeFavorite(String monYeuThichId, String monAnId) async {
    final response = await _monYeuThichService.deleteMonYeuThich(monYeuThichId);
    
    if (response.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Đã xóa khỏi món yêu thích'),
          backgroundColor: Colors.grey,
        ),
      );
      _loadMonYeuThich(); // Reload list
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Xóa thất bại'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Món Yêu Thích',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Utils.userId.isEmpty
          ? Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    Color(0xFFF8F9FA),
                  ],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.favorite_border, size: 64, color: Colors.grey[400]),
                    ),
                    SizedBox(height: 24),
                    Text(
                      'Vui lòng đăng nhập',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Để xem danh sách món ăn yêu thích',
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6C5CE7),
                        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      ),
                      child: Text('Đăng Nhập'),
                    ),
                  ],
                ),
              ),
            )
          : _isLoading
              ? Center(child: CircularProgressIndicator())
              : _monYeuThichList.isEmpty
                  ? Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            Color(0xFFF8F9FA),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.red[50],
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.favorite_border, size: 64, color: Colors.red[300]),
                            ),
                            SizedBox(height: 24),
                            Text(
                              'Chưa có món yêu thích',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[800],
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Hãy khám phá và thêm món ăn yêu thích',
                              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                            ),
                            SizedBox(height: 32),
                           
                          ],
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: _loadMonYeuThich,
                      child: ListView.builder(
                        itemCount: _monYeuThichList.length,
                        itemBuilder: (context, index) {
                          final monYeuThich = _monYeuThichList[index];
                          final monAn = monYeuThich.monAn;
                          
                          if (monAn == null) return SizedBox.shrink();
                          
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
                                    // Image with favorite badge
                                    Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(16),
                                            bottomLeft: Radius.circular(16),
                                          ),
                                          child: monAn.hinhAnh != null && monAn.hinhAnh!.isNotEmpty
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
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Container(
                                            padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.favorite,
                                              size: 16,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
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
                                                margin: EdgeInsets.only(bottom: 6),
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
                                            Text(
                                              monAn.moTa,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[600],
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Icon(Icons.access_time, size: 12, color: Colors.grey[500]),
                                                SizedBox(width: 4),
                                                Text(
                                                  'Đã lưu: ${monYeuThich.ngayLuu}',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: Colors.grey[500],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Menu button
                                    PopupMenuButton(
                                      icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                                      itemBuilder: (context) => [
                                        PopupMenuItem(
                                          child: Row(
                                            children: [
                                              Icon(Icons.visibility, size: 20),
                                              SizedBox(width: 8),
                                              Text('Xem chi tiết'),
                                            ],
                                          ),
                                          value: 'view',
                                        ),
                                        PopupMenuItem(
                                          child: Row(
                                            children: [
                                              Icon(Icons.favorite, size: 20, color: Colors.red),
                                              SizedBox(width: 8),
                                              Text('Bỏ thích'),
                                            ],
                                          ),
                                          value: 'remove',
                                        ),
                                      ],
                                      onSelected: (value) {
                                        if (value == 'view') {
                                          Navigator.pushNamed(
                                            context,
                                            '/monanDetail',
                                            arguments: {'monAnId': monAn.id},
                                          );
                                        } else if (value == 'remove') {
                                          showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              title: Text('Xác nhận'),
                                              content: Text('Bạn có chắc muốn xóa món ăn này khỏi danh sách yêu thích?'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () => Navigator.pop(context),
                                                  child: Text('Hủy'),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                    _removeFavorite(monYeuThich.id, monAn.id);
                                                  },
                                                  child: Text('Xóa', style: TextStyle(color: Colors.red)),
                                                ),
                                              ],
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
      bottomNavigationBar: BottomNavigationBarComponent(),
    );
  }
}

