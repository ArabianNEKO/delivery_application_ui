import 'package:flutter/material.dart';
import 'upload_package_screen.dart'; // <--- เพิ่ม import สำหรับหน้าจอใหม่

// เพิ่ม void main() สำหรับการรันแอป
void main() {
  runApp(const MyApp());
}

// MyApp สำหรับการรันแอปเพื่อดูตัวอย่าง
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Delivery UI',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey[50], // พื้นหลังสีเทาอ่อนๆ
        fontFamily: 'Inter', // ใช้ฟอนต์ที่ดูคล้ายในภาพ
      ),
      home: const EmptyDashboardScreen(), // เปลี่ยน home เป็นหน้าจอใหม่
      debugShowCheckedModeBanner: false,
    );
  }
}

// หน้าจอ Dashboard 19 (Empty State)
class EmptyDashboardScreen extends StatefulWidget {
  const EmptyDashboardScreen({super.key});

  @override
  State<EmptyDashboardScreen> createState() => _EmptyDashboardScreenState();
}

class _EmptyDashboardScreenState extends State<EmptyDashboardScreen> {
  int _selectedIndex = 2; // ตั้งค่าเริ่มต้นให้ "ส่งพัสดุ" active

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. ปุ่ม "สร้างรายการส่งพัสดุ"
              ElevatedButton(
                onPressed: () {
                  // Logic เมื่อกดปุ่ม
                  // นำทางไปยังหน้าอัปโหลดรูป (Dashboard 21)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const UploadPackageScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A25E1), // สีม่วงเข้มจากภาพ
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'สร้างรายการส่งพัสดุ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 64),

              // 2. ไอคอนกล่องพัสดุ
              Icon(
                Icons.inventory_2_outlined, // ไอคอนกล่อง (หรือใช้ SVG/Image ถ้ามี)
                size: 120,
                color: Colors.grey[300],
              ),
              const SizedBox(height: 32),

              // 3. ข้อความอธิบาย
              Text(
                'You have not ordered any delivery yet. Would you like to change that today?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
      
      // 4. Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'หน้าแรก',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'พัสดุของฉัน',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.send_outlined),
            activeIcon: Icon(Icons.send), // ไอคอน active
            label: 'ส่งพัสดุ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'โปรไฟล์',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF4A25E1), // สีม่วงเข้ม
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
        type: BottomNavigationBarType.fixed, // ให้แสดง label ตลอด
        backgroundColor: Colors.white,
        elevation: 2.0, // เพิ่มเงาเล็กน้อย
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

