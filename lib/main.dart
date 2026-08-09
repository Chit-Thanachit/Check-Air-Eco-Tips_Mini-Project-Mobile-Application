// ======================================================================
// main.dart — จุดเริ่มต้นของแอปพลิเคชัน Check-Air & Eco-Tips
// ======================================================================
// ไฟล์นี้เป็น Entry Point ของแอป Flutter
// ทำหน้าที่กำหนดค่าเริ่มต้นของแอป เช่น ธีม, ชื่อแอป, หน้าแรก
// ======================================================================

// นำเข้า Flutter Material Design library สำหรับ UI components ต่างๆ
import 'package:flutter/material.dart';
// นำเข้าหน้า Login เพื่อใช้เป็นหน้าแรกของแอป
import 'login_screen.dart';

/// ฟังก์ชัน main() — จุดเริ่มต้นของโปรแกรม Dart/Flutter
/// runApp() จะสร้าง Widget Tree และแสดงแอปบนหน้าจอ
void main() {
  runApp(const CheckAirApp());
}

/// CheckAirApp — Widget หลักของแอป (Root Widget)
/// ใช้ StatelessWidget เพราะไม่มี State ที่เปลี่ยนแปลง
/// ทำหน้าที่ตั้งค่า MaterialApp ซึ่งเป็นโครงสร้างหลักของแอป
class CheckAirApp extends StatelessWidget {
  const CheckAirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ชื่อแอปที่แสดงใน Task Manager / Recent Apps
      title: 'Check-Air & Eco-Tips',
      // กำหนดธีมของแอป — ใช้สี Teal เป็นสีหลัก, ฟอนต์ Roboto
      theme: ThemeData(primarySwatch: Colors.teal, fontFamily: 'Roboto'),
      // หน้าแรกของแอป — ส่งผู้ใช้ไปหน้า Login ก่อน
      home: const LoginScreen(),
      // ปิดแถบ "DEBUG" มุมขวาบน
      debugShowCheckedModeBanner: false,
    );
  }
}
