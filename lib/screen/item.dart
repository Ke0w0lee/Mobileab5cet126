// === ไฟล์ lib/screen/item.dart ===

import 'package:flutter/material.dart';
import '../models/foodmenu.dart';
import 'addform.dart'; // import หน้าฟอร์มเข้ามา

class Item extends StatefulWidget {
  const Item({super.key});
  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  final Map<String, Color> typeColors = {
    'สเต็ก': Colors.red.shade100,
    'ฟาสต์ฟู้ด': Colors.orange.shade100,
    'ก๋วยเตี๋ยว': Colors.green.shade100,
    'สุขภาพ': Colors.blue.shade100,
    'ต้ม': Colors.purple.shade100,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: emp.length,
        itemBuilder: (BuildContext context, int index) {
          final food = emp[index];
          final cardColor = typeColors[food.type] ?? Colors.grey.shade200;

          return Card(
            color: cardColor,
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            
            // --- แก้ไข ListTile ที่นี่ โดยการเพิ่มเนื้อหาเข้าไป ---
            child: ListTile(
              contentPadding: const EdgeInsets.all(15),
              
              // 1. เพิ่ม leading เพื่อแสดงรูปภาพ
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  food.foodpic.image,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),

              // 2. เพิ่ม title เพื่อแสดงชื่อเมนู
              title: Text(
                food.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),

              // 3. เพิ่ม subtitle เพื่อแสดงประเภทและราคา
              subtitle: Text(
                'ประเภท: ${food.type}\nราคา: ${food.price} บาท',
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ),
            // ---------------------------------------------------
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddForm()),
          );
          
          if (result == true) {
            setState(() {});
          }
        },
        icon: const Icon(Icons.add),
        label: const Text("เพิ่มเมนู"),
        backgroundColor: Colors.orange,
      ),
    );
  }
}