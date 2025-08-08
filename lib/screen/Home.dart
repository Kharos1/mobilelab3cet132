import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 1. TextButton (ปุ่มข้อความ)
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.deepOrangeAccent, // กำหนดสีตัวอักษร
            ),
            onPressed: () {
              print("TextButton Clicked");
            },
            child: const Text(
              "TextButton",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // 2. FilledButton (ปุ่มทึบ)
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.blue, // ✅ แก้เป็น backgroundColor เพื่อเปลี่ยนสีพื้นหลัง
            ),
            onPressed: () {
              print("FilledButton Clicked");
            },
            child: const Text(
              "FilledButton",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),

          // 3. OutlinedButton (ปุ่มขอบ)
          OutlinedButton(
            // ✅ แก้เป็น OutlinedButton.styleFrom
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.pink, // สีตัวอักษรและเส้นขอบ
              side: const BorderSide(color: Colors.pink, width: 2), // กำหนดเส้นขอบ
            ),
            onPressed: () {
              print("OutlinedButton Clicked");
            },
            child: const Text(
              "OutlinedButton",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),

          // 4. ElevatedButton (ปุ่มนูน)
          ElevatedButton(
            // ✅ แก้เป็น ElevatedButton.styleFrom
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow, // สีพื้นหลัง
              foregroundColor: Colors.black,   // สีตัวอักษร
            ),
            onPressed: () {
              print("ElevatedButton Clicked");
            },
            child: const Text(
              "ElevatedButton",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}