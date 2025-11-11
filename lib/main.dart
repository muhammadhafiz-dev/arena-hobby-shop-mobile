import 'package:flutter/material.dart';
import 'package:arena_hobby_shop/menu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arena Hobby Shop',
      theme: ThemeData(
        // This is the theme of your application.
        // TRY THIS: Ganti warna utama aplikasi sesuai kebutuhan.
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red)
            .copyWith(secondary: Colors.blueAccent[400]),
      ),
      home: MyHomePage(),
    );
  }
}
