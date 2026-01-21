import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../Service/MonAnService.dart';
import '../Service/MonYeuThichService.dart';
import '../Model/MonAnModel.dart';
import '../Repository/ApiResponse.dart';
import '../Utils.dart';

class MonAnDetailView extends StatefulWidget {
  final String monAnId;

  MonAnDetailView({required this.monAnId});

  @override
  _MonAnDetailViewState createState() => _MonAnDetailViewState();
}

class _MonAnDetailViewState extends State<MonAnDetailView> {
  final _monAnService = MonAnService();
  final _monYeuThichService = MonYeuThichService();
  MonAnModel? _monAn;
  bool _isLoading = true;
  bool _isLiked = false;
  bool _isCheckingLike = true;
  String? _monYeuThichId;
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    _loadMonAnDetail();
    _checkLikeStatus();
  }

  Future<void> _loadMonAnDetail() async {
    final response = await _monAnService.getMonAnById(widget.monAnId);
    
    setState(() {
      _isLoading = false;
      if (response.success && response.data != null) {
        _monAn = response.data as MonAnModel;
        _initializeVideo();
      }
    });
  }

  Future<void> _checkLikeStatus() async {
    if (Utils.userId.isEmpty) {
      setState(() {
        _isCheckingLike = false;
      });
      return;
    }

    final response = await _monYeuThichService.checkMonYeuThich(
      Utils.userId,
      widget.monAnId,
    );

    setState(() {
      _isCheckingLike = false;
      if (response.success && response.data != null) {
        _isLiked = true;
        // Lấy ID của món yêu thích nếu có
        if (response.data is Map) {
          _monYeuThichId = response.data['_id'] ?? response.data['id'];
        }
      } else {
        _isLiked = false;
      }
    });
  }

  Future<void> _showDeleteDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Xác nhận xóa'),
        content: Text('Bạn có chắc chắn muốn xóa món ăn này?'),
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
      setState(() {
        _isLoading = true;
      });

      final response = await _monAnService.deleteMonAn(widget.monAnId);

      setState(() {
        _isLoading = false;
      });

      if (response.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Đã xóa món ăn thành công'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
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

  Future<void> _toggleLike() async {
    if (Utils.userId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Vui lòng đăng nhập để thích món ăn'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isCheckingLike = true;
    });

    if (_isLiked) {
      // Bỏ thích
      if (_monYeuThichId != null) {
        final response = await _monYeuThichService.deleteMonYeuThich(_monYeuThichId!);
        if (response.success) {
          setState(() {
            _isLiked = false;
            _monYeuThichId = null;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Đã bỏ thích món ăn'),
              backgroundColor: Colors.grey,
            ),
          );
        }
      } else {
        // Thử xóa bằng userId và monAnId
        final response = await _monYeuThichService.deleteMonYeuThichByUserAndMon(
          Utils.userId,
          widget.monAnId,
        );
        if (response.success) {
          setState(() {
            _isLiked = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Đã bỏ thích món ăn'),
              backgroundColor: Colors.grey,
            ),
          );
        }
      }
    } else {
      // Thích
      final response = await _monYeuThichService.addMonYeuThich(widget.monAnId);
      if (response.success) {
        setState(() {
          _isLiked = true;
          if (response.data != null) {
            if (response.data is Map) {
              _monYeuThichId = response.data['_id'] ?? response.data['id'];
            }
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Đã thêm vào món yêu thích'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message.isNotEmpty ? response.message : 'Thất bại'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    setState(() {
      _isCheckingLike = false;
    });
  }

  void _initializeVideo() {
    if (_monAn?.videoHuongDan != null && _monAn!.videoHuongDan!.isNotEmpty) {
      _videoController = VideoPlayerController.networkUrl(
        Uri.parse(_monAn!.videoHuongDan!),
      );
      
      _videoController!.initialize().then((_) {
        setState(() {
          _isVideoInitialized = true;
        });
      }).catchError((error) {
        print('Error initializing video: $error');
      });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chi Tiết Món Ăn'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacementNamed(context, '/monan');
            }
          },
        ),
        actions: [
          if (Utils.userId.isNotEmpty)
            IconButton(
              icon: _isCheckingLike
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Icon(
                      _isLiked ? Icons.favorite : Icons.favorite_border,
                      color: _isLiked ? Colors.red : null,
                    ),
              onPressed: _isCheckingLike ? null : _toggleLike,
            ),
          if (Utils.userRole == 'admin')
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert),
              onSelected: (value) {
                if (value == 'edit') {
                  Navigator.pushNamed(
                    context,
                    '/editMonAn',
                    arguments: {'monAnId': widget.monAnId},
                  );
                } else if (value == 'delete') {
                  _showDeleteDialog();
                }
              },
              itemBuilder: (BuildContext context) => [
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit, color: Color(0xFF6C5CE7)),
                      SizedBox(width: 8),
                      Text('Sửa'),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Xóa'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _monAn == null
              ? Center(child: Text('Không tìm thấy món ăn'))
              : SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_monAn!.hinhAnh != null && _monAn!.hinhAnh!.isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            _monAn!.hinhAnh!.startsWith('http')
                                ? _monAn!.hinhAnh!
                                : '${Utils.baseUrl}${_monAn!.hinhAnh}',
                            width: double.infinity,
                            height: 250,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 250,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
                                  ),
                                ),
                                child: Center(
                                  child: Icon(Icons.restaurant, size: 100, color: Colors.white),
                                ),
                              );
                            },
                          ),
                        ),
                      SizedBox(height: 20),
                      // Title with gradient background
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF6C5CE7).withOpacity(0.3),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _monAn!.tenMon,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            if (_monAn!.chuDe != null) ...[
                              SizedBox(height: 8),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  _monAn!.chuDe!.tenChuDe,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                      // Description Card
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Text(
                          _monAn!.moTa,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[800],
                            height: 1.5,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Video Player
                      if (_monAn!.videoHuongDan != null && _monAn!.videoHuongDan!.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Video Hướng Dẫn:',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              height: 250,
                              color: Colors.black,
                              child: _isVideoInitialized && _videoController != null
                                  ? Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        AspectRatio(
                                          aspectRatio: _videoController!.value.aspectRatio,
                                          child: VideoPlayer(_videoController!),
                                        ),
                                        Positioned(
                                          bottom: 0,
                                          left: 0,
                                          right: 0,
                                          child: VideoProgressIndicator(
                                            _videoController!,
                                            allowScrubbing: true,
                                            colors: VideoProgressColors(
                                              playedColor: Colors.red,
                                              bufferedColor: Colors.grey,
                                              backgroundColor: Colors.white,
                                            ),
                                          ),
                                        ),
                                        Center(
                                          child: IconButton(
                                            icon: Icon(
                                              _videoController!.value.isPlaying
                                                  ? Icons.pause
                                                  : Icons.play_arrow,
                                              color: Colors.white,
                                              size: 50,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                if (_videoController!.value.isPlaying) {
                                                  _videoController!.pause();
                                                } else {
                                                  _videoController!.play();
                                                }
                                              });
                                            },
                                          ),
                                        ),
                                      ],
                                    )
                                  : Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                            SizedBox(height: 16),
                          ],
                        ),
                      // Nguyên Liệu Section
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.shopping_basket, color: Color(0xFF00B894), size: 24),
                                SizedBox(width: 8),
                                Text(
                                  'Nguyên Liệu',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[800],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            ..._monAn!.nguyenLieu.map((nl) => Padding(
                                  padding: EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 6,
                                        height: 6,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF00B894),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          '${nl.ten}',
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Color(0xFF00B894).withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          nl.soLuong,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Color(0xFF00B894),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      // Hướng Dẫn Section
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.list_alt, color: Color(0xFF6C5CE7), size: 24),
                                SizedBox(width: 8),
                                Text(
                                  'Hướng Dẫn',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[800],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            ..._monAn!.huongDan.map((hd) => Container(
                                  margin: EdgeInsets.only(bottom: 16),
                                  padding: EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.grey[200]!),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Color(0xFF6C5CE7),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Text(
                                              '${hd.buoc}',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 12),
                                          Expanded(
                                            child: Text(
                                              'Bước ${hd.buoc}',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.grey[800],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 12),
                                      Text(
                                        hd.moTa,
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.grey[700],
                                          height: 1.5,
                                        ),
                                      ),
                                      if (hd.hinhAnh != null && hd.hinhAnh!.isNotEmpty)
                                        Padding(
                                          padding: EdgeInsets.only(top: 12),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(12),
                                            child: Image.network(
                                              hd.hinhAnh!.startsWith('http')
                                                  ? hd.hinhAnh!
                                                  : '${Utils.baseUrl}${hd.hinhAnh}',
                                              width: double.infinity,
                                              height: 180,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  height: 180,
                                                  color: Colors.grey[200],
                                                  child: Center(
                                                    child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey[400]),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}
