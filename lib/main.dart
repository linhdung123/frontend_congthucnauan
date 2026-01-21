import 'package:flutter/material.dart';
import 'package:frontend_dev/Utils.dart';
import 'package:frontend_dev/Views/LoginView.dart';
import 'package:frontend_dev/Views/HomeView.dart';
import 'package:frontend_dev/Views/MonAnView.dart';
import 'package:frontend_dev/Views/MonAnDetailView.dart';
import 'package:frontend_dev/Views/AddMonAnView.dart';
import 'package:frontend_dev/Views/AddChuDeView.dart';
import 'package:frontend_dev/Views/EditMonAnView.dart';
import 'package:frontend_dev/Views/EditChuDeView.dart';
import 'package:frontend_dev/Views/ChuDeView.dart';
import 'package:frontend_dev/Views/MonYeuThichView.dart';
import 'package:frontend_dev/Views/ProfileView.dart';

void main() {
  runApp(MaterialApp(
    navigatorKey: Utils.navigatorKey,
    title: "Công Thức Nấu Ăn",
    initialRoute: '/',
    routes: {
      '/': (context) => LoginView(),
      '/home': (context) => HomeView(),
      '/monan': (context) => MonAnView(),
      '/chude': (context) => ChuDeView(),
      '/monanDetail': (context) {
        var args = ModalRoute.of(context)!.settings.arguments as Map;
        return MonAnDetailView(monAnId: args["monAnId"] as String);
      },
      '/addMonAn': (context) => AddMonAnView(),
      '/addChuDe': (context) => AddChuDeView(),
      '/editMonAn': (context) {
        final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
        if (args == null || args['monAnId'] == null) {
          return Scaffold(
            appBar: AppBar(title: Text('Lỗi')),
            body: Center(child: Text('Thiếu thông tin món ăn')),
          );
        }
        return EditMonAnView(monAnId: args['monAnId'] as String);
      },
      '/editChuDe': (context) {
        final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
        if (args == null || args['chuDeId'] == null) {
          return Scaffold(
            appBar: AppBar(title: Text('Lỗi')),
            body: Center(child: Text('Thiếu thông tin chủ đề')),
          );
        }
        return EditChuDeView(chuDeId: args['chuDeId'] as String);
      },
      '/monYeuThich': (context) => MonYeuThichView(),
      '/profile': (context) => ProfileView(),
    },
    onUnknownRoute: (settings) {
      return MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text('Lỗi')),
          body: Center(
            child: Text('Không tìm thấy route: ${settings.name}'),
          ),
        ),
      );
    },
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(0xFF6C5CE7), 
        brightness: Brightness.light,
      ),
      useMaterial3: true,
      cardTheme: CardThemeData(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xFF6C5CE7), width: 2),
        ),
      ),
    ),
  ));
}
