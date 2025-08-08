import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilelab3cet132/models/foodmenu.dart';
import 'package:mobilelab3cet132/screen/addform.dart'; // Import หน้า AddForm

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  Color getBackgroundColor(String type) {
    switch (type) {
      case 'ต้ม':
        return Colors.lightBlue.shade100;
      case 'ผัด':
        return Colors.orange.shade100;
      case 'ย่าง':
        return Colors.green.shade100;
      case 'สุขภาพ':
        return Colors.pink.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. ใช้ Column เป็น Widget หลัก
    return Column(
      children: [
        // 2. ใช้ Expanded ครอบ ListView.builder เพื่อให้ลิสต์ขยายเต็มพื้นที่ที่เหลือ
        Expanded(
          child: ListView.builder(
            itemCount: emp.length,
            itemBuilder: (context, index) {
              return Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: getBackgroundColor(emp[index].type),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          emp[index].name,
                          style: GoogleFonts.itim(
                            textStyle: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Text(
                          "ประเภทอาหาร : ${emp[index].type}",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "ราคา : ${emp[index].price} บาท",
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Image.asset(
                      emp[index].foodpic.image,
                      width: 90,
                      height: 90,
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // 3. ปุ่มสำหรับไปยังหน้า AddForm (คงไว้ซึ่งปุ่มนี้ที่ถูกต้อง)
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: FilledButton.icon(
            icon: const Icon(Icons.add),
            label: const Text(
              "เพิ่มเมนู",
              style: TextStyle(fontSize: 18),
            ),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(50), // ทำให้ปุ่มเต็มความกว้าง
            ),
            onPressed: () {
              // คำสั่งในการนำทางไปหน้า AddForm
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddForm()),
              ).then((_) {
                // หลังจากกลับมาจากหน้า AddForm ให้ทำการ setState
                // เพื่อให้หน้าจอ re-build และแสดงข้อมูลใหม่ที่เพิ่มเข้ามา
                setState(() {});
              });
            },
          ),
        ),
      ],
    );
  }
}
