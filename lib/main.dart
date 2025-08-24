// === ไฟล์ lib/main.dart ===

import 'package:flutter/material.dart';
import 'screens/order.dart'; // import หน้าใหม่

void main() {
  runApp(const PharmacyApp());
}

class PharmacyApp extends StatelessWidget {
  const PharmacyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("รายการสั่งยา"),
          backgroundColor: Colors.green, // เปลี่ยนสีธีม
          centerTitle: true,
        ),
        body: const OrderScreen(), // เรียกใช้หน้าจอหลักใหม่
      ),
    );
  }
}