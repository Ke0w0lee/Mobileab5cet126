// === ไฟล์ lib/screen/addform.dart ===

import 'package:flutter/material.dart';
import '../models/foodmenu.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _component = '';
  int _price = 0;
  FoodType _foodType = FoodType.steak;
  Foodpic _foodpic = Foodpic.menu1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มเมนูใหม่"),
        backgroundColor: Colors.orange,
      ),
      // --- 1. ห่อ Padding ด้วย SingleChildScrollView ---
      body: SingleChildScrollView(
        // 2. (Optional) เพิ่ม physics ให้การเลื่อนดูเป็นธรรมชาติ
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- TextFormField สำหรับ "ชื่ออาหาร" ---
                TextFormField(
                  decoration: const InputDecoration(labelText: 'ชื่ออาหาร', border: OutlineInputBorder()),
                  // --- เพิ่ม maxLength ที่นี่ ---
                  maxLength: 20,
                  validator: (value) { if (value == null || value.isEmpty) { return 'กรุณาป้อนชื่ออาหาร'; } return null; },
                  onSaved: (value) => _name = value!,
                ),
                const SizedBox(height: 15),

                // --- TextFormField สำหรับ "ส่วนประกอบสำคัญ" ---
                TextFormField(
                  decoration: const InputDecoration(labelText: 'ส่วนประกอบสำคัญ', border: OutlineInputBorder()),
                  // --- เพิ่ม maxLength ที่นี่ ---
                  maxLength: 100,
                  validator: (value) { if (value == null || value.isEmpty) { return 'กรุณาป้อนส่วนประกอบสำคัญ'; } return null; },
                  onSaved: (value) => _component = value!,
                ),
                const SizedBox(height: 15),

                // --- TextFormField สำหรับ "ราคา" (เหมือนเดิม) ---
                TextFormField(
                  decoration: const InputDecoration(labelText: 'ราคา', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                  validator: (value) { if (value == null || value.isEmpty || int.tryParse(value) == null) { return 'กรุณาป้อนราคาเป็นตัวเลข'; } return null; },
                  onSaved: (value) => _price = int.parse(value!),
                ),
                const SizedBox(height: 15),

                // --- Dropdown และปุ่ม (เหมือนเดิม) ---
                DropdownButtonFormField<FoodType>(
                  value: _foodType,
                  decoration: const InputDecoration(labelText: 'ชนิดอาหาร', border: OutlineInputBorder()),
                  items: FoodType.values.map((type) {
                    return DropdownMenuItem(value: type, child: Text(type.ty));
                  }).toList(),
                  onChanged: (FoodType? newValue) {
                    setState(() { _foodType = newValue!; });
                  },
                ),
                const SizedBox(height: 15),
                DropdownButtonFormField<Foodpic>(
                  value: _foodpic,
                  decoration: const InputDecoration(labelText: 'เลือกรูปภาพ', border: OutlineInputBorder()),
                  items: Foodpic.values.map((pic) {
                    return DropdownMenuItem(
                      value: pic,
                      child: Row(
                        children: [
                          Text(pic.namefood),
                          const SizedBox(width: 10),
                          Image.asset(pic.image, width: 30, height: 30),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (Foodpic? newValue) {
                    setState(() { _foodpic = newValue!; });
                  },
                ),
                const SizedBox(height: 30),
                FilledButton.icon(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      final newFood = FoodMenu(
                        name: _name,
                        type: _foodType.ty,
                        component: _component,
                        price: _price,
                        foodpic: _foodpic,
                        foodType: _foodType,
                      );
                      emp.add(newFood);
                      Navigator.pop(context, true);
                    }
                  },
                  icon: const Icon(Icons.save),
                  label: const Text("บันทึกข้อมูล"),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}