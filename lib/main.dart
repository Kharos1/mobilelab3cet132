import 'package:flutter/material.dart';
import 'package:mobilelab3cet132/screen/item.dart'; // Import หน้า Item
//import 'package:mobilelab3cet132/screen/addform.dart'; // Import หน้า AddForm ที่ต้องการ

// จุดเริ่มต้นของแอปพลิเคชันทั้งหมด
void main() {
  // แก้ไขให้เรียกใช้ AddForm โดยตรง แต่ต้องห่อ (wrap) ด้วย MaterialApp
  // เพื่อให้ Scaffold และ Widget อื่นๆ ทำงานได้อย่างถูกต้อง
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false, // ปิดแถบ Debug
      home: MyApp(), // กำหนดให้ AddForm เป็นหน้าแรกของแอป
    ),
  );
}

// MyApp คือ Widget หลักที่ไม่มีการเปลี่ยนแปลง (Stateless)
// ทำหน้าที่กำหนดโครงสร้างโดยรวมของแอป
// (ส่วนนี้จะไม่ได้ถูกใช้งานเมื่อเริ่มต้นด้วย AddForm โดยตรง)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp คือ Widget ที่ให้ฟังก์ชันพื้นฐานของแอป
    // เช่น การนำทาง (Navigation), ธีม (Theme)
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ปิดแถบ "Debug" มุมขวาบน
      home: Scaffold(
        appBar: AppBar(
          title: const Text("CET APP ID:132"),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
        ),
        // body คือส่วนเนื้อหาหลักของหน้าจอ
        // เรากำหนดให้เป็น Item() เพื่อแสดงรายการอาหารและปุ่มเพิ่ม
        body: const Item(),
      ),
    );
  }
}
