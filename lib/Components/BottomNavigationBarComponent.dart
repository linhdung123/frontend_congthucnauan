import 'package:flutter/material.dart';
import '../Utils.dart';

class BottomNavigationBarComponent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: Utils.selectIndex,
      onTap: (index) {
        Utils.selectIndex = index;
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, '/home');
            break;
          case 1:
            Navigator.pushReplacementNamed(context, '/monYeuThich');
            break;
          case 2:
            Navigator.pushReplacementNamed(context, '/profile');
            break;
        }
      },
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Trang Chủ',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: 'Yêu Thích',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Hồ Sơ',
        ),
      ],
    );
  }
}

