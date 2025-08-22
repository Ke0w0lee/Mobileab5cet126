import 'package:flutter/material.dart';
// 1. ลบ import 'screen/addform.dart' ออกไปก่อน
// 2. ตรวจสอบให้แน่ใจว่า import 'screen/item.dart' ยังอยู่
import 'screen/item.dart';

void main() {
  // 3. เปลี่ยน runApp ให้กลับไปเรียกใช้ MyApp
  runApp(const MyApp());
}

// 4. นำ class MyApp กลับมาใช้งาน
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Food Menu"),
          backgroundColor: Colors.orange,
          centerTitle: true,
        ),
        // หน้าแรกของเราคือหน้า Item
        body: const Item(),
      ),
    );
  }
}