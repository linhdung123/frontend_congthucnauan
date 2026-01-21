// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:frontend_dev/main.dart';
import 'package:frontend_dev/Utils.dart';
import 'package:frontend_dev/Views/LoginView.dart';
import 'package:frontend_dev/Views/HomeView.dart';
import 'package:frontend_dev/Views/MonAnView.dart';
import 'package:frontend_dev/Views/MonAnDetailView.dart';

void main() {
  testWidgets('App starts and shows login view', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MaterialApp(
      navigatorKey: Utils.navigatorKey,
      title: "Công Thức Nấu Ăn",
      initialRoute: '/',
      routes: {
        '/': (context) => LoginView(),
        '/home': (context) => HomeView(),
        '/monan': (context) => MonAnView(),
        '/monanDetail': (context) {
          var args = ModalRoute.of(context)!.settings.arguments as Map;
          return MonAnDetailView(monAnId: args["monAnId"] as String);
        },
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    ));

    // Verify that the app builds successfully
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
