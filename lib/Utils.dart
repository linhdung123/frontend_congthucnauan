import 'package:flutter/material.dart';

class Utils {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static String userName = "";
  static String userToken = "";
  static String userId = "";
  static String userRole = "";
  static int selectIndex = 0;
  
  // Base URL
  static String baseUrl = "http://10.0.2.2:8080";
  
  // API Endpoints
  // Người dùng
  static String loginUrl = "/api/nguoidung/login";
  static String registerUrl = "/api/nguoidung/register";
  static String getAllNguoiDungUrl = "/api/nguoidung";
  static String getNguoiDungByIdUrl = "/api/nguoidung"; // + /:id
  
  // Chủ đề
  static String getAllChuDeUrl = "/api/chude";
  static String getChuDeByIdUrl = "/api/chude"; // + /:id
  static String createChuDeUrl = "/api/chude";
  static String updateChuDeUrl = "/api/chude"; // + /:id
  static String deleteChuDeUrl = "/api/chude"; // + /:id
  
  // Món ăn
  static String getAllMonAnUrl = "/api/monan";
  static String getMonAnByIdUrl = "/api/monan"; // + /:id
  static String createMonAnUrl = "/api/monan";
  static String updateMonAnUrl = "/api/monan"; // + /:id
  static String deleteMonAnUrl = "/api/monan"; // + /:id
  
  // Món yêu thích
  static String getMonYeuThichByUserIdUrl = "/api/monyeuthich/user"; // + /:userId
  static String checkMonYeuThichUrl = "/api/monyeuthich/check"; // + /:userId/:monAnId
  static String addMonYeuThichUrl = "/api/monyeuthich";
  static String deleteMonYeuThichUrl = "/api/monyeuthich"; // + /:id
  static String deleteMonYeuThichByUserAndMonUrl = "/api/monyeuthich/user"; // + /:userId/mon/:monAnId
  
  // Product/Slide
  static String slideUrl = "/api/product/slide"; // or adjust to your actual endpoint
}

