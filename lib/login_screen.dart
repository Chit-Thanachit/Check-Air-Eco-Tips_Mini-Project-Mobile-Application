// ======================================================================
// login_screen.dart — หน้าเข้าสู่ระบบ (Login Screen)
// ======================================================================
// ไฟล์นี้แสดงฟอร์มเข้าสู่ระบบ ประกอบด้วย:
// - ช่องกรอกชื่อผู้ใช้งาน
// - ช่องกรอกรหัสผ่าน (ซ่อนตัวอักษร)
// - ช่องกรอกที่อยู่
// - ปุ่มเข้าสู่ระบบ (มี Form Validation)
// เมื่อกรอกข้อมูลครบและกด Login จะนำทางไปหน้า HomeScreen
// ======================================================================

import 'package:flutter/material.dart';
// นำเข้าหน้า Home เพื่อนำทางไปหลัง Login สำเร็จ
import 'home_screen.dart';

/// LoginScreen — หน้าเข้าสู่ระบบ
/// ใช้ StatefulWidget เพราะมี State ที่เปลี่ยนแปลงได้ (ข้อมูลในฟอร์ม)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // GlobalKey สำหรับ Form — ใช้ในการ validate ข้อมูลทุกช่องพร้อมกัน
  final _formKey = GlobalKey<FormState>();

  // TextEditingController — ควบคุมและอ่านค่าจากช่อง TextField แต่ละช่อง
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar — แถบด้านบนแสดงชื่อหน้า
      appBar: AppBar(title: const Text('เข้าสู่ระบบ Check-Air')),

      // body — เนื้อหาหลักของหน้า
      body: Center(
        child: Padding(
          // เว้นระยะห่างจากขอบ 20 pixel ทุกด้าน
          padding: const EdgeInsets.all(20.0),

          // Form Widget — ครอบ TextFormField ทั้งหมดเพื่อทำ Validation พร้อมกัน
          child: Form(
            key: _formKey, // ผูก GlobalKey เพื่อเข้าถึง FormState
            child: Column(
              // จัดตำแหน่งให้อยู่กลางหน้าจอแนวตั้ง
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ไอคอนลม — โลโก้ของแอป
                const Icon(Icons.air, size: 80, color: Colors.teal),
                const SizedBox(height: 20), // เว้นช่องว่าง 20 pixel
                // ========== ช่องกรอกชื่อผู้ใช้งาน ==========
                TextFormField(
                  controller:
                      _usernameController, // ผูกกับ Controller เพื่ออ่านค่า
                  decoration: const InputDecoration(
                    labelText: 'ชื่อผู้ใช้งาน', // ข้อความ Label
                    border: OutlineInputBorder(), // กรอบสี่เหลี่ยม
                    prefixIcon: Icon(Icons.person), // ไอคอนด้านซ้าย
                  ),
                  // validator — ตรวจสอบข้อมูลเมื่อกดปุ่ม Submit
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณากรอกชื่อผู้ใช้งาน'; // แสดง error ถ้าว่าง
                    }
                    return null; // null = ผ่าน validation
                  },
                ),
                const SizedBox(height: 15),

                // ========== ช่องกรอกรหัสผ่าน ==========
                TextFormField(
                  controller: _passwordController,
                  obscureText: true, // ซ่อนตัวอักษร (แสดงเป็นจุด •••)
                  decoration: const InputDecoration(
                    labelText: 'รหัสผ่าน',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณากรอกรหัสผ่าน';
                    }
                    // ตรวจสอบความยาวรหัสผ่านขั้นต่ำ 6 ตัวอักษร
                    if (value.length < 6) {
                      return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),

                // ========== ปุ่มเข้าสู่ระบบ ==========
                SizedBox(
                  width: double.infinity, // กว้างเต็มหน้าจอ
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // validate() จะเรียก validator ของ TextFormField ทุกตัว
                      // ถ้าทุกช่องผ่าน → return true → นำทางไปหน้า Home
                      if (_formKey.currentState!.validate()) {
                        // pushReplacement = ไปหน้าใหม่และลบหน้า Login ออกจาก Stack
                        // (กดปุ่ม Back จะไม่กลับมาหน้า Login)
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        );
                      }
                    },
                    child: const Text(
                      'เข้าสู่ระบบ',
                      style: TextStyle(fontSize: 18),
                    ),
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
