import 'package:flutter/material.dart';
import 'package:mobilelab3cet132/models/foodmenu.dart';
import 'package:mobilelab3cet132/main.dart'; // Import ไฟล์ main.dart ที่มี MyApp

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  // GlobalKey สำหรับอ้างอิงถึง Form และ State ของมัน
  final _formKey = GlobalKey<FormState>();

  // ตัวแปรสำหรับเก็บค่าจากฟอร์ม
  String? _name;
  String? _component;
  int? _price;
  String? _selectedType;
  Foodpic? _selectedFoodpic;

  // ดึงชนิดอาหารที่ไม่ซ้ำกันจากลิสต์ emp เพื่อใช้ใน Dropdown
  List<String> get foodTypes {
    return emp.map((e) => e.type).toSet().toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มเมนูอาหาร"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // ผูก key เข้ากับ Form
          child: SingleChildScrollView(
            // ✅ แก้ไขตรงนี้: เพิ่ม physics เพื่อปรับปรุงการเลื่อน
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- ชื่ออาหาร ---
                TextFormField(
                  maxLength: 30,
                  decoration: const InputDecoration(
                    labelText: "ชื่ออาหาร",
                    labelStyle: TextStyle(fontSize: 20),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "กรุณาป้อนชื่ออาหาร";
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _name = value;
                  },
                ),
                const SizedBox(height: 16),

                // --- ส่วนประกอบสำคัญ ---
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "ส่วนประกอบสำคัญ",
                    labelStyle: TextStyle(fontSize: 20),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "กรุณาป้อนส่วนประกอบสำคัญ";
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _component = value;
                  },
                ),
                const SizedBox(height: 16),

                // --- ราคา ---
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "ราคา",
                    labelStyle: TextStyle(fontSize: 20),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "กรุณาป้อนราคา";
                    }
                    if (int.tryParse(value) == null) {
                      return "กรุณาป้อนราคาเป็นตัวเลขเท่านั้น";
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _price = int.tryParse(value!);
                  },
                ),
                const SizedBox(height: 16),

                // --- ชนิดอาหาร (Dropdown) ---
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: "ชนิดอาหาร",
                    labelStyle: TextStyle(fontSize: 20),
                    border: OutlineInputBorder(),
                  ),
                  value: _selectedType,
                  items: foodTypes.map((type) {
                    return DropdownMenuItem<String>(
                      value: type,
                      child: Text(type),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedType = value;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "กรุณาเลือกชนิดอาหาร";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // --- Dropdown สำหรับเลือกรูปภาพ ---
                DropdownButtonFormField<Foodpic>(
                  decoration: const InputDecoration(
                    labelText: "เลือกรูปภาพ",
                    labelStyle: TextStyle(fontSize: 20),
                    border: OutlineInputBorder(),
                  ),
                  value: _selectedFoodpic,
                  items: Foodpic.values.map((pic) {
                    return DropdownMenuItem<Foodpic>(
                      value: pic,
                      child: Row(
                        children: [
                          Text(pic.namefood),
                          const SizedBox(width: 8),
                          Image.asset(
                            pic.image,
                            width: 30,
                            height: 30,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedFoodpic = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return "กรุณาเลือกรูปภาพ";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),

                // --- ปุ่มบันทึก ---
                FilledButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      emp.add(Foodmenu(
                        name: _name!,
                        component: _component!,
                        price: _price!,
                        foodpic: _selectedFoodpic!,
                        type: _selectedType!,
                      ));

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const MyApp()),
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    "บันทึกข้อมูล",
                    style: TextStyle(fontSize: 20),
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
